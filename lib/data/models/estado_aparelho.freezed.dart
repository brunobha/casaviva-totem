// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'estado_aparelho.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EstadoAparelho {

 bool get clover;/// Clover Kiosk (recurso `CUSTOMER_ONLY`).
 bool get kiosk; bool get modoCliente; bool get impressoraOk; String get idAparelho; String get modelo; String get versaoAndroid;
/// Create a copy of EstadoAparelho
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EstadoAparelhoCopyWith<EstadoAparelho> get copyWith => _$EstadoAparelhoCopyWithImpl<EstadoAparelho>(this as EstadoAparelho, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EstadoAparelho;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EstadoAparelho&&(identical(other.clover, _this.clover) || other.clover == _this.clover)&&(identical(other.kiosk, _this.kiosk) || other.kiosk == _this.kiosk)&&(identical(other.modoCliente, _this.modoCliente) || other.modoCliente == _this.modoCliente)&&(identical(other.impressoraOk, _this.impressoraOk) || other.impressoraOk == _this.impressoraOk)&&(identical(other.idAparelho, _this.idAparelho) || other.idAparelho == _this.idAparelho)&&(identical(other.modelo, _this.modelo) || other.modelo == _this.modelo)&&(identical(other.versaoAndroid, _this.versaoAndroid) || other.versaoAndroid == _this.versaoAndroid));
}


@override
int get hashCode {
  final _this = this as EstadoAparelho;
  return Object.hash(runtimeType,_this.clover,_this.kiosk,_this.modoCliente,_this.impressoraOk,_this.idAparelho,_this.modelo,_this.versaoAndroid);
}

@override
String toString() {
  final _this = this as EstadoAparelho;
  return 'EstadoAparelho(clover: ${_this.clover}, kiosk: ${_this.kiosk}, modoCliente: ${_this.modoCliente}, impressoraOk: ${_this.impressoraOk}, idAparelho: ${_this.idAparelho}, modelo: ${_this.modelo}, versaoAndroid: ${_this.versaoAndroid})';
}


}

/// @nodoc
abstract mixin class $EstadoAparelhoCopyWith<$Res>  {
  factory $EstadoAparelhoCopyWith(EstadoAparelho value, $Res Function(EstadoAparelho) _then) = _$EstadoAparelhoCopyWithImpl;
@useResult
$Res call({
 bool clover, bool kiosk, bool modoCliente, bool impressoraOk, String idAparelho, String modelo, String versaoAndroid
});




}
/// @nodoc
class _$EstadoAparelhoCopyWithImpl<$Res>
    implements $EstadoAparelhoCopyWith<$Res> {
  _$EstadoAparelhoCopyWithImpl(this._self, this._then);

  final EstadoAparelho _self;
  final $Res Function(EstadoAparelho) _then;

/// Create a copy of EstadoAparelho
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clover = null,Object? kiosk = null,Object? modoCliente = null,Object? impressoraOk = null,Object? idAparelho = null,Object? modelo = null,Object? versaoAndroid = null,}) {
  return _then(EstadoAparelho(
clover: null == clover ? _self.clover : clover // ignore: cast_nullable_to_non_nullable
as bool,kiosk: null == kiosk ? _self.kiosk : kiosk // ignore: cast_nullable_to_non_nullable
as bool,modoCliente: null == modoCliente ? _self.modoCliente : modoCliente // ignore: cast_nullable_to_non_nullable
as bool,impressoraOk: null == impressoraOk ? _self.impressoraOk : impressoraOk // ignore: cast_nullable_to_non_nullable
as bool,idAparelho: null == idAparelho ? _self.idAparelho : idAparelho // ignore: cast_nullable_to_non_nullable
as String,modelo: null == modelo ? _self.modelo : modelo // ignore: cast_nullable_to_non_nullable
as String,versaoAndroid: null == versaoAndroid ? _self.versaoAndroid : versaoAndroid // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EstadoAparelho].
extension EstadoAparelhoPatterns on EstadoAparelho {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EstadoAparelho value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EstadoAparelho() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EstadoAparelho value)  $default,){
final _that = this;
switch (_that) {
case _EstadoAparelho():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EstadoAparelho value)?  $default,){
final _that = this;
switch (_that) {
case _EstadoAparelho() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool clover,  bool kiosk,  bool modoCliente,  bool impressoraOk,  String idAparelho,  String modelo,  String versaoAndroid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EstadoAparelho() when $default != null:
return $default(_that.clover,_that.kiosk,_that.modoCliente,_that.impressoraOk,_that.idAparelho,_that.modelo,_that.versaoAndroid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool clover,  bool kiosk,  bool modoCliente,  bool impressoraOk,  String idAparelho,  String modelo,  String versaoAndroid)  $default,) {final _that = this;
switch (_that) {
case _EstadoAparelho():
return $default(_that.clover,_that.kiosk,_that.modoCliente,_that.impressoraOk,_that.idAparelho,_that.modelo,_that.versaoAndroid);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool clover,  bool kiosk,  bool modoCliente,  bool impressoraOk,  String idAparelho,  String modelo,  String versaoAndroid)?  $default,) {final _that = this;
switch (_that) {
case _EstadoAparelho() when $default != null:
return $default(_that.clover,_that.kiosk,_that.modoCliente,_that.impressoraOk,_that.idAparelho,_that.modelo,_that.versaoAndroid);case _:
  return null;

}
}

}

/// @nodoc


class _EstadoAparelho implements EstadoAparelho {
  const _EstadoAparelho({this.clover = false, this.kiosk = false, this.modoCliente = false, this.impressoraOk = false, this.idAparelho = '', this.modelo = '', this.versaoAndroid = ''});
  

@override@JsonKey() final  bool clover;
/// Clover Kiosk (recurso `CUSTOMER_ONLY`).
@override@JsonKey() final  bool kiosk;
@override@JsonKey() final  bool modoCliente;
@override@JsonKey() final  bool impressoraOk;
@override@JsonKey() final  String idAparelho;
@override@JsonKey() final  String modelo;
@override@JsonKey() final  String versaoAndroid;

/// Create a copy of EstadoAparelho
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EstadoAparelhoCopyWith<_EstadoAparelho> get copyWith => __$EstadoAparelhoCopyWithImpl<_EstadoAparelho>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EstadoAparelho&&(identical(other.clover, clover) || other.clover == clover)&&(identical(other.kiosk, kiosk) || other.kiosk == kiosk)&&(identical(other.modoCliente, modoCliente) || other.modoCliente == modoCliente)&&(identical(other.impressoraOk, impressoraOk) || other.impressoraOk == impressoraOk)&&(identical(other.idAparelho, idAparelho) || other.idAparelho == idAparelho)&&(identical(other.modelo, modelo) || other.modelo == modelo)&&(identical(other.versaoAndroid, versaoAndroid) || other.versaoAndroid == versaoAndroid));
}


@override
int get hashCode {
    return Object.hash(runtimeType,clover,kiosk,modoCliente,impressoraOk,idAparelho,modelo,versaoAndroid);
}

@override
String toString() {
    return 'EstadoAparelho(clover: $clover, kiosk: $kiosk, modoCliente: $modoCliente, impressoraOk: $impressoraOk, idAparelho: $idAparelho, modelo: $modelo, versaoAndroid: $versaoAndroid)';
}


}

/// @nodoc
abstract mixin class _$EstadoAparelhoCopyWith<$Res> implements $EstadoAparelhoCopyWith<$Res> {
  factory _$EstadoAparelhoCopyWith(_EstadoAparelho value, $Res Function(_EstadoAparelho) _then) = __$EstadoAparelhoCopyWithImpl;
@override @useResult
$Res call({
 bool clover, bool kiosk, bool modoCliente, bool impressoraOk, String idAparelho, String modelo, String versaoAndroid
});




}
/// @nodoc
class __$EstadoAparelhoCopyWithImpl<$Res>
    implements _$EstadoAparelhoCopyWith<$Res> {
  __$EstadoAparelhoCopyWithImpl(this._self, this._then);

  final _EstadoAparelho _self;
  final $Res Function(_EstadoAparelho) _then;

/// Create a copy of EstadoAparelho
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clover = null,Object? kiosk = null,Object? modoCliente = null,Object? impressoraOk = null,Object? idAparelho = null,Object? modelo = null,Object? versaoAndroid = null,}) {
  return _then(_EstadoAparelho(
clover: null == clover ? _self.clover : clover // ignore: cast_nullable_to_non_nullable
as bool,kiosk: null == kiosk ? _self.kiosk : kiosk // ignore: cast_nullable_to_non_nullable
as bool,modoCliente: null == modoCliente ? _self.modoCliente : modoCliente // ignore: cast_nullable_to_non_nullable
as bool,impressoraOk: null == impressoraOk ? _self.impressoraOk : impressoraOk // ignore: cast_nullable_to_non_nullable
as bool,idAparelho: null == idAparelho ? _self.idAparelho : idAparelho // ignore: cast_nullable_to_non_nullable
as String,modelo: null == modelo ? _self.modelo : modelo // ignore: cast_nullable_to_non_nullable
as String,versaoAndroid: null == versaoAndroid ? _self.versaoAndroid : versaoAndroid // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
