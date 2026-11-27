// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'resultado_pagamento.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ResultadoPagamento {

 StatusPagamento get status; String get mensagem; String get idTransacao; String get forma; int get valorCentavos; String? get nsuSitef; String? get nsuHost; String? get codigoAutorizacao; String? get bandeira; String? get rede; int? get parcelas; String? get viaCliente;/// Todos os extras devolvidos pelo SiTef, sem tratamento.
 Map<String, String> get dadosBrutos;
/// Create a copy of ResultadoPagamento
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResultadoPagamentoCopyWith<ResultadoPagamento> get copyWith => _$ResultadoPagamentoCopyWithImpl<ResultadoPagamento>(this as ResultadoPagamento, _$identity);

  /// Serializes this ResultadoPagamento to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ResultadoPagamento;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResultadoPagamento&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.mensagem, _this.mensagem) || other.mensagem == _this.mensagem)&&(identical(other.idTransacao, _this.idTransacao) || other.idTransacao == _this.idTransacao)&&(identical(other.forma, _this.forma) || other.forma == _this.forma)&&(identical(other.valorCentavos, _this.valorCentavos) || other.valorCentavos == _this.valorCentavos)&&(identical(other.nsuSitef, _this.nsuSitef) || other.nsuSitef == _this.nsuSitef)&&(identical(other.nsuHost, _this.nsuHost) || other.nsuHost == _this.nsuHost)&&(identical(other.codigoAutorizacao, _this.codigoAutorizacao) || other.codigoAutorizacao == _this.codigoAutorizacao)&&(identical(other.bandeira, _this.bandeira) || other.bandeira == _this.bandeira)&&(identical(other.rede, _this.rede) || other.rede == _this.rede)&&(identical(other.parcelas, _this.parcelas) || other.parcelas == _this.parcelas)&&(identical(other.viaCliente, _this.viaCliente) || other.viaCliente == _this.viaCliente)&&const DeepCollectionEquality().equals(other.dadosBrutos, _this.dadosBrutos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ResultadoPagamento;
  return Object.hash(runtimeType,_this.status,_this.mensagem,_this.idTransacao,_this.forma,_this.valorCentavos,_this.nsuSitef,_this.nsuHost,_this.codigoAutorizacao,_this.bandeira,_this.rede,_this.parcelas,_this.viaCliente,const DeepCollectionEquality().hash(_this.dadosBrutos));
}

@override
String toString() {
  final _this = this as ResultadoPagamento;
  return 'ResultadoPagamento(status: ${_this.status}, mensagem: ${_this.mensagem}, idTransacao: ${_this.idTransacao}, forma: ${_this.forma}, valorCentavos: ${_this.valorCentavos}, nsuSitef: ${_this.nsuSitef}, nsuHost: ${_this.nsuHost}, codigoAutorizacao: ${_this.codigoAutorizacao}, bandeira: ${_this.bandeira}, rede: ${_this.rede}, parcelas: ${_this.parcelas}, viaCliente: ${_this.viaCliente}, dadosBrutos: ${_this.dadosBrutos})';
}


}

/// @nodoc
abstract mixin class $ResultadoPagamentoCopyWith<$Res>  {
  factory $ResultadoPagamentoCopyWith(ResultadoPagamento value, $Res Function(ResultadoPagamento) _then) = _$ResultadoPagamentoCopyWithImpl;
@useResult
$Res call({
 StatusPagamento status, String mensagem, String idTransacao, String forma, int valorCentavos, String? nsuSitef, String? nsuHost, String? codigoAutorizacao, String? bandeira, String? rede, int? parcelas, String? viaCliente, Map<String, String> dadosBrutos
});




}
/// @nodoc
class _$ResultadoPagamentoCopyWithImpl<$Res>
    implements $ResultadoPagamentoCopyWith<$Res> {
  _$ResultadoPagamentoCopyWithImpl(this._self, this._then);

  final ResultadoPagamento _self;
  final $Res Function(ResultadoPagamento) _then;

/// Create a copy of ResultadoPagamento
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? mensagem = null,Object? idTransacao = null,Object? forma = null,Object? valorCentavos = null,Object? nsuSitef = freezed,Object? nsuHost = freezed,Object? codigoAutorizacao = freezed,Object? bandeira = freezed,Object? rede = freezed,Object? parcelas = freezed,Object? viaCliente = freezed,Object? dadosBrutos = null,}) {
  return _then(ResultadoPagamento(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StatusPagamento,mensagem: null == mensagem ? _self.mensagem : mensagem // ignore: cast_nullable_to_non_nullable
as String,idTransacao: null == idTransacao ? _self.idTransacao : idTransacao // ignore: cast_nullable_to_non_nullable
as String,forma: null == forma ? _self.forma : forma // ignore: cast_nullable_to_non_nullable
as String,valorCentavos: null == valorCentavos ? _self.valorCentavos : valorCentavos // ignore: cast_nullable_to_non_nullable
as int,nsuSitef: freezed == nsuSitef ? _self.nsuSitef : nsuSitef // ignore: cast_nullable_to_non_nullable
as String?,nsuHost: freezed == nsuHost ? _self.nsuHost : nsuHost // ignore: cast_nullable_to_non_nullable
as String?,codigoAutorizacao: freezed == codigoAutorizacao ? _self.codigoAutorizacao : codigoAutorizacao // ignore: cast_nullable_to_non_nullable
as String?,bandeira: freezed == bandeira ? _self.bandeira : bandeira // ignore: cast_nullable_to_non_nullable
as String?,rede: freezed == rede ? _self.rede : rede // ignore: cast_nullable_to_non_nullable
as String?,parcelas: freezed == parcelas ? _self.parcelas : parcelas // ignore: cast_nullable_to_non_nullable
as int?,viaCliente: freezed == viaCliente ? _self.viaCliente : viaCliente // ignore: cast_nullable_to_non_nullable
as String?,dadosBrutos: null == dadosBrutos ? _self.dadosBrutos : dadosBrutos // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ResultadoPagamento].
extension ResultadoPagamentoPatterns on ResultadoPagamento {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResultadoPagamento value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResultadoPagamento() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResultadoPagamento value)  $default,){
final _that = this;
switch (_that) {
case _ResultadoPagamento():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResultadoPagamento value)?  $default,){
final _that = this;
switch (_that) {
case _ResultadoPagamento() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StatusPagamento status,  String mensagem,  String idTransacao,  String forma,  int valorCentavos,  String? nsuSitef,  String? nsuHost,  String? codigoAutorizacao,  String? bandeira,  String? rede,  int? parcelas,  String? viaCliente,  Map<String, String> dadosBrutos)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResultadoPagamento() when $default != null:
return $default(_that.status,_that.mensagem,_that.idTransacao,_that.forma,_that.valorCentavos,_that.nsuSitef,_that.nsuHost,_that.codigoAutorizacao,_that.bandeira,_that.rede,_that.parcelas,_that.viaCliente,_that.dadosBrutos);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StatusPagamento status,  String mensagem,  String idTransacao,  String forma,  int valorCentavos,  String? nsuSitef,  String? nsuHost,  String? codigoAutorizacao,  String? bandeira,  String? rede,  int? parcelas,  String? viaCliente,  Map<String, String> dadosBrutos)  $default,) {final _that = this;
switch (_that) {
case _ResultadoPagamento():
return $default(_that.status,_that.mensagem,_that.idTransacao,_that.forma,_that.valorCentavos,_that.nsuSitef,_that.nsuHost,_that.codigoAutorizacao,_that.bandeira,_that.rede,_that.parcelas,_that.viaCliente,_that.dadosBrutos);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StatusPagamento status,  String mensagem,  String idTransacao,  String forma,  int valorCentavos,  String? nsuSitef,  String? nsuHost,  String? codigoAutorizacao,  String? bandeira,  String? rede,  int? parcelas,  String? viaCliente,  Map<String, String> dadosBrutos)?  $default,) {final _that = this;
switch (_that) {
case _ResultadoPagamento() when $default != null:
return $default(_that.status,_that.mensagem,_that.idTransacao,_that.forma,_that.valorCentavos,_that.nsuSitef,_that.nsuHost,_that.codigoAutorizacao,_that.bandeira,_that.rede,_that.parcelas,_that.viaCliente,_that.dadosBrutos);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ResultadoPagamento implements ResultadoPagamento {
  const _ResultadoPagamento({required this.status, this.mensagem = '', required this.idTransacao, required this.forma, required this.valorCentavos, this.nsuSitef, this.nsuHost, this.codigoAutorizacao, this.bandeira, this.rede, this.parcelas, this.viaCliente,  Map<String, String> dadosBrutos = const <String, String>{}}): _dadosBrutos = dadosBrutos;
  factory _ResultadoPagamento.fromJson(Map<String, dynamic> json) => _$ResultadoPagamentoFromJson(json);

@override final  StatusPagamento status;
@override@JsonKey() final  String mensagem;
@override final  String idTransacao;
@override final  String forma;
@override final  int valorCentavos;
@override final  String? nsuSitef;
@override final  String? nsuHost;
@override final  String? codigoAutorizacao;
@override final  String? bandeira;
@override final  String? rede;
@override final  int? parcelas;
@override final  String? viaCliente;
/// Todos os extras devolvidos pelo SiTef, sem tratamento.
 final  Map<String, String> _dadosBrutos;
/// Todos os extras devolvidos pelo SiTef, sem tratamento.
@override@JsonKey() Map<String, String> get dadosBrutos {
  if (_dadosBrutos is EqualUnmodifiableMapView) return _dadosBrutos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_dadosBrutos);
}


/// Create a copy of ResultadoPagamento
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResultadoPagamentoCopyWith<_ResultadoPagamento> get copyWith => __$ResultadoPagamentoCopyWithImpl<_ResultadoPagamento>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResultadoPagamentoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResultadoPagamento&&(identical(other.status, status) || other.status == status)&&(identical(other.mensagem, mensagem) || other.mensagem == mensagem)&&(identical(other.idTransacao, idTransacao) || other.idTransacao == idTransacao)&&(identical(other.forma, forma) || other.forma == forma)&&(identical(other.valorCentavos, valorCentavos) || other.valorCentavos == valorCentavos)&&(identical(other.nsuSitef, nsuSitef) || other.nsuSitef == nsuSitef)&&(identical(other.nsuHost, nsuHost) || other.nsuHost == nsuHost)&&(identical(other.codigoAutorizacao, codigoAutorizacao) || other.codigoAutorizacao == codigoAutorizacao)&&(identical(other.bandeira, bandeira) || other.bandeira == bandeira)&&(identical(other.rede, rede) || other.rede == rede)&&(identical(other.parcelas, parcelas) || other.parcelas == parcelas)&&(identical(other.viaCliente, viaCliente) || other.viaCliente == viaCliente)&&const DeepCollectionEquality().equals(other.dadosBrutos, _dadosBrutos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,mensagem,idTransacao,forma,valorCentavos,nsuSitef,nsuHost,codigoAutorizacao,bandeira,rede,parcelas,viaCliente,const DeepCollectionEquality().hash(_dadosBrutos));
}

@override
String toString() {
    return 'ResultadoPagamento(status: $status, mensagem: $mensagem, idTransacao: $idTransacao, forma: $forma, valorCentavos: $valorCentavos, nsuSitef: $nsuSitef, nsuHost: $nsuHost, codigoAutorizacao: $codigoAutorizacao, bandeira: $bandeira, rede: $rede, parcelas: $parcelas, viaCliente: $viaCliente, dadosBrutos: $dadosBrutos)';
}


}

/// @nodoc
abstract mixin class _$ResultadoPagamentoCopyWith<$Res> implements $ResultadoPagamentoCopyWith<$Res> {
  factory _$ResultadoPagamentoCopyWith(_ResultadoPagamento value, $Res Function(_ResultadoPagamento) _then) = __$ResultadoPagamentoCopyWithImpl;
@override @useResult
$Res call({
 StatusPagamento status, String mensagem, String idTransacao, String forma, int valorCentavos, String? nsuSitef, String? nsuHost, String? codigoAutorizacao, String? bandeira, String? rede, int? parcelas, String? viaCliente, Map<String, String> dadosBrutos
});




}
/// @nodoc
class __$ResultadoPagamentoCopyWithImpl<$Res>
    implements _$ResultadoPagamentoCopyWith<$Res> {
  __$ResultadoPagamentoCopyWithImpl(this._self, this._then);

  final _ResultadoPagamento _self;
  final $Res Function(_ResultadoPagamento) _then;

/// Create a copy of ResultadoPagamento
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? mensagem = null,Object? idTransacao = null,Object? forma = null,Object? valorCentavos = null,Object? nsuSitef = freezed,Object? nsuHost = freezed,Object? codigoAutorizacao = freezed,Object? bandeira = freezed,Object? rede = freezed,Object? parcelas = freezed,Object? viaCliente = freezed,Object? dadosBrutos = null,}) {
  return _then(_ResultadoPagamento(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StatusPagamento,mensagem: null == mensagem ? _self.mensagem : mensagem // ignore: cast_nullable_to_non_nullable
as String,idTransacao: null == idTransacao ? _self.idTransacao : idTransacao // ignore: cast_nullable_to_non_nullable
as String,forma: null == forma ? _self.forma : forma // ignore: cast_nullable_to_non_nullable
as String,valorCentavos: null == valorCentavos ? _self.valorCentavos : valorCentavos // ignore: cast_nullable_to_non_nullable
as int,nsuSitef: freezed == nsuSitef ? _self.nsuSitef : nsuSitef // ignore: cast_nullable_to_non_nullable
as String?,nsuHost: freezed == nsuHost ? _self.nsuHost : nsuHost // ignore: cast_nullable_to_non_nullable
as String?,codigoAutorizacao: freezed == codigoAutorizacao ? _self.codigoAutorizacao : codigoAutorizacao // ignore: cast_nullable_to_non_nullable
as String?,bandeira: freezed == bandeira ? _self.bandeira : bandeira // ignore: cast_nullable_to_non_nullable
as String?,rede: freezed == rede ? _self.rede : rede // ignore: cast_nullable_to_non_nullable
as String?,parcelas: freezed == parcelas ? _self.parcelas : parcelas // ignore: cast_nullable_to_non_nullable
as int?,viaCliente: freezed == viaCliente ? _self.viaCliente : viaCliente // ignore: cast_nullable_to_non_nullable
as String?,dadosBrutos: null == dadosBrutos ? _self._dadosBrutos : dadosBrutos // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

/// @nodoc
mixin _$PedidoPagamento {

 String get idTransacao; int get valorCentavos;/// `pix`, `debito` ou `credito`.
 String get forma; int get parcelas; String? get descricao;
/// Create a copy of PedidoPagamento
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PedidoPagamentoCopyWith<PedidoPagamento> get copyWith => _$PedidoPagamentoCopyWithImpl<PedidoPagamento>(this as PedidoPagamento, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PedidoPagamento;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PedidoPagamento&&(identical(other.idTransacao, _this.idTransacao) || other.idTransacao == _this.idTransacao)&&(identical(other.valorCentavos, _this.valorCentavos) || other.valorCentavos == _this.valorCentavos)&&(identical(other.forma, _this.forma) || other.forma == _this.forma)&&(identical(other.parcelas, _this.parcelas) || other.parcelas == _this.parcelas)&&(identical(other.descricao, _this.descricao) || other.descricao == _this.descricao));
}


@override
int get hashCode {
  final _this = this as PedidoPagamento;
  return Object.hash(runtimeType,_this.idTransacao,_this.valorCentavos,_this.forma,_this.parcelas,_this.descricao);
}

@override
String toString() {
  final _this = this as PedidoPagamento;
  return 'PedidoPagamento(idTransacao: ${_this.idTransacao}, valorCentavos: ${_this.valorCentavos}, forma: ${_this.forma}, parcelas: ${_this.parcelas}, descricao: ${_this.descricao})';
}


}

/// @nodoc
abstract mixin class $PedidoPagamentoCopyWith<$Res>  {
  factory $PedidoPagamentoCopyWith(PedidoPagamento value, $Res Function(PedidoPagamento) _then) = _$PedidoPagamentoCopyWithImpl;
@useResult
$Res call({
 String idTransacao, int valorCentavos, String forma, int parcelas, String? descricao
});




}
/// @nodoc
class _$PedidoPagamentoCopyWithImpl<$Res>
    implements $PedidoPagamentoCopyWith<$Res> {
  _$PedidoPagamentoCopyWithImpl(this._self, this._then);

  final PedidoPagamento _self;
  final $Res Function(PedidoPagamento) _then;

/// Create a copy of PedidoPagamento
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? idTransacao = null,Object? valorCentavos = null,Object? forma = null,Object? parcelas = null,Object? descricao = freezed,}) {
  return _then(PedidoPagamento(
idTransacao: null == idTransacao ? _self.idTransacao : idTransacao // ignore: cast_nullable_to_non_nullable
as String,valorCentavos: null == valorCentavos ? _self.valorCentavos : valorCentavos // ignore: cast_nullable_to_non_nullable
as int,forma: null == forma ? _self.forma : forma // ignore: cast_nullable_to_non_nullable
as String,parcelas: null == parcelas ? _self.parcelas : parcelas // ignore: cast_nullable_to_non_nullable
as int,descricao: freezed == descricao ? _self.descricao : descricao // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PedidoPagamento].
extension PedidoPagamentoPatterns on PedidoPagamento {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PedidoPagamento value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PedidoPagamento() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PedidoPagamento value)  $default,){
final _that = this;
switch (_that) {
case _PedidoPagamento():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PedidoPagamento value)?  $default,){
final _that = this;
switch (_that) {
case _PedidoPagamento() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String idTransacao,  int valorCentavos,  String forma,  int parcelas,  String? descricao)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PedidoPagamento() when $default != null:
return $default(_that.idTransacao,_that.valorCentavos,_that.forma,_that.parcelas,_that.descricao);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String idTransacao,  int valorCentavos,  String forma,  int parcelas,  String? descricao)  $default,) {final _that = this;
switch (_that) {
case _PedidoPagamento():
return $default(_that.idTransacao,_that.valorCentavos,_that.forma,_that.parcelas,_that.descricao);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String idTransacao,  int valorCentavos,  String forma,  int parcelas,  String? descricao)?  $default,) {final _that = this;
switch (_that) {
case _PedidoPagamento() when $default != null:
return $default(_that.idTransacao,_that.valorCentavos,_that.forma,_that.parcelas,_that.descricao);case _:
  return null;

}
}

}

/// @nodoc


class _PedidoPagamento implements PedidoPagamento {
  const _PedidoPagamento({required this.idTransacao, required this.valorCentavos, required this.forma, this.parcelas = 1, this.descricao});
  

@override final  String idTransacao;
@override final  int valorCentavos;
/// `pix`, `debito` ou `credito`.
@override final  String forma;
@override@JsonKey() final  int parcelas;
@override final  String? descricao;

/// Create a copy of PedidoPagamento
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PedidoPagamentoCopyWith<_PedidoPagamento> get copyWith => __$PedidoPagamentoCopyWithImpl<_PedidoPagamento>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PedidoPagamento&&(identical(other.idTransacao, idTransacao) || other.idTransacao == idTransacao)&&(identical(other.valorCentavos, valorCentavos) || other.valorCentavos == valorCentavos)&&(identical(other.forma, forma) || other.forma == forma)&&(identical(other.parcelas, parcelas) || other.parcelas == parcelas)&&(identical(other.descricao, descricao) || other.descricao == descricao));
}


@override
int get hashCode {
    return Object.hash(runtimeType,idTransacao,valorCentavos,forma,parcelas,descricao);
}

@override
String toString() {
    return 'PedidoPagamento(idTransacao: $idTransacao, valorCentavos: $valorCentavos, forma: $forma, parcelas: $parcelas, descricao: $descricao)';
}


}

/// @nodoc
abstract mixin class _$PedidoPagamentoCopyWith<$Res> implements $PedidoPagamentoCopyWith<$Res> {
  factory _$PedidoPagamentoCopyWith(_PedidoPagamento value, $Res Function(_PedidoPagamento) _then) = __$PedidoPagamentoCopyWithImpl;
@override @useResult
$Res call({
 String idTransacao, int valorCentavos, String forma, int parcelas, String? descricao
});




}
/// @nodoc
class __$PedidoPagamentoCopyWithImpl<$Res>
    implements _$PedidoPagamentoCopyWith<$Res> {
  __$PedidoPagamentoCopyWithImpl(this._self, this._then);

  final _PedidoPagamento _self;
  final $Res Function(_PedidoPagamento) _then;

/// Create a copy of PedidoPagamento
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? idTransacao = null,Object? valorCentavos = null,Object? forma = null,Object? parcelas = null,Object? descricao = freezed,}) {
  return _then(_PedidoPagamento(
idTransacao: null == idTransacao ? _self.idTransacao : idTransacao // ignore: cast_nullable_to_non_nullable
as String,valorCentavos: null == valorCentavos ? _self.valorCentavos : valorCentavos // ignore: cast_nullable_to_non_nullable
as int,forma: null == forma ? _self.forma : forma // ignore: cast_nullable_to_non_nullable
as String,parcelas: null == parcelas ? _self.parcelas : parcelas // ignore: cast_nullable_to_non_nullable
as int,descricao: freezed == descricao ? _self.descricao : descricao // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
