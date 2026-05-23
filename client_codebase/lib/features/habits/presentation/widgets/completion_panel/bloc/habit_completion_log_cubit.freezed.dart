// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_completion_log_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitCompletionLogCubitState {

 int get cost; int get currentGold; bool get canAfford;
/// Create a copy of HabitCompletionLogCubitState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitCompletionLogCubitStateCopyWith<HabitCompletionLogCubitState> get copyWith => _$HabitCompletionLogCubitStateCopyWithImpl<HabitCompletionLogCubitState>(this as HabitCompletionLogCubitState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitCompletionLogCubitState&&(identical(other.cost, cost) || other.cost == cost)&&(identical(other.currentGold, currentGold) || other.currentGold == currentGold)&&(identical(other.canAfford, canAfford) || other.canAfford == canAfford));
}


@override
int get hashCode => Object.hash(runtimeType,cost,currentGold,canAfford);

@override
String toString() {
  return 'HabitCompletionLogCubitState(cost: $cost, currentGold: $currentGold, canAfford: $canAfford)';
}


}

/// @nodoc
abstract mixin class $HabitCompletionLogCubitStateCopyWith<$Res>  {
  factory $HabitCompletionLogCubitStateCopyWith(HabitCompletionLogCubitState value, $Res Function(HabitCompletionLogCubitState) _then) = _$HabitCompletionLogCubitStateCopyWithImpl;
@useResult
$Res call({
 int cost, int currentGold, bool canAfford
});




}
/// @nodoc
class _$HabitCompletionLogCubitStateCopyWithImpl<$Res>
    implements $HabitCompletionLogCubitStateCopyWith<$Res> {
  _$HabitCompletionLogCubitStateCopyWithImpl(this._self, this._then);

  final HabitCompletionLogCubitState _self;
  final $Res Function(HabitCompletionLogCubitState) _then;

/// Create a copy of HabitCompletionLogCubitState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cost = null,Object? currentGold = null,Object? canAfford = null,}) {
  return _then(_self.copyWith(
cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as int,currentGold: null == currentGold ? _self.currentGold : currentGold // ignore: cast_nullable_to_non_nullable
as int,canAfford: null == canAfford ? _self.canAfford : canAfford // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitCompletionLogCubitState].
extension HabitCompletionLogCubitStatePatterns on HabitCompletionLogCubitState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitCompletionLogCubitState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitCompletionLogCubitState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitCompletionLogCubitState value)  $default,){
final _that = this;
switch (_that) {
case _HabitCompletionLogCubitState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitCompletionLogCubitState value)?  $default,){
final _that = this;
switch (_that) {
case _HabitCompletionLogCubitState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int cost,  int currentGold,  bool canAfford)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitCompletionLogCubitState() when $default != null:
return $default(_that.cost,_that.currentGold,_that.canAfford);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int cost,  int currentGold,  bool canAfford)  $default,) {final _that = this;
switch (_that) {
case _HabitCompletionLogCubitState():
return $default(_that.cost,_that.currentGold,_that.canAfford);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int cost,  int currentGold,  bool canAfford)?  $default,) {final _that = this;
switch (_that) {
case _HabitCompletionLogCubitState() when $default != null:
return $default(_that.cost,_that.currentGold,_that.canAfford);case _:
  return null;

}
}

}

/// @nodoc


class _HabitCompletionLogCubitState implements HabitCompletionLogCubitState {
  const _HabitCompletionLogCubitState({this.cost = 0, this.currentGold = 0, this.canAfford = true});
  

@override@JsonKey() final  int cost;
@override@JsonKey() final  int currentGold;
@override@JsonKey() final  bool canAfford;

/// Create a copy of HabitCompletionLogCubitState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitCompletionLogCubitStateCopyWith<_HabitCompletionLogCubitState> get copyWith => __$HabitCompletionLogCubitStateCopyWithImpl<_HabitCompletionLogCubitState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitCompletionLogCubitState&&(identical(other.cost, cost) || other.cost == cost)&&(identical(other.currentGold, currentGold) || other.currentGold == currentGold)&&(identical(other.canAfford, canAfford) || other.canAfford == canAfford));
}


@override
int get hashCode => Object.hash(runtimeType,cost,currentGold,canAfford);

@override
String toString() {
  return 'HabitCompletionLogCubitState(cost: $cost, currentGold: $currentGold, canAfford: $canAfford)';
}


}

/// @nodoc
abstract mixin class _$HabitCompletionLogCubitStateCopyWith<$Res> implements $HabitCompletionLogCubitStateCopyWith<$Res> {
  factory _$HabitCompletionLogCubitStateCopyWith(_HabitCompletionLogCubitState value, $Res Function(_HabitCompletionLogCubitState) _then) = __$HabitCompletionLogCubitStateCopyWithImpl;
@override @useResult
$Res call({
 int cost, int currentGold, bool canAfford
});




}
/// @nodoc
class __$HabitCompletionLogCubitStateCopyWithImpl<$Res>
    implements _$HabitCompletionLogCubitStateCopyWith<$Res> {
  __$HabitCompletionLogCubitStateCopyWithImpl(this._self, this._then);

  final _HabitCompletionLogCubitState _self;
  final $Res Function(_HabitCompletionLogCubitState) _then;

/// Create a copy of HabitCompletionLogCubitState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cost = null,Object? currentGold = null,Object? canAfford = null,}) {
  return _then(_HabitCompletionLogCubitState(
cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as int,currentGold: null == currentGold ? _self.currentGold : currentGold // ignore: cast_nullable_to_non_nullable
as int,canAfford: null == canAfford ? _self.canAfford : canAfford // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
