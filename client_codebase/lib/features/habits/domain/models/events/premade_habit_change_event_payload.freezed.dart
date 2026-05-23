// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_habit_change_event_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PremadeHabitChangeEventPayload {

 String get habitId; bool get isAdded;
/// Create a copy of PremadeHabitChangeEventPayload
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeHabitChangeEventPayloadCopyWith<PremadeHabitChangeEventPayload> get copyWith => _$PremadeHabitChangeEventPayloadCopyWithImpl<PremadeHabitChangeEventPayload>(this as PremadeHabitChangeEventPayload, _$identity);

  /// Serializes this PremadeHabitChangeEventPayload to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeHabitChangeEventPayload&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.isAdded, isAdded) || other.isAdded == isAdded));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,habitId,isAdded);

@override
String toString() {
  return 'PremadeHabitChangeEventPayload(habitId: $habitId, isAdded: $isAdded)';
}


}

/// @nodoc
abstract mixin class $PremadeHabitChangeEventPayloadCopyWith<$Res>  {
  factory $PremadeHabitChangeEventPayloadCopyWith(PremadeHabitChangeEventPayload value, $Res Function(PremadeHabitChangeEventPayload) _then) = _$PremadeHabitChangeEventPayloadCopyWithImpl;
@useResult
$Res call({
 String habitId, bool isAdded
});




}
/// @nodoc
class _$PremadeHabitChangeEventPayloadCopyWithImpl<$Res>
    implements $PremadeHabitChangeEventPayloadCopyWith<$Res> {
  _$PremadeHabitChangeEventPayloadCopyWithImpl(this._self, this._then);

  final PremadeHabitChangeEventPayload _self;
  final $Res Function(PremadeHabitChangeEventPayload) _then;

/// Create a copy of PremadeHabitChangeEventPayload
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? habitId = null,Object? isAdded = null,}) {
  return _then(_self.copyWith(
habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,isAdded: null == isAdded ? _self.isAdded : isAdded // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PremadeHabitChangeEventPayload].
extension PremadeHabitChangeEventPayloadPatterns on PremadeHabitChangeEventPayload {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeHabitChangeEventPayload value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeHabitChangeEventPayload() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeHabitChangeEventPayload value)  $default,){
final _that = this;
switch (_that) {
case _PremadeHabitChangeEventPayload():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeHabitChangeEventPayload value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeHabitChangeEventPayload() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String habitId,  bool isAdded)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeHabitChangeEventPayload() when $default != null:
return $default(_that.habitId,_that.isAdded);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String habitId,  bool isAdded)  $default,) {final _that = this;
switch (_that) {
case _PremadeHabitChangeEventPayload():
return $default(_that.habitId,_that.isAdded);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String habitId,  bool isAdded)?  $default,) {final _that = this;
switch (_that) {
case _PremadeHabitChangeEventPayload() when $default != null:
return $default(_that.habitId,_that.isAdded);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PremadeHabitChangeEventPayload implements PremadeHabitChangeEventPayload {
   _PremadeHabitChangeEventPayload({required this.habitId, required this.isAdded});
  factory _PremadeHabitChangeEventPayload.fromJson(Map<String, dynamic> json) => _$PremadeHabitChangeEventPayloadFromJson(json);

@override final  String habitId;
@override final  bool isAdded;

/// Create a copy of PremadeHabitChangeEventPayload
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeHabitChangeEventPayloadCopyWith<_PremadeHabitChangeEventPayload> get copyWith => __$PremadeHabitChangeEventPayloadCopyWithImpl<_PremadeHabitChangeEventPayload>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PremadeHabitChangeEventPayloadToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeHabitChangeEventPayload&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.isAdded, isAdded) || other.isAdded == isAdded));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,habitId,isAdded);

@override
String toString() {
  return 'PremadeHabitChangeEventPayload(habitId: $habitId, isAdded: $isAdded)';
}


}

/// @nodoc
abstract mixin class _$PremadeHabitChangeEventPayloadCopyWith<$Res> implements $PremadeHabitChangeEventPayloadCopyWith<$Res> {
  factory _$PremadeHabitChangeEventPayloadCopyWith(_PremadeHabitChangeEventPayload value, $Res Function(_PremadeHabitChangeEventPayload) _then) = __$PremadeHabitChangeEventPayloadCopyWithImpl;
@override @useResult
$Res call({
 String habitId, bool isAdded
});




}
/// @nodoc
class __$PremadeHabitChangeEventPayloadCopyWithImpl<$Res>
    implements _$PremadeHabitChangeEventPayloadCopyWith<$Res> {
  __$PremadeHabitChangeEventPayloadCopyWithImpl(this._self, this._then);

  final _PremadeHabitChangeEventPayload _self;
  final $Res Function(_PremadeHabitChangeEventPayload) _then;

/// Create a copy of PremadeHabitChangeEventPayload
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? habitId = null,Object? isAdded = null,}) {
  return _then(_PremadeHabitChangeEventPayload(
habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,isAdded: null == isAdded ? _self.isAdded : isAdded // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
