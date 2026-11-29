import 'dart:convert';

import '../../../core/nativo/totem_nativo.dart';
import '../../../data/models/resultado_pagamento.dart';
import '../../../data/models/totem_config.dart';
import '../../../data/repositories/pagamentos_pendentes_repository.dart';
import '../../../data/services/servico_impressao.dart';
import '../../../data/services/servico_pagamento.dart';

/// O que a ponte precisa saber do momento: configuração, se está simulando
/// e a versão do app. Definido pelo `TotemViewModel` ao abrir o totem.
class ContextoPonte {
  const ContextoPonte({
    required this.config,
    required this.simulado,
    required this.versao,
  });

  final TotemConfig config;
  final bool simulado;
  final String versao;
}

/// Resposta a uma mensagem da página, já pronta para virar a chamada
/// `window.__totemResposta(id, ok, resultado)`.
class RespostaPonte {
  const RespostaPonte(this.id, this.ok, this.resultado);

  /// Erro: `resultado` = `{mensagem}`.
  RespostaPonte.erro(this.id, String mensagem)
    : ok = false,
      resultado = {'mensagem': mensagem};

  final String id;
  final bool ok;
  final Map<String, Object?> resultado;

  /// JavaScript que entrega a resposta à página (sem efeito se a página
  /// não definiu `__totemResposta`).
  String get javascript =>
      'window.__totemResposta && window.__totemResposta('
      '${jsonEncode(id)}, $ok, ${jsonEncode(resultado)});';
}

/// Roteador da ponte `TotemNativo`: recebe o texto que a página mandou por
/// `TotemNativo.postMessage`, executa a ação e devolve SEMPRE uma
/// [RespostaPonte] (inclusive para JSON inválido e ação desconhecida).
/// Toda regra de negócio fica no servidor; aqui só há validação de formato,
/// a trava de um pagamento por vez e a lista de pagamentos pendentes.
class PonteTotem {
  PonteTotem({
    required this._nativo,
    required this._pendentes,
    required this._pagamento,
    required this._impressao,
  });

  final TotemNativo _nativo;
  final PagamentosPendentesRepository _pendentes;
  final ServicoPagamento _pagamento;
  final ServicoImpressao _impressao;

  /// Contexto atual; sem ele (totem ainda abrindo) as ações recusam.
  ContextoPonte? contexto;

  bool _pagando = false;

  /// Se há um pagamento aberto no SiTef (a recarga por inatividade espera).
  bool get pagamentoEmAndamento => _pagando;

  /// Script avisando a página que ela roda dentro da casca.
  static String scriptPronto({
    required String versao,
    required bool simulado,
  }) =>
      'window.__totemPronto && window.__totemPronto('
      '${jsonEncode({'versao': versao, 'simulado': simulado})});';

  Future<RespostaPonte> processar(String mensagem) async {
    Map<String, Object?> envelope;
    try {
      final decodificado = jsonDecode(mensagem);
      if (decodificado is! Map) {
        return RespostaPonte.erro('', 'Mensagem inválida.');
      }
      envelope = decodificado.cast<String, Object?>();
    } catch (_) {
      return RespostaPonte.erro('', 'Mensagem inválida.');
    }

    final id = envelope['id'] is String ? envelope['id'] as String : '';
    final acao = envelope['acao'];
    final dadosBrutos = envelope['dados'];
    final dados = dadosBrutos is Map
        ? dadosBrutos.cast<String, Object?>()
        : <String, Object?>{};
    if (id.isEmpty) return RespostaPonte.erro('', 'Mensagem sem "id".');

    final ctx = contexto;
    if (ctx == null) return RespostaPonte.erro(id, 'Totem ainda iniciando.');

    try {
      return switch (acao) {
        'estado' => await _estado(id, ctx),
        'pagar' => await _pagar(id, dados, ctx),
        'pagamentosPendentes' => await _listarPendentes(id),
        'confirmarPagamento' => await _confirmar(id, dados),
        'imprimir' => await _imprimir(id, dados, ctx),
        'som' => await _som(id, dados),
        _ => RespostaPonte.erro(id, 'Ação desconhecida: $acao.'),
      };
    } catch (e) {
      return RespostaPonte.erro(id, 'Falha ao executar "$acao": $e');
    }
  }

  Future<RespostaPonte> _estado(String id, ContextoPonte ctx) async {
    final estado = await _nativo.estado();
    return RespostaPonte(id, true, {
      'versao': ctx.versao,
      'simulado': ctx.simulado,
      'clover': estado.clover,
      'modoCliente': estado.modoCliente,
      'impressoraOk': ctx.simulado || estado.impressoraOk,
      'idAparelho': estado.idAparelho,
    });
  }

  Future<RespostaPonte> _pagar(
    String id,
    Map<String, Object?> dados,
    ContextoPonte ctx,
  ) async {
    final idTransacao = dados['idTransacao'];
    final valor = dados['valorCentavos'];
    final forma = dados['forma'];
    final parcelas = dados['parcelas'] ?? 1;
    if (idTransacao is! String || idTransacao.isEmpty) {
      return RespostaPonte.erro(id, 'Informe "idTransacao".');
    }
    if (valor is! int || valor <= 0) {
      return RespostaPonte.erro(id, '"valorCentavos" deve ser inteiro > 0.');
    }
    if (forma is! String || !formasPagamento.contains(forma)) {
      return RespostaPonte.erro(id, '"forma" deve ser pix, debito ou credito.');
    }
    if (parcelas is! int || parcelas < 1) {
      return RespostaPonte.erro(id, '"parcelas" deve ser inteiro >= 1.');
    }

    // Mesma transação já aprovada e não confirmada: devolve o que já foi
    // aprovado em vez de cobrar de novo (página recarregou e repetiu).
    final jaAprovado = await _pendentes.buscar(idTransacao);
    if (jaAprovado != null) {
      return RespostaPonte(id, true, jaAprovado.toJson());
    }

    if (_pagando) {
      return RespostaPonte.erro(id, 'Já existe um pagamento em andamento.');
    }
    _pagando = true;
    try {
      final resultado = await _pagamento.pagar(
        PedidoPagamento(
          idTransacao: idTransacao,
          valorCentavos: valor,
          forma: forma,
          parcelas: parcelas,
          descricao: dados['descricao'] as String?,
        ),
        ctx.config,
        simulado: ctx.simulado,
      );
      if (resultado.status == StatusPagamento.aprovado) {
        await _guardarAprovado(resultado);
      }
      return RespostaPonte(id, true, resultado.toJson());
    } finally {
      _pagando = false;
    }
  }

  /// Aprovado vai para a lista ANTES de responder. Se o armazenamento falhar
  /// (keystore de alguns aparelhos), tenta de novo e, mesmo assim, responde o
  /// aprovado à página: perder a resposta faria o cliente pagar duas vezes.
  Future<void> _guardarAprovado(ResultadoPagamento resultado) async {
    for (var tentativa = 0; tentativa < 3; tentativa++) {
      try {
        await _pendentes.adicionar(resultado);
        return;
      } catch (_) {
        await Future<void>.delayed(const Duration(milliseconds: 300));
      }
    }
  }

  /// Retorno do SiTef que chegou com a tela recriada: se aprovado, entra na
  /// lista de pendentes para a página registrar no servidor.
  Future<void> _absorverOrfao() async {
    final Map<String, Object?>? orfao;
    try {
      orfao = await _nativo.retornoOrfao();
    } catch (_) {
      return;
    }
    final pedido = orfao?['pedido'];
    final retorno = orfao?['retorno'];
    if (pedido is! Map || retorno is! Map) return;

    final idTransacao = pedido['idTransacao'];
    final valor = pedido['valorCentavos'];
    final forma = pedido['forma'];
    if (idTransacao is! String || valor is! int || forma is! String) return;

    final resultado = ServicoPagamento.traduzir(
      PedidoPagamento(
        idTransacao: idTransacao,
        valorCentavos: valor,
        forma: forma,
        parcelas: pedido['parcelas'] is int ? pedido['parcelas'] as int : 1,
      ),
      retorno.map((k, v) => MapEntry('$k', v)),
    );
    if (resultado.status == StatusPagamento.aprovado) {
      await _guardarAprovado(resultado);
    }
  }

  Future<RespostaPonte> _listarPendentes(String id) async {
    await _absorverOrfao();
    final lista = await _pendentes.listar();
    return RespostaPonte(id, true, {
      'pagamentos': [for (final p in lista) p.toJson()],
    });
  }

  Future<RespostaPonte> _confirmar(
    String id,
    Map<String, Object?> dados,
  ) async {
    final idTransacao = dados['idTransacao'];
    if (idTransacao is! String || idTransacao.isEmpty) {
      return RespostaPonte.erro(id, 'Informe "idTransacao".');
    }
    // Confirmar algo que não está na lista não é erro: a página pode
    // repetir a confirmação depois de recarregar.
    await _pendentes.remover(idTransacao);
    return RespostaPonte(id, true, const {});
  }

  Future<RespostaPonte> _imprimir(
    String id,
    Map<String, Object?> dados,
    ContextoPonte ctx,
  ) async {
    final erro = ServicoImpressao.validar(dados);
    if (erro != null) return RespostaPonte.erro(id, erro);
    await _impressao.imprimir(dados, simulado: ctx.simulado);
    return RespostaPonte(id, true, const {});
  }

  Future<RespostaPonte> _som(String id, Map<String, Object?> dados) async {
    final tipo = dados['tipo'];
    if (tipo != 'sucesso' && tipo != 'erro' && tipo != 'aviso') {
      return RespostaPonte.erro(id, '"tipo" deve ser sucesso, erro ou aviso.');
    }
    try {
      await _nativo.som(tipo as String);
    } catch (_) {
      // Som é opcional: falhar não deve atrapalhar a página.
    }
    return RespostaPonte(id, true, const {});
  }
}
