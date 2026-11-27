// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'manutencao_viewmodel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ManutencaoState {

 bool get ocupado; EstadoAparelho? get aparelho; int get pendentes;/// Resultado da última ação (mostrado no rodapé).
 String? get mensagem;
/// Create a copy of ManutencaoState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManutencaoStateCopyWith<ManutencaoState> get copyWith => _$ManutencaoStateCopyWithImpl<ManutencaoState>(this as ManutencaoState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ManutencaoState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManutencaoState&&(identical(other.ocupado, _this.ocupado) || other.ocupado == _this.ocupado)&&(identical(other.aparelho, _this.aparelho) || other.aparelho == _this.aparelho)&&(identical(other.pendentes, _this.pendentes) || other.pendentes == _this.pendentes)&&(identical(other.mensagem, _this.mensagem) || other.mensagem == _this.mensagem));
}


@override
int get hashCode {
  final _this = this as ManutencaoState;
  return Object.hash(runtimeType,_this.ocupado,_this.aparelho,_this.pendentes,_this.mensagem);
}

@override
String toString() {
  final _this = this as ManutencaoState;
  return 'ManutencaoState(ocupado: ${_this.ocupado}, aparelho: ${_this.aparelho}, pendentes: ${_this.pendentes}, mensagem: ${_this.mensagem})';
}


}

/// @nodoc
abstract mixin class $ManutencaoStateCopyWith<$Res>  {
  factory $ManutencaoStateCopyWith(ManutencaoState value, $Res Function(ManutencaoState) _then) = _$ManutencaoStateCopyWithImpl;
@useResult
$Res call({
 bool ocupado, EstadoAparelho? aparelho, int pendentes, String? mensagem
});


$EstadoAparelhoCopyWith<$Res>? get aparelho;

}
/// @nodoc
class _$ManutencaoStateCopyWithImpl<$Res>
    implements $ManutencaoStateCopyWith<$Res> {
  _$ManutencaoStateCopyWithImpl(this._self, this._then);

  final ManutencaoState _self;
  final $Res Function(ManutencaoState) _then;

/// Create a copy of ManutencaoState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ocupado = null,Object? aparelho = freezed,Object? pendentes = null,Object? mensagem = freezed,}) {
  return _then(ManutencaoState(
ocupado: null == ocupado ? _self.ocupado : ocupado // ignore: cast_nullable_to_non_nullable
as bool,aparelho: freezed == aparelho ? _self.aparelho : aparelho // ignore: cast_nullable_to_non_nullable
as EstadoAparelho?,pendentes: null == pendentes ? _self.pendentes : pendentes // ignore: cast_nullable_to_non_nullable
as int,mensagem: freezed == mensagem ? _self.mensagem : mensagem // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ManutencaoState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EstadoAparelhoCopyWith<$Res>? get aparelho {
    if (_self.aparelho == null) {
    return null;
  }

  return $EstadoAparelhoCopyWith<$Res>(_self.aparelho!, (value) {
    return _then(_self.copyWith(aparelho: value));
  });
}
}


/// Adds pattern-matching-related methods to [ManutencaoState].
extension ManutencaoStatePatterns on ManutencaoState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManutencaoState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManutencaoState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManutencaoState value)  $default,){
final _that = this;
switch (_that) {
case _ManutencaoState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManutencaoState value)?  $default,){
final _that = this;
switch (_that) {
case _ManutencaoState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool ocupado,  EstadoAparelho? aparelho,  int pendentes,  String? mensagem)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManutencaoState() when $default != null:
return $default(_that.ocupado,_that.aparelho,_that.pendentes,_that.mensagem);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool ocupado,  EstadoAparelho? aparelho,  int pendentes,  String? mensagem)  $default,) {final _that = this;
switch (_that) {
case _ManutencaoState():
return $default(_that.ocupado,_that.aparelho,_that.pendentes,_that.mensagem);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool ocupado,  EstadoAparelho? aparelho,  int pendentes,  String? mensagem)?  $default,) {final _that = this;
switch (_that) {
case _ManutencaoState() when $default != null:
return $default(_that.ocupado,_that.aparelho,_that.pendentes,_that.mensagem);case _:
  return null;

}
}

}

/// @nodoc


class _ManutencaoState implements ManutencaoState {
  const _ManutencaoState({this.ocupado = false, this.aparelho, this.pendentes = 0, this.mensagem});
  

@override@JsonKey() final  bool ocupado;
@override final  EstadoAparelho? aparelho;
@override@JsonKey() final  int pendentes;
/// Resultado da última ação (mostrado no rodapé).
@override final  String? mensagem;

/// Create a copy of ManutencaoState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManutencaoStateCopyWith<_ManutencaoState> get copyWith => __$ManutencaoStateCopyWithImpl<_ManutencaoState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManutencaoState&&(identical(other.ocupado, ocupado) || other.ocupado == ocupado)&&(identical(other.aparelho, aparelho) || other.aparelho == aparelho)&&(identical(other.pendentes, pendentes) || other.pendentes == pendentes)&&(identical(other.mensagem, mensagem) || other.mensagem == mensagem));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ocupado,aparelho,pendentes,mensagem);
}

@override
String toString() {
    return 'ManutencaoState(ocupado: $ocupado, aparelho: $aparelho, pendentes: $pendentes, mensagem: $mensagem)';
}


}

/// @nodoc
abstract mixin class _$ManutencaoStateCopyWith<$Res> implements $ManutencaoStateCopyWith<$Res> {
  factory _$ManutencaoStateCopyWith(_ManutencaoState value, $Res Function(_ManutencaoState) _then) = __$ManutencaoStateCopyWithImpl;
@override @useResult
$Res call({
 bool ocupado, EstadoAparelho? aparelho, int pendentes, String? mensagem
});


@override $EstadoAparelhoCopyWith<$Res>? get aparelho;

}
/// @nodoc
class __$ManutencaoStateCopyWithImpl<$Res>
    implements _$ManutencaoStateCopyWith<$Res> {
  __$ManutencaoStateCopyWithImpl(this._self, this._then);

  final _ManutencaoState _self;
  final $Res Function(_ManutencaoState) _then;

/// Create a copy of ManutencaoState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ocupado = null,Object? aparelho = freezed,Object? pendentes = null,Object? mensagem = freezed,}) {
  return _then(_ManutencaoState(
ocupado: null == ocupado ? _self.ocupado : ocupado // ignore: cast_nullable_to_non_nullable
as bool,aparelho: freezed == aparelho ? _self.aparelho : aparelho // ignore: cast_nullable_to_non_nullable
as EstadoAparelho?,pendentes: null == pendentes ? _self.pendentes : pendentes // ignore: cast_nullable_to_non_nullable
as int,mensagem: freezed == mensagem ? _self.mensagem : mensagem // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ManutencaoState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EstadoAparelhoCopyWith<$Res>? get aparelho {
    if (_self.aparelho == null) {
    return null;
  }

  return $EstadoAparelhoCopyWith<$Res>(_self.aparelho!, (value) {
    return _then(_self.copyWith(aparelho: value));
  });
}
}

// dart format on
