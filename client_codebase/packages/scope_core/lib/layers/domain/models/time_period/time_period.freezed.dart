// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'time_period.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TimePeriod {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; TimePeriodType get timePeriodType; DateTime get timeValue; bool get isDeleted;
/// Create a copy of TimePeriod
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimePeriodCopyWith<TimePeriod> get copyWith => _$TimePeriodCopyWithImpl<TimePeriod>(this as TimePeriod, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimePeriod&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.timePeriodType, timePeriodType) || other.timePeriodType == timePeriodType)&&(identical(other.timeValue, timeValue) || other.timeValue == timeValue)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,timePeriodType,timeValue,isDeleted);

@override
String toString() {
  return 'TimePeriod(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, timePeriodType: $timePeriodType, timeValue: $timeValue, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $TimePeriodCopyWith<$Res>  {
  factory $TimePeriodCopyWith(TimePeriod value, $Res Function(TimePeriod) _then) = _$TimePeriodCopyWithImpl;
@useResult
$Res call({
 String id, TimePeriodType timePeriodType, DateTime timeValue, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class _$TimePeriodCopyWithImpl<$Res>
    implements $TimePeriodCopyWith<$Res> {
  _$TimePeriodCopyWithImpl(this._self, this._then);

  final TimePeriod _self;
  final $Res Function(TimePeriod) _then;

/// Create a copy of TimePeriod
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? timePeriodType = null,Object? timeValue = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,timePeriodType: null == timePeriodType ? _self.timePeriodType : timePeriodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,timeValue: null == timeValue ? _self.timeValue : timeValue // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TimePeriod].
extension TimePeriodPatterns on TimePeriod {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimePeriod value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimePeriod() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimePeriod value)  $default,){
final _that = this;
switch (_that) {
case _TimePeriod():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimePeriod value)?  $default,){
final _that = this;
switch (_that) {
case _TimePeriod() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  TimePeriodType timePeriodType,  DateTime timeValue,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimePeriod() when $default != null:
return $default(_that.id,_that.timePeriodType,_that.timeValue,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  TimePeriodType timePeriodType,  DateTime timeValue,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _TimePeriod():
return $default(_that.id,_that.timePeriodType,_that.timeValue,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  TimePeriodType timePeriodType,  DateTime timeValue,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _TimePeriod() when $default != null:
return $default(_that.id,_that.timePeriodType,_that.timeValue,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _TimePeriod extends TimePeriod {
   _TimePeriod({required this.id, required this.timePeriodType, required this.timeValue, required this.isDeleted, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  TimePeriodType timePeriodType;
@override final  DateTime timeValue;
@override final  bool isDeleted;

/// Create a copy of TimePeriod
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimePeriodCopyWith<_TimePeriod> get copyWith => __$TimePeriodCopyWithImpl<_TimePeriod>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimePeriod&&(identical(other.id, id) || other.id == id)&&(identical(other.timePeriodType, timePeriodType) || other.timePeriodType == timePeriodType)&&(identical(other.timeValue, timeValue) || other.timeValue == timeValue)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,timePeriodType,timeValue,isDeleted,createdAt,updatedAtUtc);

@override
String toString() {
  return 'TimePeriod(id: $id, timePeriodType: $timePeriodType, timeValue: $timeValue, isDeleted: $isDeleted, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$TimePeriodCopyWith<$Res> implements $TimePeriodCopyWith<$Res> {
  factory _$TimePeriodCopyWith(_TimePeriod value, $Res Function(_TimePeriod) _then) = __$TimePeriodCopyWithImpl;
@override @useResult
$Res call({
 String id, TimePeriodType timePeriodType, DateTime timeValue, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class __$TimePeriodCopyWithImpl<$Res>
    implements _$TimePeriodCopyWith<$Res> {
  __$TimePeriodCopyWithImpl(this._self, this._then);

  final _TimePeriod _self;
  final $Res Function(_TimePeriod) _then;

/// Create a copy of TimePeriod
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? timePeriodType = null,Object? timeValue = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_TimePeriod(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,timePeriodType: null == timePeriodType ? _self.timePeriodType : timePeriodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,timeValue: null == timeValue ? _self.timeValue : timeValue // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
