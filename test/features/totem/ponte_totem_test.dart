import 'dart:convert';

import 'package:casaviva_totem/data/models/totem_config.dart';
import 'package:casaviva_totem/data/repositories/pagamentos_pendentes_repository.dart';
import 'package:casaviva_totem/data/services/servico_impressao.dart';
import 'package:casaviva_totem/data/services/servico_pagamento.dart';
import 'package:casaviva_totem/features/totem/ponte/ponte_totem.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fakes.dart';

void main() {
  late FakeTotemNativo nativo;
  late PagamentosPendentesRepository pendentes;
  late PonteTotem ponte;

  setUp(() {
    nativo = FakeTotemNativo();
    pendentes = PagamentosPendentesRepository(FakeArmazenamento());
    ponte =
        PonteTotem(
            nativo: nativo,
            pendentes: pendentes,
            pagamento: ServicoPagamento(nativo, atrasoSimulacao: Duration.zero),
            impressao: ServicoImpressao(nativo),
          )
          ..contexto = const ContextoPonte(
            config: TotemConfig(url: 'https://x.com/t/1', pin: '1234'),
            simulado: false,
            versao: '0.1.0+1',
          );
  });

  String msg(String acao, [Map<String, Object?>? dados, String id = 'r1']) =>
      jsonEncode({'id': id, 'acao': acao, 'dados': ?dados});

  Map<String, Object?> pagar(String id, {int valor = 1500}) => {
    'idTransacao': id,
    'valorCentavos': valor,
    'forma': 'credito',
    'parcelas': 2,
  };

  test('JSON inválido responde ok=false', () async {
    final r = await ponte.processar('nao e json');
    expect(r.ok, isFalse);
    expect(r.resultado['mensagem'], 'Mensagem inválida.');
  });

  test('ação desconhecida responde ok=false com o mesmo id', () async {
    final r = await ponte.processar(msg('voar', null, 'abc'));
    expect(r.id, 'abc');
    expect(r.ok, isFalse);
    expect(r.resultado['mensagem'], contains('voar'));
    expect(r.javascript, startsWith('window.__totemResposta'));
    expect(r.javascript, contains('"abc", false'));
  });

  test('estado devolve versão, simulado e dados do aparelho', () async {
    final r = await ponte.processar(msg('estado'));
    expect(r.ok, isTrue);
    expect(r.resultado, {
      'versao': '0.1.0+1',
      'simulado': false,
      'clover': true,
      'modoCliente': true,
      'impressoraOk': true,
      'idAparelho': 'abc123',
    });
  });

  test('pagamento aprovado é gravado antes de responder à página', () async {
    var gravadoDuranteResposta = false;
    nativo.duranteOPagamento = () async {
      gravadoDuranteResposta = (await pendentes.listar()).isNotEmpty;
    };
    final r = await ponte.processar(msg('pagar', pagar('T1')));

    expect(gravadoDuranteResposta, isFalse);
    expect(r.ok, isTrue);
    expect(r.resultado['status'], 'aprovado');
    expect(r.resultado['nsuSitef'], '111');
    expect(r.resultado['parcelas'], 1);
    expect(r.resultado['dadosBrutos'], {'CODRESP': '0', 'NSU_SITEF': '111'});
    final lista = await pendentes.listar();
    expect(lista.single.idTransacao, 'T1');
    expect(nativo.pagamentos.single['forma'], 'credito');
  });

  test('repetir o mesmo idTransacao pendente não cobra de novo', () async {
    await ponte.processar(msg('pagar', pagar('T1')));
    final r = await ponte.processar(msg('pagar', pagar('T1'), 'r2'));
    expect(r.ok, isTrue);
    expect(r.resultado['status'], 'aprovado');
    expect(nativo.pagamentos, hasLength(1));
  });

  test('recusado e cancelado não entram nos pendentes', () async {
    nativo.retornoSitef = const {'cancelado': false, 'codResp': '51'};
    final recusado = await ponte.processar(msg('pagar', pagar('T2')));
    expect(recusado.resultado['status'], 'recusado');

    nativo.retornoSitef = const {'cancelado': true};
    final cancelado = await ponte.processar(msg('pagar', pagar('T3')));
    expect(cancelado.resultado['status'], 'cancelado');

    expect(await pendentes.listar(), isEmpty);
  });

  test(
    'dados de pagamento inválidos são recusados sem chamar o SiTef',
    () async {
      final r = await ponte.processar(
        msg('pagar', {'idTransacao': 'T4', 'valorCentavos': 0, 'forma': 'pix'}),
      );
      expect(r.ok, isFalse);
      final forma = await ponte.processar(
        msg('pagar', {
          'idTransacao': 'T4',
          'valorCentavos': 10,
          'forma': 'boleto',
        }),
      );
      expect(forma.ok, isFalse);
      expect(nativo.pagamentos, isEmpty);
    },
  );

  test('pagamentosPendentes lista e confirmarPagamento remove', () async {
    await ponte.processar(msg('pagar', pagar('T1')));
    await ponte.processar(msg('pagar', pagar('T5', valor: 300)));

    final lista = await ponte.processar(msg('pagamentosPendentes'));
    final pagamentos = lista.resultado['pagamentos'] as List;
    expect(pagamentos.map((p) => (p as Map)['idTransacao']), ['T1', 'T5']);

    final conf = await ponte.processar(
      msg('confirmarPagamento', {'idTransacao': 'T1'}),
    );
    expect(conf.ok, isTrue);
    expect(conf.resultado, isEmpty);
    expect((await pendentes.listar()).single.idTransacao, 'T5');
  });

  test('pagamento simulado aprova sem chamar o SiTef', () async {
    ponte.contexto = const ContextoPonte(
      config: TotemConfig(url: 'https://x.com/t/1', pin: '1234'),
      simulado: true,
      versao: '1',
    );
    final r = await ponte.processar(msg('pagar', pagar('S1')));
    expect(r.resultado['status'], 'aprovado');
    expect(nativo.pagamentos, isEmpty);
    expect((await pendentes.listar()).single.idTransacao, 'S1');
  });

  test('imprimir valida os itens e repassa ao nativo', () async {
    final invalido = await ponte.processar(
      msg('imprimir', {
        'itens': [
          {'tipo': 'figura'},
        ],
      }),
    );
    expect(invalido.ok, isFalse);

    final ok = await ponte.processar(
      msg('imprimir', {
        'itens': [
          {'tipo': 'texto', 'texto': 'Oi'},
          {'tipo': 'corte'},
        ],
      }),
    );
    expect(ok.ok, isTrue);
    expect(nativo.impressoes.single['largura'], 48);
  });

  test('sem contexto (totem iniciando) responde erro', () async {
    ponte.contexto = null;
    final r = await ponte.processar(msg('estado'));
    expect(r.ok, isFalse);
  });

  test('aprovado que chegou com a tela recriada entra nos pendentes', () async {
    nativo.orfao = {
      'pedido': {
        'idTransacao': 'T9',
        'valorCentavos': 990,
        'forma': 'pix',
        'parcelas': 1,
      },
      'retorno': {
        'codResp': '00',
        'nsuSitef': '123',
        'dadosBrutos': {'CODRESP': '00'},
      },
    };

    final r = await ponte.processar(msg('pagamentosPendentes'));
    final lista = r.resultado['pagamentos']! as List<Object?>;

    expect(lista, hasLength(1));
    expect((lista.single! as Map)['idTransacao'], 'T9');
    expect((lista.single! as Map)['status'], 'aprovado');
    // O ÓRFÃO É ENTREGUE UMA VEZ SÓ.
    final deNovo = await ponte.processar(msg('pagamentosPendentes'));
    expect(deNovo.resultado['pagamentos'], hasLength(1));
  });

  test(
    'confirmar e aprovar ao mesmo tempo não apaga o aprovado novo',
    () async {
      await ponte.processar(msg('pagar', pagar('A1')));
      await Future.wait([
        ponte.processar(msg('confirmarPagamento', {'idTransacao': 'A1'}, 'c1')),
        ponte.processar(msg('pagar', pagar('A2'), 'p2')),
      ]);

      final ids = (await pendentes.listar()).map((p) => p.idTransacao).toList();
      expect(ids, ['A2']);
    },
  );
}
