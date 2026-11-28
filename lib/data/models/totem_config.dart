import 'package:freezed_annotation/freezed_annotation.dart';

part 'totem_config.freezed.dart';
part 'totem_config.g.dart';

/// Configuração local do aparelho, feita uma vez pelo técnico na tela de
/// Configuração inicial. Fica só no totem (nunca vem do servidor): é o que
/// a casca precisa para achar a interface web e falar com o SiTef.
@freezed
abstract class TotemConfig with _$TotemConfig {
  const factory TotemConfig({
    /// Endereço completo da interface web do totem (com o código do totem).
    required String url,

    /// PIN da tela de Manutenção (4 a 8 dígitos).
    required String pin,

    /// Código da empresa no SiTef (`empresaSitef`).
    @Default('') String empresaSitef,

    /// IP ou host do servidor SiTef (`enderecoSitef`).
    @Default('') String enderecoSitef,

    /// CNPJ do estabelecimento (só dígitos), extra `CNPJ_CNPJ`.
    @Default('') String cnpjEstabelecimento,

    /// CNPJ da automação comercial (só dígitos), extra `cnpj_automacao`.
    @Default('') String cnpjAutomacao,

    /// Operador informado ao SiTef.
    @Default('0001') String operador,

    /// Funcionário Clover usado no destravamento quando o padrão não existe.
    @Default('') String idFuncionarioClover,

    /// Simula pagamento e impressão mesmo num aparelho Clover.
    @Default(false) bool simular,

    /// Marca das telas nativas (ex.: "indisponível"): [marcaCasaViva] ou
    /// [marcaRuah].
    @Default('casaviva') String marca,
  }) = _TotemConfig;

  static const marcaCasaViva = 'casaviva';
  static const marcaRuah = 'ruah';

  const TotemConfig._();

  factory TotemConfig.fromJson(Map<String, dynamic> json) =>
      _$TotemConfigFromJson(json);

  /// Host permitido na navegação da WebView (o da [url]).
  String get host => Uri.tryParse(url)?.host ?? '';
}
