import 'package:freezed_annotation/freezed_annotation.dart';

part 'estado_aparelho.freezed.dart';

/// Retrato do aparelho devolvido pelo lado nativo (`estado`). Fora de um
/// Clover tudo que é Clover vem falso.
@freezed
abstract class EstadoAparelho with _$EstadoAparelho {
  const factory EstadoAparelho({
    @Default(false) bool clover,

    /// Clover Kiosk (recurso `CUSTOMER_ONLY`).
    @Default(false) bool kiosk,
    @Default(false) bool modoCliente,
    @Default(false) bool impressoraOk,
    @Default('') String idAparelho,
    @Default('') String modelo,
    @Default('') String versaoAndroid,
  }) = _EstadoAparelho;

  /// Lê o mapa devolvido pelo MethodChannel, tolerando chave ausente.
  factory EstadoAparelho.doMapa(Map<Object?, Object?> mapa) => EstadoAparelho(
    clover: mapa['clover'] == true,
    kiosk: mapa['kiosk'] == true,
    modoCliente: mapa['modoCliente'] == true,
    impressoraOk: mapa['impressoraOk'] == true,
    idAparelho: '${mapa['idAparelho'] ?? ''}',
    modelo: '${mapa['modelo'] ?? ''}',
    versaoAndroid: '${mapa['versaoAndroid'] ?? ''}',
  );
}
