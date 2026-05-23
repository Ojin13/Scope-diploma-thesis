// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lifegrid_tutorial_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LifegridTutorialState {

 LifegridTutorialStage get stage;
/// Create a copy of LifegridTutorialState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LifegridTutorialStateCopyWith<LifegridTutorialState> get copyWith => _$LifegridTutorialStateCopyWithImpl<LifegridTutorialState>(this as LifegridTutorialState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LifegridTutorialState&&(identical(other.stage, stage) || other.stage == stage));
}


@override
int get hashCode => Object.hash(runtimeType,stage);

@override
String toString() {
  return 'LifegridTutorialState(stage: $stage)';
}


}

/// @nodoc
abstract mixin class $LifegridTutorialStateCopyWith<$Res>  {
  factory $LifegridTutorialStateCopyWith(LifegridTutorialState value, $Res Function(LifegridTutorialState) _then) = _$LifegridTutorialStateCopyWithImpl;
@useResult
$Res call({
 LifegridTutorialStage stage
});




}
/// @nodoc
class _$LifegridTutorialStateCopyWithImpl<$Res>
    implements $LifegridTutorialStateCopyWith<$Res> {
  _$LifegridTutorialStateCopyWithImpl(this._self, this._then);

  final LifegridTutorialState _self;
  final $Res Function(LifegridTutorialState) _then;

/// Create a copy of LifegridTutorialState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stage = null,}) {
  return _then(_self.copyWith(
stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as LifegridTutorialStage,
  ));
}

}


/// Adds pattern-matching-related methods to [LifegridTutorialState].
extension LifegridTutorialStatePatterns on LifegridTutorialState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LifegridTutorialState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LifegridTutorialState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LifegridTutorialState value)  $default,){
final _that = this;
switch (_that) {
case _LifegridTutorialState():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LifegridTutorialState value)?  $default,){
final _that = this;
switch (_that) {
case _LifegridTutorialState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LifegridTutorialStage stage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LifegridTutorialState() when $default != null:
return $default(_that.stage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LifegridTutorialStage stage)  $default,) {final _that = this;
switch (_that) {
case _LifegridTutorialState():
return $default(_that.stage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LifegridTutorialStage stage)?  $default,) {final _that = this;
switch (_that) {
case _LifegridTutorialState() when $default != null:
return $default(_that.stage);case _:
  return null;

}
}

}

/// @nodoc


class _LifegridTutorialState implements LifegridTutorialState {
  const _LifegridTutorialState({this.stage = LifegridTutorialStage.hidden});
  

@override@JsonKey() final  LifegridTutorialStage stage;

/// Create a copy of LifegridTutorialState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LifegridTutorialStateCopyWith<_LifegridTutorialState> get copyWith => __$LifegridTutorialStateCopyWithImpl<_LifegridTutorialState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LifegridTutorialState&&(identical(other.stage, stage) || other.stage == stage));
}


@override
int get hashCode => Object.hash(runtimeType,stage);

@override
String toString() {
  return 'LifegridTutorialState(stage: $stage)';
}


}

/// @nodoc
abstract mixin class _$LifegridTutorialStateCopyWith<$Res> implements $LifegridTutorialStateCopyWith<$Res> {
  factory _$LifegridTutorialStateCopyWith(_LifegridTutorialState value, $Res Function(_LifegridTutorialState) _then) = __$LifegridTutorialStateCopyWithImpl;
@override @useResult
$Res call({
 LifegridTutorialStage stage
});




}
/// @nodoc
class __$LifegridTutorialStateCopyWithImpl<$Res>
    implements _$LifegridTutorialStateCopyWith<$Res> {
  __$LifegridTutorialStateCopyWithImpl(this._self, this._then);

  final _LifegridTutorialState _self;
  final $Res Function(_LifegridTutorialState) _then;

/// Create a copy of LifegridTutorialState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stage = null,}) {
  return _then(_LifegridTutorialState(
stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as LifegridTutorialStage,
  ));
}


}

// dart format on
