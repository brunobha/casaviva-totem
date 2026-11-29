import 'package:casaviva_totem/core/nativo/totem_nativo.dart';
import 'package:casaviva_totem/core/storage/armazenamento_local.dart';
import 'package:casaviva_totem/data/models/estado_aparelho.dart';

/// Fakes manuais (sem framework de mocking, padrão do app de membros).

/// Armazenamento em memória.
class FakeArmazenamento implements ArmazenamentoLocal {
  final dados = <String, String>{};

  @override
  Future<String?> ler(String chave) async => dados[chave];

  @override
  Future<void> gravar(String chave, String valor) async => dados[chave] = valor;

  @override
  Future<void> apagar(String chave) async => dados.remove(chave);
}

/// Lado nativo falso: devolve [retornoSitef] no pagamento e registra as
/// chamadas.
class FakeTotemNativo implements TotemNativo {
  EstadoAparelho estadoAtual = const EstadoAparelho(
    clover: true,
    kiosk: true,
    modoCliente: true,
    impressoraOk: true,
    idAparelho: 'abc123',
  );
  Map<String, Object?> retornoSitef = const {
    'cancelado': false,
    'codResp': '0',
    'nsuSitef': '111',
    'nsuHost': '222',
    'codigoAutorizacao': 'AUT1',
    'bandeira': 'VISA',
    'rede': 'REDE',
    'parcelas': '1',
    'viaCliente': 'VIA',
    'dadosBrutos': {'CODRESP': '0', 'NSU_SITEF': '111'},
  };
  final pagamentos = <Map<String, Object?>>[];
  final impressoes = <Map<String, Object?>>[];

  /// Chamado no meio do pagamento (para conferir o que já foi gravado).
  Future<void> Function()? duranteOPagamento;

  @override
  Future<EstadoAparelho> estado() async => estadoAtual;

  @override
  Future<Map<String, Object?>> pagarSitef(Map<String, Object?> p) async {
    pagamentos.add(p);
    await duranteOPagamento?.call();
    return retornoSitef;
  }

  @override
  Future<void> imprimir(Map<String, Object?> cupom) async =>
      impressoes.add(cupom);

  /// Retorno órfão que o "Android" entrega uma vez (null = nenhum).
  Map<String, Object?>? orfao;

  @override
  Future<Map<String, Object?>?> retornoOrfao() async {
    final atual = orfao;
    orfao = null;
    return atual;
  }

  @override
  Future<void> som(String tipo) async {}

  @override
  Future<String> iniciarKiosk({String? idFuncionario}) async => 'ok';

  @override
  Future<bool> definirModoCliente(bool ativo) async => ativo;

  @override
  Future<bool> alternarModoCliente() async => false;

  @override
  Future<void> travar(String motivo) async {}

  @override
  Future<void> sair() async {}
}
