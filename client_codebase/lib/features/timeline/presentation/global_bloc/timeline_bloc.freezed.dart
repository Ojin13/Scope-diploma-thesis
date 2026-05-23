// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timeline_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TimelineBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimelineBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TimelineBlocEvent()';
}


}

/// @nodoc
class $TimelineBlocEventCopyWith<$Res>  {
$TimelineBlocEventCopyWith(TimelineBlocEvent _, $Res Function(TimelineBlocEvent) __);
}


/// Adds pattern-matching-related methods to [TimelineBlocEvent].
extension TimelineBlocEventPatterns on TimelineBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _SetCurrentDateEvent value)?  setCurrentDate,TResult Function( _SetCurrentFocusDateEvent value)?  setCurrentFocusDate,TResult Function( _SetTimelineModeEvent value)?  setTimelineMode,TResult Function( _WatchTimelineDataEvent value)?  watchTimelineData,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SetCurrentDateEvent() when setCurrentDate != null:
return setCurrentDate(_that);case _SetCurrentFocusDateEvent() when setCurrentFocusDate != null:
return setCurrentFocusDate(_that);case _SetTimelineModeEvent() when setTimelineMode != null:
return setTimelineMode(_that);case _WatchTimelineDataEvent() when watchTimelineData != null:
return watchTimelineData(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _SetCurrentDateEvent value)  setCurrentDate,required TResult Function( _SetCurrentFocusDateEvent value)  setCurrentFocusDate,required TResult Function( _SetTimelineModeEvent value)  setTimelineMode,required TResult Function( _WatchTimelineDataEvent value)  watchTimelineData,}){
final _that = this;
switch (_that) {
case _SetCurrentDateEvent():
return setCurrentDate(_that);case _SetCurrentFocusDateEvent():
return setCurrentFocusDate(_that);case _SetTimelineModeEvent():
return setTimelineMode(_that);case _WatchTimelineDataEvent():
return watchTimelineData(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _SetCurrentDateEvent value)?  setCurrentDate,TResult? Function( _SetCurrentFocusDateEvent value)?  setCurrentFocusDate,TResult? Function( _SetTimelineModeEvent value)?  setTimelineMode,TResult? Function( _WatchTimelineDataEvent value)?  watchTimelineData,}){
final _that = this;
switch (_that) {
case _SetCurrentDateEvent() when setCurrentDate != null:
return setCurrentDate(_that);case _SetCurrentFocusDateEvent() when setCurrentFocusDate != null:
return setCurrentFocusDate(_that);case _SetTimelineModeEvent() when setTimelineMode != null:
return setTimelineMode(_that);case _WatchTimelineDataEvent() when watchTimelineData != null:
return watchTimelineData(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( DateTime date)?  setCurrentDate,TResult Function( DateTime date)?  setCurrentFocusDate,TResult Function( TimelineMode mode)?  setTimelineMode,TResult Function()?  watchTimelineData,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SetCurrentDateEvent() when setCurrentDate != null:
return setCurrentDate(_that.date);case _SetCurrentFocusDateEvent() when setCurrentFocusDate != null:
return setCurrentFocusDate(_that.date);case _SetTimelineModeEvent() when setTimelineMode != null:
return setTimelineMode(_that.mode);case _WatchTimelineDataEvent() when watchTimelineData != null:
return watchTimelineData();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( DateTime date)  setCurrentDate,required TResult Function( DateTime date)  setCurrentFocusDate,required TResult Function( TimelineMode mode)  setTimelineMode,required TResult Function()  watchTimelineData,}) {final _that = this;
switch (_that) {
case _SetCurrentDateEvent():
return setCurrentDate(_that.date);case _SetCurrentFocusDateEvent():
return setCurrentFocusDate(_that.date);case _SetTimelineModeEvent():
return setTimelineMode(_that.mode);case _WatchTimelineDataEvent():
return watchTimelineData();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( DateTime date)?  setCurrentDate,TResult? Function( DateTime date)?  setCurrentFocusDate,TResult? Function( TimelineMode mode)?  setTimelineMode,TResult? Function()?  watchTimelineData,}) {final _that = this;
switch (_that) {
case _SetCurrentDateEvent() when setCurrentDate != null:
return setCurrentDate(_that.date);case _SetCurrentFocusDateEvent() when setCurrentFocusDate != null:
return setCurrentFocusDate(_that.date);case _SetTimelineModeEvent() when setTimelineMode != null:
return setTimelineMode(_that.mode);case _WatchTimelineDataEvent() when watchTimelineData != null:
return watchTimelineData();case _:
  return null;

}
}

}

/// @nodoc


class _SetCurrentDateEvent implements TimelineBlocEvent {
  const _SetCurrentDateEvent(this.date);
  

 final  DateTime date;

/// Create a copy of TimelineBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetCurrentDateEventCopyWith<_SetCurrentDateEvent> get copyWith => __$SetCurrentDateEventCopyWithImpl<_SetCurrentDateEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetCurrentDateEvent&&(identical(other.date, date) || other.date == date));
}


@override
int get hashCode => Object.hash(runtimeType,date);

@override
String toString() {
  return 'TimelineBlocEvent.setCurrentDate(date: $date)';
}


}

/// @nodoc
abstract mixin class _$SetCurrentDateEventCopyWith<$Res> implements $TimelineBlocEventCopyWith<$Res> {
  factory _$SetCurrentDateEventCopyWith(_SetCurrentDateEvent value, $Res Function(_SetCurrentDateEvent) _then) = __$SetCurrentDateEventCopyWithImpl;
@useResult
$Res call({
 DateTime date
});




}
/// @nodoc
class __$SetCurrentDateEventCopyWithImpl<$Res>
    implements _$SetCurrentDateEventCopyWith<$Res> {
  __$SetCurrentDateEventCopyWithImpl(this._self, this._then);

  final _SetCurrentDateEvent _self;
  final $Res Function(_SetCurrentDateEvent) _then;

/// Create a copy of TimelineBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? date = null,}) {
  return _then(_SetCurrentDateEvent(
null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class _SetCurrentFocusDateEvent implements TimelineBlocEvent {
  const _SetCurrentFocusDateEvent(this.date);
  

 final  DateTime date;

/// Create a copy of TimelineBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetCurrentFocusDateEventCopyWith<_SetCurrentFocusDateEvent> get copyWith => __$SetCurrentFocusDateEventCopyWithImpl<_SetCurrentFocusDateEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetCurrentFocusDateEvent&&(identical(other.date, date) || other.date == date));
}


@override
int get hashCode => Object.hash(runtimeType,date);

@override
String toString() {
  return 'TimelineBlocEvent.setCurrentFocusDate(date: $date)';
}


}

/// @nodoc
abstract mixin class _$SetCurrentFocusDateEventCopyWith<$Res> implements $TimelineBlocEventCopyWith<$Res> {
  factory _$SetCurrentFocusDateEventCopyWith(_SetCurrentFocusDateEvent value, $Res Function(_SetCurrentFocusDateEvent) _then) = __$SetCurrentFocusDateEventCopyWithImpl;
@useResult
$Res call({
 DateTime date
});




}
/// @nodoc
class __$SetCurrentFocusDateEventCopyWithImpl<$Res>
    implements _$SetCurrentFocusDateEventCopyWith<$Res> {
  __$SetCurrentFocusDateEventCopyWithImpl(this._self, this._then);

  final _SetCurrentFocusDateEvent _self;
  final $Res Function(_SetCurrentFocusDateEvent) _then;

/// Create a copy of TimelineBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? date = null,}) {
  return _then(_SetCurrentFocusDateEvent(
null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class _SetTimelineModeEvent implements TimelineBlocEvent {
  const _SetTimelineModeEvent(this.mode);
  

 final  TimelineMode mode;

/// Create a copy of TimelineBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetTimelineModeEventCopyWith<_SetTimelineModeEvent> get copyWith => __$SetTimelineModeEventCopyWithImpl<_SetTimelineModeEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetTimelineModeEvent&&(identical(other.mode, mode) || other.mode == mode));
}


@override
int get hashCode => Object.hash(runtimeType,mode);

@override
String toString() {
  return 'TimelineBlocEvent.setTimelineMode(mode: $mode)';
}


}

/// @nodoc
abstract mixin class _$SetTimelineModeEventCopyWith<$Res> implements $TimelineBlocEventCopyWith<$Res> {
  factory _$SetTimelineModeEventCopyWith(_SetTimelineModeEvent value, $Res Function(_SetTimelineModeEvent) _then) = __$SetTimelineModeEventCopyWithImpl;
@useResult
$Res call({
 TimelineMode mode
});




}
/// @nodoc
class __$SetTimelineModeEventCopyWithImpl<$Res>
    implements _$SetTimelineModeEventCopyWith<$Res> {
  __$SetTimelineModeEventCopyWithImpl(this._self, this._then);

  final _SetTimelineModeEvent _self;
  final $Res Function(_SetTimelineModeEvent) _then;

/// Create a copy of TimelineBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? mode = null,}) {
  return _then(_SetTimelineModeEvent(
null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as TimelineMode,
  ));
}


}

/// @nodoc


class _WatchTimelineDataEvent implements TimelineBlocEvent {
  const _WatchTimelineDataEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchTimelineDataEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TimelineBlocEvent.watchTimelineData()';
}


}




/// @nodoc
mixin _$TimelineBlocState {

 TimelineData get timelineData;
/// Create a copy of TimelineBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimelineBlocStateCopyWith<TimelineBlocState> get copyWith => _$TimelineBlocStateCopyWithImpl<TimelineBlocState>(this as TimelineBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimelineBlocState&&(identical(other.timelineData, timelineData) || other.timelineData == timelineData));
}


@override
int get hashCode => Object.hash(runtimeType,timelineData);

@override
String toString() {
  return 'TimelineBlocState(timelineData: $timelineData)';
}


}

/// @nodoc
abstract mixin class $TimelineBlocStateCopyWith<$Res>  {
  factory $TimelineBlocStateCopyWith(TimelineBlocState value, $Res Function(TimelineBlocState) _then) = _$TimelineBlocStateCopyWithImpl;
@useResult
$Res call({
 TimelineData timelineData
});


$TimelineDataCopyWith<$Res> get timelineData;

}
/// @nodoc
class _$TimelineBlocStateCopyWithImpl<$Res>
    implements $TimelineBlocStateCopyWith<$Res> {
  _$TimelineBlocStateCopyWithImpl(this._self, this._then);

  final TimelineBlocState _self;
  final $Res Function(TimelineBlocState) _then;

/// Create a copy of TimelineBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? timelineData = null,}) {
  return _then(_self.copyWith(
timelineData: null == timelineData ? _self.timelineData : timelineData // ignore: cast_nullable_to_non_nullable
as TimelineData,
  ));
}
/// Create a copy of TimelineBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimelineDataCopyWith<$Res> get timelineData {
  
  return $TimelineDataCopyWith<$Res>(_self.timelineData, (value) {
    return _then(_self.copyWith(timelineData: value));
  });
}
}


/// Adds pattern-matching-related methods to [TimelineBlocState].
extension TimelineBlocStatePatterns on TimelineBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimelineBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimelineBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimelineBlocState value)  $default,){
final _that = this;
switch (_that) {
case _TimelineBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimelineBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _TimelineBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TimelineData timelineData)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimelineBlocState() when $default != null:
return $default(_that.timelineData);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TimelineData timelineData)  $default,) {final _that = this;
switch (_that) {
case _TimelineBlocState():
return $default(_that.timelineData);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TimelineData timelineData)?  $default,) {final _that = this;
switch (_that) {
case _TimelineBlocState() when $default != null:
return $default(_that.timelineData);case _:
  return null;

}
}

}

/// @nodoc


class _TimelineBlocState implements TimelineBlocState {
  const _TimelineBlocState({required this.timelineData});
  

@override final  TimelineData timelineData;

/// Create a copy of TimelineBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimelineBlocStateCopyWith<_TimelineBlocState> get copyWith => __$TimelineBlocStateCopyWithImpl<_TimelineBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimelineBlocState&&(identical(other.timelineData, timelineData) || other.timelineData == timelineData));
}


@override
int get hashCode => Object.hash(runtimeType,timelineData);

@override
String toString() {
  return 'TimelineBlocState(timelineData: $timelineData)';
}


}

/// @nodoc
abstract mixin class _$TimelineBlocStateCopyWith<$Res> implements $TimelineBlocStateCopyWith<$Res> {
  factory _$TimelineBlocStateCopyWith(_TimelineBlocState value, $Res Function(_TimelineBlocState) _then) = __$TimelineBlocStateCopyWithImpl;
@override @useResult
$Res call({
 TimelineData timelineData
});


@override $TimelineDataCopyWith<$Res> get timelineData;

}
/// @nodoc
class __$TimelineBlocStateCopyWithImpl<$Res>
    implements _$TimelineBlocStateCopyWith<$Res> {
  __$TimelineBlocStateCopyWithImpl(this._self, this._then);

  final _TimelineBlocState _self;
  final $Res Function(_TimelineBlocState) _then;

/// Create a copy of TimelineBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? timelineData = null,}) {
  return _then(_TimelineBlocState(
timelineData: null == timelineData ? _self.timelineData : timelineData // ignore: cast_nullable_to_non_nullable
as TimelineData,
  ));
}

/// Create a copy of TimelineBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimelineDataCopyWith<$Res> get timelineData {
  
  return $TimelineDataCopyWith<$Res>(_self.timelineData, (value) {
    return _then(_self.copyWith(timelineData: value));
  });
}
}

// dart format on
