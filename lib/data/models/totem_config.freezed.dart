// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'totem_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TotemConfig {

/// Endereço completo da interface web do totem (com o código do totem).
 String get url;/// PIN da tela de Manutenção (4 a 8 dígitos).
 String get pin;/// Código da empresa no SiTef (`empresaSitef`).
 String get empresaSitef;/// IP ou host do servidor SiTef (`enderecoSitef`).
 String get enderecoSitef;/// CNPJ do estabelecimento (só dígitos), extra `CNPJ_CNPJ`.
 String get cnpjEstabelecimento;/// CNPJ da automação comercial (só dígitos), extra `cnpj_automacao`.
 String get cnpjAutomacao;/// Operador informado ao SiTef.
 String get operador;/// Funcionário Clover usado no destravamento quando o padrão não existe.
 String get idFuncionarioClover;/// Simula pagamento e impressão mesmo num aparelho Clover.
 bool get simular;/// Marca das telas nativas (ex.: "indisponível"): [marcaCasaViva] ou
/// [marcaRuah].
 String get marca;
/// Create a copy of TotemConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TotemConfigCopyWith<TotemConfig> get copyWith => _$TotemConfigCopyWithImpl<TotemConfig>(this as TotemConfig, _$identity);

  /// Serializes this TotemConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TotemConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TotemConfig&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.pin, _this.pin) || other.pin == _this.pin)&&(identical(other.empresaSitef, _this.empresaSitef) || other.empresaSitef == _this.empresaSitef)&&(identical(other.enderecoSitef, _this.enderecoSitef) || other.enderecoSitef == _this.enderecoSitef)&&(identical(other.cnpjEstabelecimento, _this.cnpjEstabelecimento) || other.cnpjEstabelecimento == _this.cnpjEstabelecimento)&&(identical(other.cnpjAutomacao, _this.cnpjAutomacao) || other.cnpjAutomacao == _this.cnpjAutomacao)&&(identical(other.operador, _this.operador) || other.operador == _this.operador)&&(identical(other.idFuncionarioClover, _this.idFuncionarioClover) || other.idFuncionarioClover == _this.idFuncionarioClover)&&(identical(other.simular, _this.simular) || other.simular == _this.simular)&&(identical(other.marca, _this.marca) || other.marca == _this.marca));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TotemConfig;
  return Object.hash(runtimeType,_this.url,_this.pin,_this.empresaSitef,_this.enderecoSitef,_this.cnpjEstabelecimento,_this.cnpjAutomacao,_this.operador,_this.idFuncionarioClover,_this.simular,_this.marca);
}

@override
String toString() {
  final _this = this as TotemConfig;
  return 'TotemConfig(url: ${_this.url}, pin: ${_this.pin}, empresaSitef: ${_this.empresaSitef}, enderecoSitef: ${_this.enderecoSitef}, cnpjEstabelecimento: ${_this.cnpjEstabelecimento}, cnpjAutomacao: ${_this.cnpjAutomacao}, operador: ${_this.operador}, idFuncionarioClover: ${_this.idFuncionarioClover}, simular: ${_this.simular}, marca: ${_this.marca})';
}


}

/// @nodoc
abstract mixin class $TotemConfigCopyWith<$Res>  {
  factory $TotemConfigCopyWith(TotemConfig value, $Res Function(TotemConfig) _then) = _$TotemConfigCopyWithImpl;
@useResult
$Res call({
 String url, String pin, String empresaSitef, String enderecoSitef, String cnpjEstabelecimento, String cnpjAutomacao, String operador, String idFuncionarioClover, bool simular, String marca
});




}
/// @nodoc
class _$TotemConfigCopyWithImpl<$Res>
    implements $TotemConfigCopyWith<$Res> {
  _$TotemConfigCopyWithImpl(this._self, this._then);

  final TotemConfig _self;
  final $Res Function(TotemConfig) _then;

/// Create a copy of TotemConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? pin = null,Object? empresaSitef = null,Object? enderecoSitef = null,Object? cnpjEstabelecimento = null,Object? cnpjAutomacao = null,Object? operador = null,Object? idFuncionarioClover = null,Object? simular = null,Object? marca = null,}) {
  return _then(TotemConfig(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,pin: null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,empresaSitef: null == empresaSitef ? _self.empresaSitef : empresaSitef // ignore: cast_nullable_to_non_nullable
as String,enderecoSitef: null == enderecoSitef ? _self.enderecoSitef : enderecoSitef // ignore: cast_nullable_to_non_nullable
as String,cnpjEstabelecimento: null == cnpjEstabelecimento ? _self.cnpjEstabelecimento : cnpjEstabelecimento // ignore: cast_nullable_to_non_nullable
as String,cnpjAutomacao: null == cnpjAutomacao ? _self.cnpjAutomacao : cnpjAutomacao // ignore: cast_nullable_to_non_nullable
as String,operador: null == operador ? _self.operador : operador // ignore: cast_nullable_to_non_nullable
as String,idFuncionarioClover: null == idFuncionarioClover ? _self.idFuncionarioClover : idFuncionarioClover // ignore: cast_nullable_to_non_nullable
as String,simular: null == simular ? _self.simular : simular // ignore: cast_nullable_to_non_nullable
as bool,marca: null == marca ? _self.marca : marca // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TotemConfig].
extension TotemConfigPatterns on TotemConfig {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TotemConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TotemConfig() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TotemConfig value)  $default,){
final _that = this;
switch (_that) {
case _TotemConfig():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TotemConfig value)?  $default,){
final _that = this;
switch (_that) {
case _TotemConfig() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String url,  String pin,  String empresaSitef,  String enderecoSitef,  String cnpjEstabelecimento,  String cnpjAutomacao,  String operador,  String idFuncionarioClover,  bool simular,  String marca)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TotemConfig() when $default != null:
return $default(_that.url,_that.pin,_that.empresaSitef,_that.enderecoSitef,_that.cnpjEstabelecimento,_that.cnpjAutomacao,_that.operador,_that.idFuncionarioClover,_that.simular,_that.marca);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String url,  String pin,  String empresaSitef,  String enderecoSitef,  String cnpjEstabelecimento,  String cnpjAutomacao,  String operador,  String idFuncionarioClover,  bool simular,  String marca)  $default,) {final _that = this;
switch (_that) {
case _TotemConfig():
return $default(_that.url,_that.pin,_that.empresaSitef,_that.enderecoSitef,_that.cnpjEstabelecimento,_that.cnpjAutomacao,_that.operador,_that.idFuncionarioClover,_that.simular,_that.marca);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String url,  String pin,  String empresaSitef,  String enderecoSitef,  String cnpjEstabelecimento,  String cnpjAutomacao,  String operador,  String idFuncionarioClover,  bool simular,  String marca)?  $default,) {final _that = this;
switch (_that) {
case _TotemConfig() when $default != null:
return $default(_that.url,_that.pin,_that.empresaSitef,_that.enderecoSitef,_that.cnpjEstabelecimento,_that.cnpjAutomacao,_that.operador,_that.idFuncionarioClover,_that.simular,_that.marca);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TotemConfig extends TotemConfig {
  const _TotemConfig({required this.url, required this.pin, this.empresaSitef = '', this.enderecoSitef = '', this.cnpjEstabelecimento = '', this.cnpjAutomacao = '', this.operador = '0001', this.idFuncionarioClover = '', this.simular = false, this.marca = 'casaviva'}): super._();
  factory _TotemConfig.fromJson(Map<String, dynamic> json) => _$TotemConfigFromJson(json);

/// Endereço completo da interface web do totem (com o código do totem).
@override final  String url;
/// PIN da tela de Manutenção (4 a 8 dígitos).
@override final  String pin;
/// Código da empresa no SiTef (`empresaSitef`).
@override@JsonKey() final  String empresaSitef;
/// IP ou host do servidor SiTef (`enderecoSitef`).
@override@JsonKey() final  String enderecoSitef;
/// CNPJ do estabelecimento (só dígitos), extra `CNPJ_CNPJ`.
@override@JsonKey() final  String cnpjEstabelecimento;
/// CNPJ da automação comercial (só dígitos), extra `cnpj_automacao`.
@override@JsonKey() final  String cnpjAutomacao;
/// Operador informado ao SiTef.
@override@JsonKey() final  String operador;
/// Funcionário Clover usado no destravamento quando o padrão não existe.
@override@JsonKey() final  String idFuncionarioClover;
/// Simula pagamento e impressão mesmo num aparelho Clover.
@override@JsonKey() final  bool simular;
/// Marca das telas nativas (ex.: "indisponível"): [marcaCasaViva] ou
/// [marcaRuah].
@override@JsonKey() final  String marca;

/// Create a copy of TotemConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TotemConfigCopyWith<_TotemConfig> get copyWith => __$TotemConfigCopyWithImpl<_TotemConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TotemConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TotemConfig&&(identical(other.url, url) || other.url == url)&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.empresaSitef, empresaSitef) || other.empresaSitef == empresaSitef)&&(identical(other.enderecoSitef, enderecoSitef) || other.enderecoSitef == enderecoSitef)&&(identical(other.cnpjEstabelecimento, cnpjEstabelecimento) || other.cnpjEstabelecimento == cnpjEstabelecimento)&&(identical(other.cnpjAutomacao, cnpjAutomacao) || other.cnpjAutomacao == cnpjAutomacao)&&(identical(other.operador, operador) || other.operador == operador)&&(identical(other.idFuncionarioClover, idFuncionarioClover) || other.idFuncionarioClover == idFuncionarioClover)&&(identical(other.simular, simular) || other.simular == simular)&&(identical(other.marca, marca) || other.marca == marca));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,url,pin,empresaSitef,enderecoSitef,cnpjEstabelecimento,cnpjAutomacao,operador,idFuncionarioClover,simular,marca);
}

@override
String toString() {
    return 'TotemConfig(url: $url, pin: $pin, empresaSitef: $empresaSitef, enderecoSitef: $enderecoSitef, cnpjEstabelecimento: $cnpjEstabelecimento, cnpjAutomacao: $cnpjAutomacao, operador: $operador, idFuncionarioClover: $idFuncionarioClover, simular: $simular, marca: $marca)';
}


}

/// @nodoc
abstract mixin class _$TotemConfigCopyWith<$Res> implements $TotemConfigCopyWith<$Res> {
  factory _$TotemConfigCopyWith(_TotemConfig value, $Res Function(_TotemConfig) _then) = __$TotemConfigCopyWithImpl;
@override @useResult
$Res call({
 String url, String pin, String empresaSitef, String enderecoSitef, String cnpjEstabelecimento, String cnpjAutomacao, String operador, String idFuncionarioClover, bool simular, String marca
});




}
/// @nodoc
class __$TotemConfigCopyWithImpl<$Res>
    implements _$TotemConfigCopyWith<$Res> {
  __$TotemConfigCopyWithImpl(this._self, this._then);

  final _TotemConfig _self;
  final $Res Function(_TotemConfig) _then;

/// Create a copy of TotemConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? pin = null,Object? empresaSitef = null,Object? enderecoSitef = null,Object? cnpjEstabelecimento = null,Object? cnpjAutomacao = null,Object? operador = null,Object? idFuncionarioClover = null,Object? simular = null,Object? marca = null,}) {
  return _then(_TotemConfig(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,pin: null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,empresaSitef: null == empresaSitef ? _self.empresaSitef : empresaSitef // ignore: cast_nullable_to_non_nullable
as String,enderecoSitef: null == enderecoSitef ? _self.enderecoSitef : enderecoSitef // ignore: cast_nullable_to_non_nullable
as String,cnpjEstabelecimento: null == cnpjEstabelecimento ? _self.cnpjEstabelecimento : cnpjEstabelecimento // ignore: cast_nullable_to_non_nullable
as String,cnpjAutomacao: null == cnpjAutomacao ? _self.cnpjAutomacao : cnpjAutomacao // ignore: cast_nullable_to_non_nullable
as String,operador: null == operador ? _self.operador : operador // ignore: cast_nullable_to_non_nullable
as String,idFuncionarioClover: null == idFuncionarioClover ? _self.idFuncionarioClover : idFuncionarioClover // ignore: cast_nullable_to_non_nullable
as String,simular: null == simular ? _self.simular : simular // ignore: cast_nullable_to_non_nullable
as bool,marca: null == marca ? _self.marca : marca // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
