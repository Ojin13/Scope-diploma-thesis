// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_completion_history_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitCompletionHistoryBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitCompletionHistoryBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HabitCompletionHistoryBlocEvent()';
}


}

/// @nodoc
class $HabitCompletionHistoryBlocEventCopyWith<$Res>  {
$HabitCompletionHistoryBlocEventCopyWith(HabitCompletionHistoryBlocEvent _, $Res Function(HabitCompletionHistoryBlocEvent) __);
}


/// Adds pattern-matching-related methods to [HabitCompletionHistoryBlocEvent].
extension HabitCompletionHistoryBlocEventPatterns on HabitCompletionHistoryBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _InitializeEvent value)?  initialize,TResult Function( _ChangePeriodTypeEvent value)?  changePeriodType,TResult Function( _NavigateToPreviousEvent value)?  navigateToPrevious,TResult Function( _NavigateToNextEvent value)?  navigateToNext,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InitializeEvent() when initialize != null:
return initialize(_that);case _ChangePeriodTypeEvent() when changePeriodType != null:
return changePeriodType(_that);case _NavigateToPreviousEvent() when navigateToPrevious != null:
return navigateToPrevious(_that);case _NavigateToNextEvent() when navigateToNext != null:
return navigateToNext(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _InitializeEvent value)  initialize,required TResult Function( _ChangePeriodTypeEvent value)  changePeriodType,required TResult Function( _NavigateToPreviousEvent value)  navigateToPrevious,required TResult Function( _NavigateToNextEvent value)  navigateToNext,}){
final _that = this;
switch (_that) {
case _InitializeEvent():
return initialize(_that);case _ChangePeriodTypeEvent():
return changePeriodType(_that);case _NavigateToPreviousEvent():
return navigateToPrevious(_that);case _NavigateToNextEvent():
return navigateToNext(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _InitializeEvent value)?  initialize,TResult? Function( _ChangePeriodTypeEvent value)?  changePeriodType,TResult? Function( _NavigateToPreviousEvent value)?  navigateToPrevious,TResult? Function( _NavigateToNextEvent value)?  navigateToNext,}){
final _that = this;
switch (_that) {
case _InitializeEvent() when initialize != null:
return initialize(_that);case _ChangePeriodTypeEvent() when changePeriodType != null:
return changePeriodType(_that);case _NavigateToPreviousEvent() when navigateToPrevious != null:
return navigateToPrevious(_that);case _NavigateToNextEvent() when navigateToNext != null:
return navigateToNext(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String habitId)?  initialize,TResult Function( TimePeriodType periodType)?  changePeriodType,TResult Function()?  navigateToPrevious,TResult Function()?  navigateToNext,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InitializeEvent() when initialize != null:
return initialize(_that.habitId);case _ChangePeriodTypeEvent() when changePeriodType != null:
return changePeriodType(_that.periodType);case _NavigateToPreviousEvent() when navigateToPrevious != null:
return navigateToPrevious();case _NavigateToNextEvent() when navigateToNext != null:
return navigateToNext();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String habitId)  initialize,required TResult Function( TimePeriodType periodType)  changePeriodType,required TResult Function()  navigateToPrevious,required TResult Function()  navigateToNext,}) {final _that = this;
switch (_that) {
case _InitializeEvent():
return initialize(_that.habitId);case _ChangePeriodTypeEvent():
return changePeriodType(_that.periodType);case _NavigateToPreviousEvent():
return navigateToPrevious();case _NavigateToNextEvent():
return navigateToNext();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String habitId)?  initialize,TResult? Function( TimePeriodType periodType)?  changePeriodType,TResult? Function()?  navigateToPrevious,TResult? Function()?  navigateToNext,}) {final _that = this;
switch (_that) {
case _InitializeEvent() when initialize != null:
return initialize(_that.habitId);case _ChangePeriodTypeEvent() when changePeriodType != null:
return changePeriodType(_that.periodType);case _NavigateToPreviousEvent() when navigateToPrevious != null:
return navigateToPrevious();case _NavigateToNextEvent() when navigateToNext != null:
return navigateToNext();case _:
  return null;

}
}

}

/// @nodoc


class _InitializeEvent implements HabitCompletionHistoryBlocEvent {
  const _InitializeEvent(this.habitId);
  

 final  String habitId;

/// Create a copy of HabitCompletionHistoryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitializeEventCopyWith<_InitializeEvent> get copyWith => __$InitializeEventCopyWithImpl<_InitializeEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InitializeEvent&&(identical(other.habitId, habitId) || other.habitId == habitId));
}


@override
int get hashCode => Object.hash(runtimeType,habitId);

@override
String toString() {
  return 'HabitCompletionHistoryBlocEvent.initialize(habitId: $habitId)';
}


}

/// @nodoc
abstract mixin class _$InitializeEventCopyWith<$Res> implements $HabitCompletionHistoryBlocEventCopyWith<$Res> {
  factory _$InitializeEventCopyWith(_InitializeEvent value, $Res Function(_InitializeEvent) _then) = __$InitializeEventCopyWithImpl;
@useResult
$Res call({
 String habitId
});




}
/// @nodoc
class __$InitializeEventCopyWithImpl<$Res>
    implements _$InitializeEventCopyWith<$Res> {
  __$InitializeEventCopyWithImpl(this._self, this._then);

  final _InitializeEvent _self;
  final $Res Function(_InitializeEvent) _then;

/// Create a copy of HabitCompletionHistoryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habitId = null,}) {
  return _then(_InitializeEvent(
null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ChangePeriodTypeEvent implements HabitCompletionHistoryBlocEvent {
  const _ChangePeriodTypeEvent(this.periodType);
  

 final  TimePeriodType periodType;

/// Create a copy of HabitCompletionHistoryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangePeriodTypeEventCopyWith<_ChangePeriodTypeEvent> get copyWith => __$ChangePeriodTypeEventCopyWithImpl<_ChangePeriodTypeEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangePeriodTypeEvent&&(identical(other.periodType, periodType) || other.periodType == periodType));
}


@override
int get hashCode => Object.hash(runtimeType,periodType);

@override
String toString() {
  return 'HabitCompletionHistoryBlocEvent.changePeriodType(periodType: $periodType)';
}


}

/// @nodoc
abstract mixin class _$ChangePeriodTypeEventCopyWith<$Res> implements $HabitCompletionHistoryBlocEventCopyWith<$Res> {
  factory _$ChangePeriodTypeEventCopyWith(_ChangePeriodTypeEvent value, $Res Function(_ChangePeriodTypeEvent) _then) = __$ChangePeriodTypeEventCopyWithImpl;
@useResult
$Res call({
 TimePeriodType periodType
});




}
/// @nodoc
class __$ChangePeriodTypeEventCopyWithImpl<$Res>
    implements _$ChangePeriodTypeEventCopyWith<$Res> {
  __$ChangePeriodTypeEventCopyWithImpl(this._self, this._then);

  final _ChangePeriodTypeEvent _self;
  final $Res Function(_ChangePeriodTypeEvent) _then;

/// Create a copy of HabitCompletionHistoryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? periodType = null,}) {
  return _then(_ChangePeriodTypeEvent(
null == periodType ? _self.periodType : periodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,
  ));
}


}

/// @nodoc


class _NavigateToPreviousEvent implements HabitCompletionHistoryBlocEvent {
  const _NavigateToPreviousEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NavigateToPreviousEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HabitCompletionHistoryBlocEvent.navigateToPrevious()';
}


}




/// @nodoc


class _NavigateToNextEvent implements HabitCompletionHistoryBlocEvent {
  const _NavigateToNextEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NavigateToNextEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HabitCompletionHistoryBlocEvent.navigateToNext()';
}


}




/// @nodoc
mixin _$HabitCompletionHistoryBlocState {

 DateTime get selectedDateForMonth; DateTime get selectedDateForYear; HabitCompletionHistoryBlocStatus get blocStatus; TimePeriodType get selectedPeriodType; String get periodLabel; bool get canNavigatePrev; bool get canNavigateNext; String? get habitId; Habit? get habit; Map<String, bool> get completionMap;
/// Create a copy of HabitCompletionHistoryBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitCompletionHistoryBlocStateCopyWith<HabitCompletionHistoryBlocState> get copyWith => _$HabitCompletionHistoryBlocStateCopyWithImpl<HabitCompletionHistoryBlocState>(this as HabitCompletionHistoryBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitCompletionHistoryBlocState&&(identical(other.selectedDateForMonth, selectedDateForMonth) || other.selectedDateForMonth == selectedDateForMonth)&&(identical(other.selectedDateForYear, selectedDateForYear) || other.selectedDateForYear == selectedDateForYear)&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.selectedPeriodType, selectedPeriodType) || other.selectedPeriodType == selectedPeriodType)&&(identical(other.periodLabel, periodLabel) || other.periodLabel == periodLabel)&&(identical(other.canNavigatePrev, canNavigatePrev) || other.canNavigatePrev == canNavigatePrev)&&(identical(other.canNavigateNext, canNavigateNext) || other.canNavigateNext == canNavigateNext)&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.habit, habit) || other.habit == habit)&&const DeepCollectionEquality().equals(other.completionMap, completionMap));
}


@override
int get hashCode => Object.hash(runtimeType,selectedDateForMonth,selectedDateForYear,blocStatus,selectedPeriodType,periodLabel,canNavigatePrev,canNavigateNext,habitId,habit,const DeepCollectionEquality().hash(completionMap));

@override
String toString() {
  return 'HabitCompletionHistoryBlocState(selectedDateForMonth: $selectedDateForMonth, selectedDateForYear: $selectedDateForYear, blocStatus: $blocStatus, selectedPeriodType: $selectedPeriodType, periodLabel: $periodLabel, canNavigatePrev: $canNavigatePrev, canNavigateNext: $canNavigateNext, habitId: $habitId, habit: $habit, completionMap: $completionMap)';
}


}

/// @nodoc
abstract mixin class $HabitCompletionHistoryBlocStateCopyWith<$Res>  {
  factory $HabitCompletionHistoryBlocStateCopyWith(HabitCompletionHistoryBlocState value, $Res Function(HabitCompletionHistoryBlocState) _then) = _$HabitCompletionHistoryBlocStateCopyWithImpl;
@useResult
$Res call({
 DateTime selectedDateForMonth, DateTime selectedDateForYear, HabitCompletionHistoryBlocStatus blocStatus, TimePeriodType selectedPeriodType, String periodLabel, bool canNavigatePrev, bool canNavigateNext, String? habitId, Habit? habit, Map<String, bool> completionMap
});


$HabitCopyWith<$Res>? get habit;

}
/// @nodoc
class _$HabitCompletionHistoryBlocStateCopyWithImpl<$Res>
    implements $HabitCompletionHistoryBlocStateCopyWith<$Res> {
  _$HabitCompletionHistoryBlocStateCopyWithImpl(this._self, this._then);

  final HabitCompletionHistoryBlocState _self;
  final $Res Function(HabitCompletionHistoryBlocState) _then;

/// Create a copy of HabitCompletionHistoryBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedDateForMonth = null,Object? selectedDateForYear = null,Object? blocStatus = null,Object? selectedPeriodType = null,Object? periodLabel = null,Object? canNavigatePrev = null,Object? canNavigateNext = null,Object? habitId = freezed,Object? habit = freezed,Object? completionMap = null,}) {
  return _then(_self.copyWith(
selectedDateForMonth: null == selectedDateForMonth ? _self.selectedDateForMonth : selectedDateForMonth // ignore: cast_nullable_to_non_nullable
as DateTime,selectedDateForYear: null == selectedDateForYear ? _self.selectedDateForYear : selectedDateForYear // ignore: cast_nullable_to_non_nullable
as DateTime,blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as HabitCompletionHistoryBlocStatus,selectedPeriodType: null == selectedPeriodType ? _self.selectedPeriodType : selectedPeriodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,periodLabel: null == periodLabel ? _self.periodLabel : periodLabel // ignore: cast_nullable_to_non_nullable
as String,canNavigatePrev: null == canNavigatePrev ? _self.canNavigatePrev : canNavigatePrev // ignore: cast_nullable_to_non_nullable
as bool,canNavigateNext: null == canNavigateNext ? _self.canNavigateNext : canNavigateNext // ignore: cast_nullable_to_non_nullable
as bool,habitId: freezed == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String?,habit: freezed == habit ? _self.habit : habit // ignore: cast_nullable_to_non_nullable
as Habit?,completionMap: null == completionMap ? _self.completionMap : completionMap // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,
  ));
}
/// Create a copy of HabitCompletionHistoryBlocState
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


/// Adds pattern-matching-related methods to [HabitCompletionHistoryBlocState].
extension HabitCompletionHistoryBlocStatePatterns on HabitCompletionHistoryBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitCompletionHistoryBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitCompletionHistoryBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitCompletionHistoryBlocState value)  $default,){
final _that = this;
switch (_that) {
case _HabitCompletionHistoryBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitCompletionHistoryBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _HabitCompletionHistoryBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime selectedDateForMonth,  DateTime selectedDateForYear,  HabitCompletionHistoryBlocStatus blocStatus,  TimePeriodType selectedPeriodType,  String periodLabel,  bool canNavigatePrev,  bool canNavigateNext,  String? habitId,  Habit? habit,  Map<String, bool> completionMap)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitCompletionHistoryBlocState() when $default != null:
return $default(_that.selectedDateForMonth,_that.selectedDateForYear,_that.blocStatus,_that.selectedPeriodType,_that.periodLabel,_that.canNavigatePrev,_that.canNavigateNext,_that.habitId,_that.habit,_that.completionMap);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime selectedDateForMonth,  DateTime selectedDateForYear,  HabitCompletionHistoryBlocStatus blocStatus,  TimePeriodType selectedPeriodType,  String periodLabel,  bool canNavigatePrev,  bool canNavigateNext,  String? habitId,  Habit? habit,  Map<String, bool> completionMap)  $default,) {final _that = this;
switch (_that) {
case _HabitCompletionHistoryBlocState():
return $default(_that.selectedDateForMonth,_that.selectedDateForYear,_that.blocStatus,_that.selectedPeriodType,_that.periodLabel,_that.canNavigatePrev,_that.canNavigateNext,_that.habitId,_that.habit,_that.completionMap);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime selectedDateForMonth,  DateTime selectedDateForYear,  HabitCompletionHistoryBlocStatus blocStatus,  TimePeriodType selectedPeriodType,  String periodLabel,  bool canNavigatePrev,  bool canNavigateNext,  String? habitId,  Habit? habit,  Map<String, bool> completionMap)?  $default,) {final _that = this;
switch (_that) {
case _HabitCompletionHistoryBlocState() when $default != null:
return $default(_that.selectedDateForMonth,_that.selectedDateForYear,_that.blocStatus,_that.selectedPeriodType,_that.periodLabel,_that.canNavigatePrev,_that.canNavigateNext,_that.habitId,_that.habit,_that.completionMap);case _:
  return null;

}
}

}

/// @nodoc


class _HabitCompletionHistoryBlocState implements HabitCompletionHistoryBlocState {
  const _HabitCompletionHistoryBlocState({required this.selectedDateForMonth, required this.selectedDateForYear, this.blocStatus = HabitCompletionHistoryBlocStatus.loading, this.selectedPeriodType = TimePeriodType.month, this.periodLabel = '', this.canNavigatePrev = true, this.canNavigateNext = true, this.habitId, this.habit, final  Map<String, bool> completionMap = const {}}): _completionMap = completionMap;
  

@override final  DateTime selectedDateForMonth;
@override final  DateTime selectedDateForYear;
@override@JsonKey() final  HabitCompletionHistoryBlocStatus blocStatus;
@override@JsonKey() final  TimePeriodType selectedPeriodType;
@override@JsonKey() final  String periodLabel;
@override@JsonKey() final  bool canNavigatePrev;
@override@JsonKey() final  bool canNavigateNext;
@override final  String? habitId;
@override final  Habit? habit;
 final  Map<String, bool> _completionMap;
@override@JsonKey() Map<String, bool> get completionMap {
  if (_completionMap is EqualUnmodifiableMapView) return _completionMap;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_completionMap);
}


/// Create a copy of HabitCompletionHistoryBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitCompletionHistoryBlocStateCopyWith<_HabitCompletionHistoryBlocState> get copyWith => __$HabitCompletionHistoryBlocStateCopyWithImpl<_HabitCompletionHistoryBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitCompletionHistoryBlocState&&(identical(other.selectedDateForMonth, selectedDateForMonth) || other.selectedDateForMonth == selectedDateForMonth)&&(identical(other.selectedDateForYear, selectedDateForYear) || other.selectedDateForYear == selectedDateForYear)&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.selectedPeriodType, selectedPeriodType) || other.selectedPeriodType == selectedPeriodType)&&(identical(other.periodLabel, periodLabel) || other.periodLabel == periodLabel)&&(identical(other.canNavigatePrev, canNavigatePrev) || other.canNavigatePrev == canNavigatePrev)&&(identical(other.canNavigateNext, canNavigateNext) || other.canNavigateNext == canNavigateNext)&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.habit, habit) || other.habit == habit)&&const DeepCollectionEquality().equals(other._completionMap, _completionMap));
}


@override
int get hashCode => Object.hash(runtimeType,selectedDateForMonth,selectedDateForYear,blocStatus,selectedPeriodType,periodLabel,canNavigatePrev,canNavigateNext,habitId,habit,const DeepCollectionEquality().hash(_completionMap));

@override
String toString() {
  return 'HabitCompletionHistoryBlocState(selectedDateForMonth: $selectedDateForMonth, selectedDateForYear: $selectedDateForYear, blocStatus: $blocStatus, selectedPeriodType: $selectedPeriodType, periodLabel: $periodLabel, canNavigatePrev: $canNavigatePrev, canNavigateNext: $canNavigateNext, habitId: $habitId, habit: $habit, completionMap: $completionMap)';
}


}

/// @nodoc
abstract mixin class _$HabitCompletionHistoryBlocStateCopyWith<$Res> implements $HabitCompletionHistoryBlocStateCopyWith<$Res> {
  factory _$HabitCompletionHistoryBlocStateCopyWith(_HabitCompletionHistoryBlocState value, $Res Function(_HabitCompletionHistoryBlocState) _then) = __$HabitCompletionHistoryBlocStateCopyWithImpl;
@override @useResult
$Res call({
 DateTime selectedDateForMonth, DateTime selectedDateForYear, HabitCompletionHistoryBlocStatus blocStatus, TimePeriodType selectedPeriodType, String periodLabel, bool canNavigatePrev, bool canNavigateNext, String? habitId, Habit? habit, Map<String, bool> completionMap
});


@override $HabitCopyWith<$Res>? get habit;

}
/// @nodoc
class __$HabitCompletionHistoryBlocStateCopyWithImpl<$Res>
    implements _$HabitCompletionHistoryBlocStateCopyWith<$Res> {
  __$HabitCompletionHistoryBlocStateCopyWithImpl(this._self, this._then);

  final _HabitCompletionHistoryBlocState _self;
  final $Res Function(_HabitCompletionHistoryBlocState) _then;

/// Create a copy of HabitCompletionHistoryBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedDateForMonth = null,Object? selectedDateForYear = null,Object? blocStatus = null,Object? selectedPeriodType = null,Object? periodLabel = null,Object? canNavigatePrev = null,Object? canNavigateNext = null,Object? habitId = freezed,Object? habit = freezed,Object? completionMap = null,}) {
  return _then(_HabitCompletionHistoryBlocState(
selectedDateForMonth: null == selectedDateForMonth ? _self.selectedDateForMonth : selectedDateForMonth // ignore: cast_nullable_to_non_nullable
as DateTime,selectedDateForYear: null == selectedDateForYear ? _self.selectedDateForYear : selectedDateForYear // ignore: cast_nullable_to_non_nullable
as DateTime,blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as HabitCompletionHistoryBlocStatus,selectedPeriodType: null == selectedPeriodType ? _self.selectedPeriodType : selectedPeriodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,periodLabel: null == periodLabel ? _self.periodLabel : periodLabel // ignore: cast_nullable_to_non_nullable
as String,canNavigatePrev: null == canNavigatePrev ? _self.canNavigatePrev : canNavigatePrev // ignore: cast_nullable_to_non_nullable
as bool,canNavigateNext: null == canNavigateNext ? _self.canNavigateNext : canNavigateNext // ignore: cast_nullable_to_non_nullable
as bool,habitId: freezed == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String?,habit: freezed == habit ? _self.habit : habit // ignore: cast_nullable_to_non_nullable
as Habit?,completionMap: null == completionMap ? _self._completionMap : completionMap // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,
  ));
}

/// Create a copy of HabitCompletionHistoryBlocState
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
