// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timeline_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TimelineData {

 DateTime get selectedDate; DateTime get focusDate; TimelineMode get timelineMode;
/// Create a copy of TimelineData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimelineDataCopyWith<TimelineData> get copyWith => _$TimelineDataCopyWithImpl<TimelineData>(this as TimelineData, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimelineData&&(identical(other.selectedDate, selectedDate) || other.selectedDate == selectedDate)&&(identical(other.focusDate, focusDate) || other.focusDate == focusDate)&&(identical(other.timelineMode, timelineMode) || other.timelineMode == timelineMode));
}


@override
int get hashCode => Object.hash(runtimeType,selectedDate,focusDate,timelineMode);

@override
String toString() {
  return 'TimelineData(selectedDate: $selectedDate, focusDate: $focusDate, timelineMode: $timelineMode)';
}


}

/// @nodoc
abstract mixin class $TimelineDataCopyWith<$Res>  {
  factory $TimelineDataCopyWith(TimelineData value, $Res Function(TimelineData) _then) = _$TimelineDataCopyWithImpl;
@useResult
$Res call({
 DateTime selectedDate, DateTime focusDate, TimelineMode timelineMode
});




}
/// @nodoc
class _$TimelineDataCopyWithImpl<$Res>
    implements $TimelineDataCopyWith<$Res> {
  _$TimelineDataCopyWithImpl(this._self, this._then);

  final TimelineData _self;
  final $Res Function(TimelineData) _then;

/// Create a copy of TimelineData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedDate = null,Object? focusDate = null,Object? timelineMode = null,}) {
  return _then(_self.copyWith(
selectedDate: null == selectedDate ? _self.selectedDate : selectedDate // ignore: cast_nullable_to_non_nullable
as DateTime,focusDate: null == focusDate ? _self.focusDate : focusDate // ignore: cast_nullable_to_non_nullable
as DateTime,timelineMode: null == timelineMode ? _self.timelineMode : timelineMode // ignore: cast_nullable_to_non_nullable
as TimelineMode,
  ));
}

}


/// Adds pattern-matching-related methods to [TimelineData].
extension TimelineDataPatterns on TimelineData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimelineData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimelineData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimelineData value)  $default,){
final _that = this;
switch (_that) {
case _TimelineData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimelineData value)?  $default,){
final _that = this;
switch (_that) {
case _TimelineData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime selectedDate,  DateTime focusDate,  TimelineMode timelineMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimelineData() when $default != null:
return $default(_that.selectedDate,_that.focusDate,_that.timelineMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime selectedDate,  DateTime focusDate,  TimelineMode timelineMode)  $default,) {final _that = this;
switch (_that) {
case _TimelineData():
return $default(_that.selectedDate,_that.focusDate,_that.timelineMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime selectedDate,  DateTime focusDate,  TimelineMode timelineMode)?  $default,) {final _that = this;
switch (_that) {
case _TimelineData() when $default != null:
return $default(_that.selectedDate,_that.focusDate,_that.timelineMode);case _:
  return null;

}
}

}

/// @nodoc


class _TimelineData implements TimelineData {
  const _TimelineData({required this.selectedDate, required this.focusDate, required this.timelineMode});
  

@override final  DateTime selectedDate;
@override final  DateTime focusDate;
@override final  TimelineMode timelineMode;

/// Create a copy of TimelineData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimelineDataCopyWith<_TimelineData> get copyWith => __$TimelineDataCopyWithImpl<_TimelineData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimelineData&&(identical(other.selectedDate, selectedDate) || other.selectedDate == selectedDate)&&(identical(other.focusDate, focusDate) || other.focusDate == focusDate)&&(identical(other.timelineMode, timelineMode) || other.timelineMode == timelineMode));
}


@override
int get hashCode => Object.hash(runtimeType,selectedDate,focusDate,timelineMode);

@override
String toString() {
  return 'TimelineData(selectedDate: $selectedDate, focusDate: $focusDate, timelineMode: $timelineMode)';
}


}

/// @nodoc
abstract mixin class _$TimelineDataCopyWith<$Res> implements $TimelineDataCopyWith<$Res> {
  factory _$TimelineDataCopyWith(_TimelineData value, $Res Function(_TimelineData) _then) = __$TimelineDataCopyWithImpl;
@override @useResult
$Res call({
 DateTime selectedDate, DateTime focusDate, TimelineMode timelineMode
});




}
/// @nodoc
class __$TimelineDataCopyWithImpl<$Res>
    implements _$TimelineDataCopyWith<$Res> {
  __$TimelineDataCopyWithImpl(this._self, this._then);

  final _TimelineData _self;
  final $Res Function(_TimelineData) _then;

/// Create a copy of TimelineData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedDate = null,Object? focusDate = null,Object? timelineMode = null,}) {
  return _then(_TimelineData(
selectedDate: null == selectedDate ? _self.selectedDate : selectedDate // ignore: cast_nullable_to_non_nullable
as DateTime,focusDate: null == focusDate ? _self.focusDate : focusDate // ignore: cast_nullable_to_non_nullable
as DateTime,timelineMode: null == timelineMode ? _self.timelineMode : timelineMode // ignore: cast_nullable_to_non_nullable
as TimelineMode,
  ));
}


}

// dart format on
