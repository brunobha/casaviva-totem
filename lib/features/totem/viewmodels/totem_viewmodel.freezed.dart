// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'totem_viewmodel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TotemState {

 FaseTotem get fase; bool get simulado; String get versao;/// Contador: cada aumento pede à View para recarregar a página.
 int get pedidoRecarga; String? get motivo;
/// Create a copy of TotemState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TotemStateCopyWith<TotemState> get copyWith => _$TotemStateCopyWithImpl<TotemState>(this as TotemState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TotemState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TotemState&&(identical(other.fase, _this.fase) || other.fase == _this.fase)&&(identical(other.simulado, _this.simulado) || other.simulado == _this.simulado)&&(identical(other.versao, _this.versao) || other.versao == _this.versao)&&(identical(other.pedidoRecarga, _this.pedidoRecarga) || other.pedidoRecarga == _this.pedidoRecarga)&&(identical(other.motivo, _this.motivo) || other.motivo == _this.motivo));
}


@override
int get hashCode {
  final _this = this as TotemState;
  return Object.hash(runtimeType,_this.fase,_this.simulado,_this.versao,_this.pedidoRecarga,_this.motivo);
}

@override
String toString() {
  final _this = this as TotemState;
  return 'TotemState(fase: ${_this.fase}, simulado: ${_this.simulado}, versao: ${_this.versao}, pedidoRecarga: ${_this.pedidoRecarga}, motivo: ${_this.motivo})';
}


}

/// @nodoc
abstract mixin class $TotemStateCopyWith<$Res>  {
  factory $TotemStateCopyWith(TotemState value, $Res Function(TotemState) _then) = _$TotemStateCopyWithImpl;
@useResult
$Res call({
 FaseTotem fase, bool simulado, String versao, int pedidoRecarga, String? motivo
});




}
/// @nodoc
class _$TotemStateCopyWithImpl<$Res>
    implements $TotemStateCopyWith<$Res> {
  _$TotemStateCopyWithImpl(this._self, this._then);

  final TotemState _self;
  final $Res Function(TotemState) _then;

/// Create a copy of TotemState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fase = null,Object? simulado = null,Object? versao = null,Object? pedidoRecarga = null,Object? motivo = freezed,}) {
  return _then(TotemState(
fase: null == fase ? _self.fase : fase // ignore: cast_nullable_to_non_nullable
as FaseTotem,simulado: null == simulado ? _self.simulado : simulado // ignore: cast_nullable_to_non_nullable
as bool,versao: null == versao ? _self.versao : versao // ignore: cast_nullable_to_non_nullable
as String,pedidoRecarga: null == pedidoRecarga ? _self.pedidoRecarga : pedidoRecarga // ignore: cast_nullable_to_non_nullable
as int,motivo: freezed == motivo ? _self.motivo : motivo // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TotemState].
extension TotemStatePatterns on TotemState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TotemState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TotemState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TotemState value)  $default,){
final _that = this;
switch (_that) {
case _TotemState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TotemState value)?  $default,){
final _that = this;
switch (_that) {
case _TotemState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FaseTotem fase,  bool simulado,  String versao,  int pedidoRecarga,  String? motivo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TotemState() when $default != null:
return $default(_that.fase,_that.simulado,_that.versao,_that.pedidoRecarga,_that.motivo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FaseTotem fase,  bool simulado,  String versao,  int pedidoRecarga,  String? motivo)  $default,) {final _that = this;
switch (_that) {
case _TotemState():
return $default(_that.fase,_that.simulado,_that.versao,_that.pedidoRecarga,_that.motivo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FaseTotem fase,  bool simulado,  String versao,  int pedidoRecarga,  String? motivo)?  $default,) {final _that = this;
switch (_that) {
case _TotemState() when $default != null:
return $default(_that.fase,_that.simulado,_that.versao,_that.pedidoRecarga,_that.motivo);case _:
  return null;

}
}

}

/// @nodoc


class _TotemState implements TotemState {
  const _TotemState({this.fase = FaseTotem.iniciando, this.simulado = false, this.versao = '', this.pedidoRecarga = 0, this.motivo});
  

@override@JsonKey() final  FaseTotem fase;
@override@JsonKey() final  bool simulado;
@override@JsonKey() final  String versao;
/// Contador: cada aumento pede à View para recarregar a página.
@override@JsonKey() final  int pedidoRecarga;
@override final  String? motivo;

/// Create a copy of TotemState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TotemStateCopyWith<_TotemState> get copyWith => __$TotemStateCopyWithImpl<_TotemState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TotemState&&(identical(other.fase, fase) || other.fase == fase)&&(identical(other.simulado, simulado) || other.simulado == simulado)&&(identical(other.versao, versao) || other.versao == versao)&&(identical(other.pedidoRecarga, pedidoRecarga) || other.pedidoRecarga == pedidoRecarga)&&(identical(other.motivo, motivo) || other.motivo == motivo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,fase,simulado,versao,pedidoRecarga,motivo);
}

@override
String toString() {
    return 'TotemState(fase: $fase, simulado: $simulado, versao: $versao, pedidoRecarga: $pedidoRecarga, motivo: $motivo)';
}


}

/// @nodoc
abstract mixin class _$TotemStateCopyWith<$Res> implements $TotemStateCopyWith<$Res> {
  factory _$TotemStateCopyWith(_TotemState value, $Res Function(_TotemState) _then) = __$TotemStateCopyWithImpl;
@override @useResult
$Res call({
 FaseTotem fase, bool simulado, String versao, int pedidoRecarga, String? motivo
});




}
/// @nodoc
class __$TotemStateCopyWithImpl<$Res>
    implements _$TotemStateCopyWith<$Res> {
  __$TotemStateCopyWithImpl(this._self, this._then);

  final _TotemState _self;
  final $Res Function(_TotemState) _then;

/// Create a copy of TotemState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fase = null,Object? simulado = null,Object? versao = null,Object? pedidoRecarga = null,Object? motivo = freezed,}) {
  return _then(_TotemState(
fase: null == fase ? _self.fase : fase // ignore: cast_nullable_to_non_nullable
as FaseTotem,simulado: null == simulado ? _self.simulado : simulado // ignore: cast_nullable_to_non_nullable
as bool,versao: null == versao ? _self.versao : versao // ignore: cast_nullable_to_non_nullable
as String,pedidoRecarga: null == pedidoRecarga ? _self.pedidoRecarga : pedidoRecarga // ignore: cast_nullable_to_non_nullable
as int,motivo: freezed == motivo ? _self.motivo : motivo // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
