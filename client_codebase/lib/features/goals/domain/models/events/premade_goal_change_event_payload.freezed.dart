// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_goal_change_event_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PremadeGoalChangeEventPayload {

 String get goalId; bool get isAdded;
/// Create a copy of PremadeGoalChangeEventPayload
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeGoalChangeEventPayloadCopyWith<PremadeGoalChangeEventPayload> get copyWith => _$PremadeGoalChangeEventPayloadCopyWithImpl<PremadeGoalChangeEventPayload>(this as PremadeGoalChangeEventPayload, _$identity);

  /// Serializes this PremadeGoalChangeEventPayload to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeGoalChangeEventPayload&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.isAdded, isAdded) || other.isAdded == isAdded));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,goalId,isAdded);

@override
String toString() {
  return 'PremadeGoalChangeEventPayload(goalId: $goalId, isAdded: $isAdded)';
}


}

/// @nodoc
abstract mixin class $PremadeGoalChangeEventPayloadCopyWith<$Res>  {
  factory $PremadeGoalChangeEventPayloadCopyWith(PremadeGoalChangeEventPayload value, $Res Function(PremadeGoalChangeEventPayload) _then) = _$PremadeGoalChangeEventPayloadCopyWithImpl;
@useResult
$Res call({
 String goalId, bool isAdded
});




}
/// @nodoc
class _$PremadeGoalChangeEventPayloadCopyWithImpl<$Res>
    implements $PremadeGoalChangeEventPayloadCopyWith<$Res> {
  _$PremadeGoalChangeEventPayloadCopyWithImpl(this._self, this._then);

  final PremadeGoalChangeEventPayload _self;
  final $Res Function(PremadeGoalChangeEventPayload) _then;

/// Create a copy of PremadeGoalChangeEventPayload
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? goalId = null,Object? isAdded = null,}) {
  return _then(_self.copyWith(
goalId: null == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String,isAdded: null == isAdded ? _self.isAdded : isAdded // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PremadeGoalChangeEventPayload].
extension PremadeGoalChangeEventPayloadPatterns on PremadeGoalChangeEventPayload {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeGoalChangeEventPayload value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeGoalChangeEventPayload() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeGoalChangeEventPayload value)  $default,){
final _that = this;
switch (_that) {
case _PremadeGoalChangeEventPayload():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeGoalChangeEventPayload value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeGoalChangeEventPayload() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String goalId,  bool isAdded)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeGoalChangeEventPayload() when $default != null:
return $default(_that.goalId,_that.isAdded);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String goalId,  bool isAdded)  $default,) {final _that = this;
switch (_that) {
case _PremadeGoalChangeEventPayload():
return $default(_that.goalId,_that.isAdded);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String goalId,  bool isAdded)?  $default,) {final _that = this;
switch (_that) {
case _PremadeGoalChangeEventPayload() when $default != null:
return $default(_that.goalId,_that.isAdded);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PremadeGoalChangeEventPayload implements PremadeGoalChangeEventPayload {
   _PremadeGoalChangeEventPayload({required this.goalId, required this.isAdded});
  factory _PremadeGoalChangeEventPayload.fromJson(Map<String, dynamic> json) => _$PremadeGoalChangeEventPayloadFromJson(json);

@override final  String goalId;
@override final  bool isAdded;

/// Create a copy of PremadeGoalChangeEventPayload
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeGoalChangeEventPayloadCopyWith<_PremadeGoalChangeEventPayload> get copyWith => __$PremadeGoalChangeEventPayloadCopyWithImpl<_PremadeGoalChangeEventPayload>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PremadeGoalChangeEventPayloadToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeGoalChangeEventPayload&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.isAdded, isAdded) || other.isAdded == isAdded));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,goalId,isAdded);

@override
String toString() {
  return 'PremadeGoalChangeEventPayload(goalId: $goalId, isAdded: $isAdded)';
}


}

/// @nodoc
abstract mixin class _$PremadeGoalChangeEventPayloadCopyWith<$Res> implements $PremadeGoalChangeEventPayloadCopyWith<$Res> {
  factory _$PremadeGoalChangeEventPayloadCopyWith(_PremadeGoalChangeEventPayload value, $Res Function(_PremadeGoalChangeEventPayload) _then) = __$PremadeGoalChangeEventPayloadCopyWithImpl;
@override @useResult
$Res call({
 String goalId, bool isAdded
});




}
/// @nodoc
class __$PremadeGoalChangeEventPayloadCopyWithImpl<$Res>
    implements _$PremadeGoalChangeEventPayloadCopyWith<$Res> {
  __$PremadeGoalChangeEventPayloadCopyWithImpl(this._self, this._then);

  final _PremadeGoalChangeEventPayload _self;
  final $Res Function(_PremadeGoalChangeEventPayload) _then;

/// Create a copy of PremadeGoalChangeEventPayload
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? goalId = null,Object? isAdded = null,}) {
  return _then(_PremadeGoalChangeEventPayload(
goalId: null == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String,isAdded: null == isAdded ? _self.isAdded : isAdded // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
