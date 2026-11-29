import 'package:flutter/services.dart';

import '../../core/nativo/totem_nativo.dart';
import '../models/resultado_pagamento.dart';
import '../models/totem_config.dart';

/// Formas aceitas pela ponte (a modalidade SiTef de cada uma fica no
/// Kotlin, `SitefContrato.kt`).
const formasPagamento = {'pix', 'debito', 'credito'};

/// Executa um pagamento: SiTef de verdade (via [TotemNativo]) ou simulado
/// (aprovação falsa depois de [atrasoSimulacao]). Só traduz o retorno do
/// SiTef para [ResultadoPagamento]; não guarda nada (quem guarda é a ponte).
class ServicoPagamento {
  ServicoPagamento(
    this._nativo, {
    this.atrasoSimulacao = const Duration(seconds: 2),
  });

  final TotemNativo _nativo;
  final Duration atrasoSimulacao;

  Future<ResultadoPagamento> pagar(
    PedidoPagamento pedido,
    TotemConfig config, {
    required bool simulado,
  }) async {
    if (simulado) return _simular(pedido);
    try {
      final retorno = await _nativo.pagarSitef({
        'idTransacao': pedido.idTransacao,
        'valorCentavos': pedido.valorCentavos,
        'forma': pedido.forma,
        'parcelas': pedido.parcelas,
        'empresaSitef': config.empresaSitef,
        'enderecoSitef': config.enderecoSitef,
        'cnpjEstabelecimento': config.cnpjEstabelecimento,
        'cnpjAutomacao': config.cnpjAutomacao,
        'operador': config.operador,
      });
      return traduzir(pedido, retorno);
    } on PlatformException catch (e) {
      return _base(
        pedido,
        StatusPagamento.erro,
        e.message ?? 'Não foi possível abrir o pagamento.',
      );
    }
  }

  /// Converte o mapa normalizado pelo Kotlin no resultado da ponte.
  static ResultadoPagamento traduzir(
    PedidoPagamento pedido,
    Map<String, Object?> r,
  ) {
    final brutos = <String, String>{};
    final mapaBruto = r['dadosBrutos'];
    if (mapaBruto is Map) {
      mapaBruto.forEach((k, v) {
        if (v != null) brutos['$k'] = '$v';
      });
    }
    String? texto(String chave) {
      final v = r[chave];
      return v == null || '$v'.isEmpty ? null : '$v';
    }

    final codResp = texto('codResp');
    final StatusPagamento status;
    final String mensagem;
    if (r['cancelado'] == true) {
      status = StatusPagamento.cancelado;
      mensagem = 'Pagamento cancelado.';
    } else if (codResp == null) {
      status = StatusPagamento.erro;
      mensagem = texto('mensagem') ?? 'O pagamento não devolveu resposta.';
    } else if (int.tryParse(codResp) == 0) {
      // "0", "00" OU "000": TODOS SÃO APROVAÇÃO.
      status = StatusPagamento.aprovado;
      mensagem = 'Pagamento aprovado.';
    } else {
      status = StatusPagamento.recusado;
      mensagem =
          texto('mensagem') ?? 'Pagamento não aprovado (código $codResp).';
    }

    return ResultadoPagamento(
      status: status,
      mensagem: mensagem,
      idTransacao: pedido.idTransacao,
      forma: pedido.forma,
      valorCentavos: pedido.valorCentavos,
      nsuSitef: texto('nsuSitef'),
      nsuHost: texto('nsuHost'),
      codigoAutorizacao: texto('codigoAutorizacao'),
      bandeira: texto('bandeira'),
      rede: texto('rede'),
      parcelas: int.tryParse(texto('parcelas') ?? '') ?? pedido.parcelas,
      viaCliente: texto('viaCliente'),
      dadosBrutos: brutos,
    );
  }

  Future<ResultadoPagamento> _simular(PedidoPagamento pedido) async {
    await Future<void>.delayed(atrasoSimulacao);
    final nsu = DateTime.now().millisecondsSinceEpoch.toString();
    return _base(
      pedido,
      StatusPagamento.aprovado,
      'Pagamento aprovado (SIMULADO).',
    ).copyWith(
      nsuSitef: nsu,
      nsuHost: nsu,
      codigoAutorizacao: 'SIM000',
      bandeira: pedido.forma == 'pix' ? 'PIX' : 'SIMULADA',
      rede: 'SIMULADA',
      viaCliente: 'PAGAMENTO SIMULADO - SEM VALOR FISCAL',
      dadosBrutos: {'CODRESP': '0', 'SIMULADO': '1'},
    );
  }

  static ResultadoPagamento _base(
    PedidoPagamento pedido,
    StatusPagamento status,
    String mensagem,
  ) => ResultadoPagamento(
    status: status,
    mensagem: mensagem,
    idTransacao: pedido.idTransacao,
    forma: pedido.forma,
    valorCentavos: pedido.valorCentavos,
    parcelas: pedido.parcelas,
  );
}
