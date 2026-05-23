// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_interval_list_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitIntervalListBlocEvent {

 String get habitId;
/// Create a copy of HabitIntervalListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitIntervalListBlocEventCopyWith<HabitIntervalListBlocEvent> get copyWith => _$HabitIntervalListBlocEventCopyWithImpl<HabitIntervalListBlocEvent>(this as HabitIntervalListBlocEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitIntervalListBlocEvent&&(identical(other.habitId, habitId) || other.habitId == habitId));
}


@override
int get hashCode => Object.hash(runtimeType,habitId);

@override
String toString() {
  return 'HabitIntervalListBlocEvent(habitId: $habitId)';
}


}

/// @nodoc
abstract mixin class $HabitIntervalListBlocEventCopyWith<$Res>  {
  factory $HabitIntervalListBlocEventCopyWith(HabitIntervalListBlocEvent value, $Res Function(HabitIntervalListBlocEvent) _then) = _$HabitIntervalListBlocEventCopyWithImpl;
@useResult
$Res call({
 String habitId
});




}
/// @nodoc
class _$HabitIntervalListBlocEventCopyWithImpl<$Res>
    implements $HabitIntervalListBlocEventCopyWith<$Res> {
  _$HabitIntervalListBlocEventCopyWithImpl(this._self, this._then);

  final HabitIntervalListBlocEvent _self;
  final $Res Function(HabitIntervalListBlocEvent) _then;

/// Create a copy of HabitIntervalListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? habitId = null,}) {
  return _then(_self.copyWith(
habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitIntervalListBlocEvent].
extension HabitIntervalListBlocEventPatterns on HabitIntervalListBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchHabitEvent value)?  watchHabit,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchHabitEvent() when watchHabit != null:
return watchHabit(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchHabitEvent value)  watchHabit,}){
final _that = this;
switch (_that) {
case _WatchHabitEvent():
return watchHabit(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchHabitEvent value)?  watchHabit,}){
final _that = this;
switch (_that) {
case _WatchHabitEvent() when watchHabit != null:
return watchHabit(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String habitId)?  watchHabit,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchHabitEvent() when watchHabit != null:
return watchHabit(_that.habitId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String habitId)  watchHabit,}) {final _that = this;
switch (_that) {
case _WatchHabitEvent():
return watchHabit(_that.habitId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String habitId)?  watchHabit,}) {final _that = this;
switch (_that) {
case _WatchHabitEvent() when watchHabit != null:
return watchHabit(_that.habitId);case _:
  return null;

}
}

}

/// @nodoc


class _WatchHabitEvent implements HabitIntervalListBlocEvent {
  const _WatchHabitEvent(this.habitId);
  

@override final  String habitId;

/// Create a copy of HabitIntervalListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchHabitEventCopyWith<_WatchHabitEvent> get copyWith => __$WatchHabitEventCopyWithImpl<_WatchHabitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchHabitEvent&&(identical(other.habitId, habitId) || other.habitId == habitId));
}


@override
int get hashCode => Object.hash(runtimeType,habitId);

@override
String toString() {
  return 'HabitIntervalListBlocEvent.watchHabit(habitId: $habitId)';
}


}

/// @nodoc
abstract mixin class _$WatchHabitEventCopyWith<$Res> implements $HabitIntervalListBlocEventCopyWith<$Res> {
  factory _$WatchHabitEventCopyWith(_WatchHabitEvent value, $Res Function(_WatchHabitEvent) _then) = __$WatchHabitEventCopyWithImpl;
@override @useResult
$Res call({
 String habitId
});




}
/// @nodoc
class __$WatchHabitEventCopyWithImpl<$Res>
    implements _$WatchHabitEventCopyWith<$Res> {
  __$WatchHabitEventCopyWithImpl(this._self, this._then);

  final _WatchHabitEvent _self;
  final $Res Function(_WatchHabitEvent) _then;

/// Create a copy of HabitIntervalListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? habitId = null,}) {
  return _then(_WatchHabitEvent(
null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$HabitIntervalListBlocState {

 HabitIntervalListBlocStatus get blocStatus; Habit? get habit; List<HabitInterval> get intervals;
/// Create a copy of HabitIntervalListBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitIntervalListBlocStateCopyWith<HabitIntervalListBlocState> get copyWith => _$HabitIntervalListBlocStateCopyWithImpl<HabitIntervalListBlocState>(this as HabitIntervalListBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitIntervalListBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.habit, habit) || other.habit == habit)&&const DeepCollectionEquality().equals(other.intervals, intervals));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,habit,const DeepCollectionEquality().hash(intervals));

@override
String toString() {
  return 'HabitIntervalListBlocState(blocStatus: $blocStatus, habit: $habit, intervals: $intervals)';
}


}

/// @nodoc
abstract mixin class $HabitIntervalListBlocStateCopyWith<$Res>  {
  factory $HabitIntervalListBlocStateCopyWith(HabitIntervalListBlocState value, $Res Function(HabitIntervalListBlocState) _then) = _$HabitIntervalListBlocStateCopyWithImpl;
@useResult
$Res call({
 HabitIntervalListBlocStatus blocStatus, Habit? habit, List<HabitInterval> intervals
});


$HabitCopyWith<$Res>? get habit;

}
/// @nodoc
class _$HabitIntervalListBlocStateCopyWithImpl<$Res>
    implements $HabitIntervalListBlocStateCopyWith<$Res> {
  _$HabitIntervalListBlocStateCopyWithImpl(this._self, this._then);

  final HabitIntervalListBlocState _self;
  final $Res Function(HabitIntervalListBlocState) _then;

/// Create a copy of HabitIntervalListBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? habit = freezed,Object? intervals = null,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as HabitIntervalListBlocStatus,habit: freezed == habit ? _self.habit : habit // ignore: cast_nullable_to_non_nullable
as Habit?,intervals: null == intervals ? _self.intervals : intervals // ignore: cast_nullable_to_non_nullable
as List<HabitInterval>,
  ));
}
/// Create a copy of HabitIntervalListBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitCopyWith<$Res>? get habit {
    if (_self.habit == null) {
    return null;
  }

  return $HabitCopyWith<$Res>(_self.habit!, (value) {
    return _then(_self.copyWith(habit: value));
  });
}
}


/// Adds pattern-matching-related methods to [HabitIntervalListBlocState].
extension HabitIntervalListBlocStatePatterns on HabitIntervalListBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitIntervalListBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitIntervalListBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitIntervalListBlocState value)  $default,){
final _that = this;
switch (_that) {
case _HabitIntervalListBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitIntervalListBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _HabitIntervalListBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HabitIntervalListBlocStatus blocStatus,  Habit? habit,  List<HabitInterval> intervals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitIntervalListBlocState() when $default != null:
return $default(_that.blocStatus,_that.habit,_that.intervals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HabitIntervalListBlocStatus blocStatus,  Habit? habit,  List<HabitInterval> intervals)  $default,) {final _that = this;
switch (_that) {
case _HabitIntervalListBlocState():
return $default(_that.blocStatus,_that.habit,_that.intervals);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HabitIntervalListBlocStatus blocStatus,  Habit? habit,  List<HabitInterval> intervals)?  $default,) {final _that = this;
switch (_that) {
case _HabitIntervalListBlocState() when $default != null:
return $default(_that.blocStatus,_that.habit,_that.intervals);case _:
  return null;

}
}

}

/// @nodoc


class _HabitIntervalListBlocState implements HabitIntervalListBlocState {
  const _HabitIntervalListBlocState({this.blocStatus = HabitIntervalListBlocStatus.loading, this.habit, final  List<HabitInterval> intervals = const []}): _intervals = intervals;
  

@override@JsonKey() final  HabitIntervalListBlocStatus blocStatus;
@override final  Habit? habit;
 final  List<HabitInterval> _intervals;
@override@JsonKey() List<HabitInterval> get intervals {
  if (_intervals is EqualUnmodifiableListView) return _intervals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_intervals);
}


/// Create a copy of HabitIntervalListBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitIntervalListBlocStateCopyWith<_HabitIntervalListBlocState> get copyWith => __$HabitIntervalListBlocStateCopyWithImpl<_HabitIntervalListBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitIntervalListBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.habit, habit) || other.habit == habit)&&const DeepCollectionEquality().equals(other._intervals, _intervals));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,habit,const DeepCollectionEquality().hash(_intervals));

@override
String toString() {
  return 'HabitIntervalListBlocState(blocStatus: $blocStatus, habit: $habit, intervals: $intervals)';
}


}

/// @nodoc
abstract mixin class _$HabitIntervalListBlocStateCopyWith<$Res> implements $HabitIntervalListBlocStateCopyWith<$Res> {
  factory _$HabitIntervalListBlocStateCopyWith(_HabitIntervalListBlocState value, $Res Function(_HabitIntervalListBlocState) _then) = __$HabitIntervalListBlocStateCopyWithImpl;
@override @useResult
$Res call({
 HabitIntervalListBlocStatus blocStatus, Habit? habit, List<HabitInterval> intervals
});


@override $HabitCopyWith<$Res>? get habit;

}
/// @nodoc
class __$HabitIntervalListBlocStateCopyWithImpl<$Res>
    implements _$HabitIntervalListBlocStateCopyWith<$Res> {
  __$HabitIntervalListBlocStateCopyWithImpl(this._self, this._then);

  final _HabitIntervalListBlocState _self;
  final $Res Function(_HabitIntervalListBlocState) _then;

/// Create a copy of HabitIntervalListBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? habit = freezed,Object? intervals = null,}) {
  return _then(_HabitIntervalListBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as HabitIntervalListBlocStatus,habit: freezed == habit ? _self.habit : habit // ignore: cast_nullable_to_non_nullable
as Habit?,intervals: null == intervals ? _self._intervals : intervals // ignore: cast_nullable_to_non_nullable
as List<HabitInterval>,
  ));
}

/// Create a copy of HabitIntervalListBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitCopyWith<$Res>? get habit {
    if (_self.habit == null) {
    return null;
  }

  return $HabitCopyWith<$Res>(_self.habit!, (value) {
    return _then(_self.copyWith(habit: value));
  });
}
}

// dart format on
