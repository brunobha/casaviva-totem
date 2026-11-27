// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'configuracao_viewmodel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConfiguracaoState {

 bool get salvando;/// Erro por campo (`url`, `pin`, `pinConfirmacao`, `empresaSitef`,
/// `enderecoSitef`, `cnpjEstabelecimento`, `cnpjAutomacao`).
 Map<String, String> get erros;/// Falha ao gravar no aparelho.
 String? get erro;/// Gravou com sucesso (a tela fecha ou a raiz troca para o Totem).
 bool get salvo;
/// Create a copy of ConfiguracaoState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfiguracaoStateCopyWith<ConfiguracaoState> get copyWith => _$ConfiguracaoStateCopyWithImpl<ConfiguracaoState>(this as ConfiguracaoState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ConfiguracaoState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfiguracaoState&&(identical(other.salvando, _this.salvando) || other.salvando == _this.salvando)&&const DeepCollectionEquality().equals(other.erros, _this.erros)&&(identical(other.erro, _this.erro) || other.erro == _this.erro)&&(identical(other.salvo, _this.salvo) || other.salvo == _this.salvo));
}


@override
int get hashCode {
  final _this = this as ConfiguracaoState;
  return Object.hash(runtimeType,_this.salvando,const DeepCollectionEquality().hash(_this.erros),_this.erro,_this.salvo);
}

@override
String toString() {
  final _this = this as ConfiguracaoState;
  return 'ConfiguracaoState(salvando: ${_this.salvando}, erros: ${_this.erros}, erro: ${_this.erro}, salvo: ${_this.salvo})';
}


}

/// @nodoc
abstract mixin class $ConfiguracaoStateCopyWith<$Res>  {
  factory $ConfiguracaoStateCopyWith(ConfiguracaoState value, $Res Function(ConfiguracaoState) _then) = _$ConfiguracaoStateCopyWithImpl;
@useResult
$Res call({
 bool salvando, Map<String, String> erros, String? erro, bool salvo
});




}
/// @nodoc
class _$ConfiguracaoStateCopyWithImpl<$Res>
    implements $ConfiguracaoStateCopyWith<$Res> {
  _$ConfiguracaoStateCopyWithImpl(this._self, this._then);

  final ConfiguracaoState _self;
  final $Res Function(ConfiguracaoState) _then;

/// Create a copy of ConfiguracaoState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? salvando = null,Object? erros = null,Object? erro = freezed,Object? salvo = null,}) {
  return _then(ConfiguracaoState(
salvando: null == salvando ? _self.salvando : salvando // ignore: cast_nullable_to_non_nullable
as bool,erros: null == erros ? _self.erros : erros // ignore: cast_nullable_to_non_nullable
as Map<String, String>,erro: freezed == erro ? _self.erro : erro // ignore: cast_nullable_to_non_nullable
as String?,salvo: null == salvo ? _self.salvo : salvo // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfiguracaoState].
extension ConfiguracaoStatePatterns on ConfiguracaoState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfiguracaoState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfiguracaoState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfiguracaoState value)  $default,){
final _that = this;
switch (_that) {
case _ConfiguracaoState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfiguracaoState value)?  $default,){
final _that = this;
switch (_that) {
case _ConfiguracaoState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool salvando,  Map<String, String> erros,  String? erro,  bool salvo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfiguracaoState() when $default != null:
return $default(_that.salvando,_that.erros,_that.erro,_that.salvo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool salvando,  Map<String, String> erros,  String? erro,  bool salvo)  $default,) {final _that = this;
switch (_that) {
case _ConfiguracaoState():
return $default(_that.salvando,_that.erros,_that.erro,_that.salvo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool salvando,  Map<String, String> erros,  String? erro,  bool salvo)?  $default,) {final _that = this;
switch (_that) {
case _ConfiguracaoState() when $default != null:
return $default(_that.salvando,_that.erros,_that.erro,_that.salvo);case _:
  return null;

}
}

}

/// @nodoc


class _ConfiguracaoState implements ConfiguracaoState {
  const _ConfiguracaoState({this.salvando = false,  Map<String, String> erros = const <String, String>{}, this.erro, this.salvo = false}): _erros = erros;
  

@override@JsonKey() final  bool salvando;
/// Erro por campo (`url`, `pin`, `pinConfirmacao`, `empresaSitef`,
/// `enderecoSitef`, `cnpjEstabelecimento`, `cnpjAutomacao`).
 final  Map<String, String> _erros;
/// Erro por campo (`url`, `pin`, `pinConfirmacao`, `empresaSitef`,
/// `enderecoSitef`, `cnpjEstabelecimento`, `cnpjAutomacao`).
@override@JsonKey() Map<String, String> get erros {
  if (_erros is EqualUnmodifiableMapView) return _erros;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_erros);
}

/// Falha ao gravar no aparelho.
@override final  String? erro;
/// Gravou com sucesso (a tela fecha ou a raiz troca para o Totem).
@override@JsonKey() final  bool salvo;

/// Create a copy of ConfiguracaoState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfiguracaoStateCopyWith<_ConfiguracaoState> get copyWith => __$ConfiguracaoStateCopyWithImpl<_ConfiguracaoState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfiguracaoState&&(identical(other.salvando, salvando) || other.salvando == salvando)&&const DeepCollectionEquality().equals(other.erros, _erros)&&(identical(other.erro, erro) || other.erro == erro)&&(identical(other.salvo, salvo) || other.salvo == salvo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,salvando,const DeepCollectionEquality().hash(_erros),erro,salvo);
}

@override
String toString() {
    return 'ConfiguracaoState(salvando: $salvando, erros: $erros, erro: $erro, salvo: $salvo)';
}


}

/// @nodoc
abstract mixin class _$ConfiguracaoStateCopyWith<$Res> implements $ConfiguracaoStateCopyWith<$Res> {
  factory _$ConfiguracaoStateCopyWith(_ConfiguracaoState value, $Res Function(_ConfiguracaoState) _then) = __$ConfiguracaoStateCopyWithImpl;
@override @useResult
$Res call({
 bool salvando, Map<String, String> erros, String? erro, bool salvo
});




}
/// @nodoc
class __$ConfiguracaoStateCopyWithImpl<$Res>
    implements _$ConfiguracaoStateCopyWith<$Res> {
  __$ConfiguracaoStateCopyWithImpl(this._self, this._then);

  final _ConfiguracaoState _self;
  final $Res Function(_ConfiguracaoState) _then;

/// Create a copy of ConfiguracaoState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? salvando = null,Object? erros = null,Object? erro = freezed,Object? salvo = null,}) {
  return _then(_ConfiguracaoState(
salvando: null == salvando ? _self.salvando : salvando // ignore: cast_nullable_to_non_nullable
as bool,erros: null == erros ? _self._erros : erros // ignore: cast_nullable_to_non_nullable
as Map<String, String>,erro: freezed == erro ? _self.erro : erro // ignore: cast_nullable_to_non_nullable
as String?,salvo: null == salvo ? _self.salvo : salvo // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
