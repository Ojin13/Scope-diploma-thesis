// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_performance_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitPerformanceBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitPerformanceBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HabitPerformanceBlocEvent()';
}


}

/// @nodoc
class $HabitPerformanceBlocEventCopyWith<$Res>  {
$HabitPerformanceBlocEventCopyWith(HabitPerformanceBlocEvent _, $Res Function(HabitPerformanceBlocEvent) __);
}


/// Adds pattern-matching-related methods to [HabitPerformanceBlocEvent].
extension HabitPerformanceBlocEventPatterns on HabitPerformanceBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _InitializeEvent value)?  initialize,TResult Function( _ChangePeriodTypeEvent value)?  changePeriodType,TResult Function( _ChangeChartTypeEvent value)?  changeChartType,TResult Function( _PageChangedEvent value)?  pageChanged,TResult Function( _EnsurePageLoadedEvent value)?  ensurePageLoaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InitializeEvent() when initialize != null:
return initialize(_that);case _ChangePeriodTypeEvent() when changePeriodType != null:
return changePeriodType(_that);case _ChangeChartTypeEvent() when changeChartType != null:
return changeChartType(_that);case _PageChangedEvent() when pageChanged != null:
return pageChanged(_that);case _EnsurePageLoadedEvent() when ensurePageLoaded != null:
return ensurePageLoaded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _InitializeEvent value)  initialize,required TResult Function( _ChangePeriodTypeEvent value)  changePeriodType,required TResult Function( _ChangeChartTypeEvent value)  changeChartType,required TResult Function( _PageChangedEvent value)  pageChanged,required TResult Function( _EnsurePageLoadedEvent value)  ensurePageLoaded,}){
final _that = this;
switch (_that) {
case _InitializeEvent():
return initialize(_that);case _ChangePeriodTypeEvent():
return changePeriodType(_that);case _ChangeChartTypeEvent():
return changeChartType(_that);case _PageChangedEvent():
return pageChanged(_that);case _EnsurePageLoadedEvent():
return ensurePageLoaded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _InitializeEvent value)?  initialize,TResult? Function( _ChangePeriodTypeEvent value)?  changePeriodType,TResult? Function( _ChangeChartTypeEvent value)?  changeChartType,TResult? Function( _PageChangedEvent value)?  pageChanged,TResult? Function( _EnsurePageLoadedEvent value)?  ensurePageLoaded,}){
final _that = this;
switch (_that) {
case _InitializeEvent() when initialize != null:
return initialize(_that);case _ChangePeriodTypeEvent() when changePeriodType != null:
return changePeriodType(_that);case _ChangeChartTypeEvent() when changeChartType != null:
return changeChartType(_that);case _PageChangedEvent() when pageChanged != null:
return pageChanged(_that);case _EnsurePageLoadedEvent() when ensurePageLoaded != null:
return ensurePageLoaded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String habitId)?  initialize,TResult Function( TimePeriodType periodType)?  changePeriodType,TResult Function( HabitPerformanceChartType chartType)?  changeChartType,TResult Function( TimePeriodType periodType,  int pageIndex)?  pageChanged,TResult Function( TimePeriodType periodType,  int pageIndex)?  ensurePageLoaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InitializeEvent() when initialize != null:
return initialize(_that.habitId);case _ChangePeriodTypeEvent() when changePeriodType != null:
return changePeriodType(_that.periodType);case _ChangeChartTypeEvent() when changeChartType != null:
return changeChartType(_that.chartType);case _PageChangedEvent() when pageChanged != null:
return pageChanged(_that.periodType,_that.pageIndex);case _EnsurePageLoadedEvent() when ensurePageLoaded != null:
return ensurePageLoaded(_that.periodType,_that.pageIndex);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String habitId)  initialize,required TResult Function( TimePeriodType periodType)  changePeriodType,required TResult Function( HabitPerformanceChartType chartType)  changeChartType,required TResult Function( TimePeriodType periodType,  int pageIndex)  pageChanged,required TResult Function( TimePeriodType periodType,  int pageIndex)  ensurePageLoaded,}) {final _that = this;
switch (_that) {
case _InitializeEvent():
return initialize(_that.habitId);case _ChangePeriodTypeEvent():
return changePeriodType(_that.periodType);case _ChangeChartTypeEvent():
return changeChartType(_that.chartType);case _PageChangedEvent():
return pageChanged(_that.periodType,_that.pageIndex);case _EnsurePageLoadedEvent():
return ensurePageLoaded(_that.periodType,_that.pageIndex);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String habitId)?  initialize,TResult? Function( TimePeriodType periodType)?  changePeriodType,TResult? Function( HabitPerformanceChartType chartType)?  changeChartType,TResult? Function( TimePeriodType periodType,  int pageIndex)?  pageChanged,TResult? Function( TimePeriodType periodType,  int pageIndex)?  ensurePageLoaded,}) {final _that = this;
switch (_that) {
case _InitializeEvent() when initialize != null:
return initialize(_that.habitId);case _ChangePeriodTypeEvent() when changePeriodType != null:
return changePeriodType(_that.periodType);case _ChangeChartTypeEvent() when changeChartType != null:
return changeChartType(_that.chartType);case _PageChangedEvent() when pageChanged != null:
return pageChanged(_that.periodType,_that.pageIndex);case _EnsurePageLoadedEvent() when ensurePageLoaded != null:
return ensurePageLoaded(_that.periodType,_that.pageIndex);case _:
  return null;

}
}

}

/// @nodoc


class _InitializeEvent implements HabitPerformanceBlocEvent {
  const _InitializeEvent(this.habitId);
  

 final  String habitId;

/// Create a copy of HabitPerformanceBlocEvent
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
  return 'HabitPerformanceBlocEvent.initialize(habitId: $habitId)';
}


}

/// @nodoc
abstract mixin class _$InitializeEventCopyWith<$Res> implements $HabitPerformanceBlocEventCopyWith<$Res> {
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

/// Create a copy of HabitPerformanceBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habitId = null,}) {
  return _then(_InitializeEvent(
null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ChangePeriodTypeEvent implements HabitPerformanceBlocEvent {
  const _ChangePeriodTypeEvent(this.periodType);
  

 final  TimePeriodType periodType;

/// Create a copy of HabitPerformanceBlocEvent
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
  return 'HabitPerformanceBlocEvent.changePeriodType(periodType: $periodType)';
}


}

/// @nodoc
abstract mixin class _$ChangePeriodTypeEventCopyWith<$Res> implements $HabitPerformanceBlocEventCopyWith<$Res> {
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

/// Create a copy of HabitPerformanceBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? periodType = null,}) {
  return _then(_ChangePeriodTypeEvent(
null == periodType ? _self.periodType : periodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,
  ));
}


}

/// @nodoc


class _ChangeChartTypeEvent implements HabitPerformanceBlocEvent {
  const _ChangeChartTypeEvent(this.chartType);
  

 final  HabitPerformanceChartType chartType;

/// Create a copy of HabitPerformanceBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeChartTypeEventCopyWith<_ChangeChartTypeEvent> get copyWith => __$ChangeChartTypeEventCopyWithImpl<_ChangeChartTypeEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeChartTypeEvent&&(identical(other.chartType, chartType) || other.chartType == chartType));
}


@override
int get hashCode => Object.hash(runtimeType,chartType);

@override
String toString() {
  return 'HabitPerformanceBlocEvent.changeChartType(chartType: $chartType)';
}


}

/// @nodoc
abstract mixin class _$ChangeChartTypeEventCopyWith<$Res> implements $HabitPerformanceBlocEventCopyWith<$Res> {
  factory _$ChangeChartTypeEventCopyWith(_ChangeChartTypeEvent value, $Res Function(_ChangeChartTypeEvent) _then) = __$ChangeChartTypeEventCopyWithImpl;
@useResult
$Res call({
 HabitPerformanceChartType chartType
});




}
/// @nodoc
class __$ChangeChartTypeEventCopyWithImpl<$Res>
    implements _$ChangeChartTypeEventCopyWith<$Res> {
  __$ChangeChartTypeEventCopyWithImpl(this._self, this._then);

  final _ChangeChartTypeEvent _self;
  final $Res Function(_ChangeChartTypeEvent) _then;

/// Create a copy of HabitPerformanceBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chartType = null,}) {
  return _then(_ChangeChartTypeEvent(
null == chartType ? _self.chartType : chartType // ignore: cast_nullable_to_non_nullable
as HabitPerformanceChartType,
  ));
}


}

/// @nodoc


class _PageChangedEvent implements HabitPerformanceBlocEvent {
  const _PageChangedEvent({required this.periodType, required this.pageIndex});
  

 final  TimePeriodType periodType;
 final  int pageIndex;

/// Create a copy of HabitPerformanceBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PageChangedEventCopyWith<_PageChangedEvent> get copyWith => __$PageChangedEventCopyWithImpl<_PageChangedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PageChangedEvent&&(identical(other.periodType, periodType) || other.periodType == periodType)&&(identical(other.pageIndex, pageIndex) || other.pageIndex == pageIndex));
}


@override
int get hashCode => Object.hash(runtimeType,periodType,pageIndex);

@override
String toString() {
  return 'HabitPerformanceBlocEvent.pageChanged(periodType: $periodType, pageIndex: $pageIndex)';
}


}

/// @nodoc
abstract mixin class _$PageChangedEventCopyWith<$Res> implements $HabitPerformanceBlocEventCopyWith<$Res> {
  factory _$PageChangedEventCopyWith(_PageChangedEvent value, $Res Function(_PageChangedEvent) _then) = __$PageChangedEventCopyWithImpl;
@useResult
$Res call({
 TimePeriodType periodType, int pageIndex
});




}
/// @nodoc
class __$PageChangedEventCopyWithImpl<$Res>
    implements _$PageChangedEventCopyWith<$Res> {
  __$PageChangedEventCopyWithImpl(this._self, this._then);

  final _PageChangedEvent _self;
  final $Res Function(_PageChangedEvent) _then;

/// Create a copy of HabitPerformanceBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? periodType = null,Object? pageIndex = null,}) {
  return _then(_PageChangedEvent(
periodType: null == periodType ? _self.periodType : periodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,pageIndex: null == pageIndex ? _self.pageIndex : pageIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _EnsurePageLoadedEvent implements HabitPerformanceBlocEvent {
  const _EnsurePageLoadedEvent({required this.periodType, required this.pageIndex});
  

 final  TimePeriodType periodType;
 final  int pageIndex;

/// Create a copy of HabitPerformanceBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnsurePageLoadedEventCopyWith<_EnsurePageLoadedEvent> get copyWith => __$EnsurePageLoadedEventCopyWithImpl<_EnsurePageLoadedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnsurePageLoadedEvent&&(identical(other.periodType, periodType) || other.periodType == periodType)&&(identical(other.pageIndex, pageIndex) || other.pageIndex == pageIndex));
}


@override
int get hashCode => Object.hash(runtimeType,periodType,pageIndex);

@override
String toString() {
  return 'HabitPerformanceBlocEvent.ensurePageLoaded(periodType: $periodType, pageIndex: $pageIndex)';
}


}

/// @nodoc
abstract mixin class _$EnsurePageLoadedEventCopyWith<$Res> implements $HabitPerformanceBlocEventCopyWith<$Res> {
  factory _$EnsurePageLoadedEventCopyWith(_EnsurePageLoadedEvent value, $Res Function(_EnsurePageLoadedEvent) _then) = __$EnsurePageLoadedEventCopyWithImpl;
@useResult
$Res call({
 TimePeriodType periodType, int pageIndex
});




}
/// @nodoc
class __$EnsurePageLoadedEventCopyWithImpl<$Res>
    implements _$EnsurePageLoadedEventCopyWith<$Res> {
  __$EnsurePageLoadedEventCopyWithImpl(this._self, this._then);

  final _EnsurePageLoadedEvent _self;
  final $Res Function(_EnsurePageLoadedEvent) _then;

/// Create a copy of HabitPerformanceBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? periodType = null,Object? pageIndex = null,}) {
  return _then(_EnsurePageLoadedEvent(
periodType: null == periodType ? _self.periodType : periodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,pageIndex: null == pageIndex ? _self.pageIndex : pageIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$HabitPerformanceBlocState {

 HabitPerformanceBlocStatus get blocStatus; TimePeriodType get selectedPeriodType; HabitPerformanceChartType get chartType; String? get habitId; String? get unitName; int get pageIndexForWeek; int get pageIndexForMonth; int get pageIndexForYear; double get sharedMaxYForWeek; double get sharedMaxYForMonth; double get sharedMaxYForYear; Map<TimePeriodType, Map<int, List<HabitPerformanceChartPoint>>> get pageDataCache; double get totalCompletions; double get averagePerDay; String get periodLabel;
/// Create a copy of HabitPerformanceBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitPerformanceBlocStateCopyWith<HabitPerformanceBlocState> get copyWith => _$HabitPerformanceBlocStateCopyWithImpl<HabitPerformanceBlocState>(this as HabitPerformanceBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitPerformanceBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.selectedPeriodType, selectedPeriodType) || other.selectedPeriodType == selectedPeriodType)&&(identical(other.chartType, chartType) || other.chartType == chartType)&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.unitName, unitName) || other.unitName == unitName)&&(identical(other.pageIndexForWeek, pageIndexForWeek) || other.pageIndexForWeek == pageIndexForWeek)&&(identical(other.pageIndexForMonth, pageIndexForMonth) || other.pageIndexForMonth == pageIndexForMonth)&&(identical(other.pageIndexForYear, pageIndexForYear) || other.pageIndexForYear == pageIndexForYear)&&(identical(other.sharedMaxYForWeek, sharedMaxYForWeek) || other.sharedMaxYForWeek == sharedMaxYForWeek)&&(identical(other.sharedMaxYForMonth, sharedMaxYForMonth) || other.sharedMaxYForMonth == sharedMaxYForMonth)&&(identical(other.sharedMaxYForYear, sharedMaxYForYear) || other.sharedMaxYForYear == sharedMaxYForYear)&&const DeepCollectionEquality().equals(other.pageDataCache, pageDataCache)&&(identical(other.totalCompletions, totalCompletions) || other.totalCompletions == totalCompletions)&&(identical(other.averagePerDay, averagePerDay) || other.averagePerDay == averagePerDay)&&(identical(other.periodLabel, periodLabel) || other.periodLabel == periodLabel));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,selectedPeriodType,chartType,habitId,unitName,pageIndexForWeek,pageIndexForMonth,pageIndexForYear,sharedMaxYForWeek,sharedMaxYForMonth,sharedMaxYForYear,const DeepCollectionEquality().hash(pageDataCache),totalCompletions,averagePerDay,periodLabel);

@override
String toString() {
  return 'HabitPerformanceBlocState(blocStatus: $blocStatus, selectedPeriodType: $selectedPeriodType, chartType: $chartType, habitId: $habitId, unitName: $unitName, pageIndexForWeek: $pageIndexForWeek, pageIndexForMonth: $pageIndexForMonth, pageIndexForYear: $pageIndexForYear, sharedMaxYForWeek: $sharedMaxYForWeek, sharedMaxYForMonth: $sharedMaxYForMonth, sharedMaxYForYear: $sharedMaxYForYear, pageDataCache: $pageDataCache, totalCompletions: $totalCompletions, averagePerDay: $averagePerDay, periodLabel: $periodLabel)';
}


}

/// @nodoc
abstract mixin class $HabitPerformanceBlocStateCopyWith<$Res>  {
  factory $HabitPerformanceBlocStateCopyWith(HabitPerformanceBlocState value, $Res Function(HabitPerformanceBlocState) _then) = _$HabitPerformanceBlocStateCopyWithImpl;
@useResult
$Res call({
 HabitPerformanceBlocStatus blocStatus, TimePeriodType selectedPeriodType, HabitPerformanceChartType chartType, String? habitId, String? unitName, int pageIndexForWeek, int pageIndexForMonth, int pageIndexForYear, double sharedMaxYForWeek, double sharedMaxYForMonth, double sharedMaxYForYear, Map<TimePeriodType, Map<int, List<HabitPerformanceChartPoint>>> pageDataCache, double totalCompletions, double averagePerDay, String periodLabel
});




}
/// @nodoc
class _$HabitPerformanceBlocStateCopyWithImpl<$Res>
    implements $HabitPerformanceBlocStateCopyWith<$Res> {
  _$HabitPerformanceBlocStateCopyWithImpl(this._self, this._then);

  final HabitPerformanceBlocState _self;
  final $Res Function(HabitPerformanceBlocState) _then;

/// Create a copy of HabitPerformanceBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? selectedPeriodType = null,Object? chartType = null,Object? habitId = freezed,Object? unitName = freezed,Object? pageIndexForWeek = null,Object? pageIndexForMonth = null,Object? pageIndexForYear = null,Object? sharedMaxYForWeek = null,Object? sharedMaxYForMonth = null,Object? sharedMaxYForYear = null,Object? pageDataCache = null,Object? totalCompletions = null,Object? averagePerDay = null,Object? periodLabel = null,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as HabitPerformanceBlocStatus,selectedPeriodType: null == selectedPeriodType ? _self.selectedPeriodType : selectedPeriodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,chartType: null == chartType ? _self.chartType : chartType // ignore: cast_nullable_to_non_nullable
as HabitPerformanceChartType,habitId: freezed == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String?,unitName: freezed == unitName ? _self.unitName : unitName // ignore: cast_nullable_to_non_nullable
as String?,pageIndexForWeek: null == pageIndexForWeek ? _self.pageIndexForWeek : pageIndexForWeek // ignore: cast_nullable_to_non_nullable
as int,pageIndexForMonth: null == pageIndexForMonth ? _self.pageIndexForMonth : pageIndexForMonth // ignore: cast_nullable_to_non_nullable
as int,pageIndexForYear: null == pageIndexForYear ? _self.pageIndexForYear : pageIndexForYear // ignore: cast_nullable_to_non_nullable
as int,sharedMaxYForWeek: null == sharedMaxYForWeek ? _self.sharedMaxYForWeek : sharedMaxYForWeek // ignore: cast_nullable_to_non_nullable
as double,sharedMaxYForMonth: null == sharedMaxYForMonth ? _self.sharedMaxYForMonth : sharedMaxYForMonth // ignore: cast_nullable_to_non_nullable
as double,sharedMaxYForYear: null == sharedMaxYForYear ? _self.sharedMaxYForYear : sharedMaxYForYear // ignore: cast_nullable_to_non_nullable
as double,pageDataCache: null == pageDataCache ? _self.pageDataCache : pageDataCache // ignore: cast_nullable_to_non_nullable
as Map<TimePeriodType, Map<int, List<HabitPerformanceChartPoint>>>,totalCompletions: null == totalCompletions ? _self.totalCompletions : totalCompletions // ignore: cast_nullable_to_non_nullable
as double,averagePerDay: null == averagePerDay ? _self.averagePerDay : averagePerDay // ignore: cast_nullable_to_non_nullable
as double,periodLabel: null == periodLabel ? _self.periodLabel : periodLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitPerformanceBlocState].
extension HabitPerformanceBlocStatePatterns on HabitPerformanceBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitPerformanceBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitPerformanceBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitPerformanceBlocState value)  $default,){
final _that = this;
switch (_that) {
case _HabitPerformanceBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitPerformanceBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _HabitPerformanceBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HabitPerformanceBlocStatus blocStatus,  TimePeriodType selectedPeriodType,  HabitPerformanceChartType chartType,  String? habitId,  String? unitName,  int pageIndexForWeek,  int pageIndexForMonth,  int pageIndexForYear,  double sharedMaxYForWeek,  double sharedMaxYForMonth,  double sharedMaxYForYear,  Map<TimePeriodType, Map<int, List<HabitPerformanceChartPoint>>> pageDataCache,  double totalCompletions,  double averagePerDay,  String periodLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitPerformanceBlocState() when $default != null:
return $default(_that.blocStatus,_that.selectedPeriodType,_that.chartType,_that.habitId,_that.unitName,_that.pageIndexForWeek,_that.pageIndexForMonth,_that.pageIndexForYear,_that.sharedMaxYForWeek,_that.sharedMaxYForMonth,_that.sharedMaxYForYear,_that.pageDataCache,_that.totalCompletions,_that.averagePerDay,_that.periodLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HabitPerformanceBlocStatus blocStatus,  TimePeriodType selectedPeriodType,  HabitPerformanceChartType chartType,  String? habitId,  String? unitName,  int pageIndexForWeek,  int pageIndexForMonth,  int pageIndexForYear,  double sharedMaxYForWeek,  double sharedMaxYForMonth,  double sharedMaxYForYear,  Map<TimePeriodType, Map<int, List<HabitPerformanceChartPoint>>> pageDataCache,  double totalCompletions,  double averagePerDay,  String periodLabel)  $default,) {final _that = this;
switch (_that) {
case _HabitPerformanceBlocState():
return $default(_that.blocStatus,_that.selectedPeriodType,_that.chartType,_that.habitId,_that.unitName,_that.pageIndexForWeek,_that.pageIndexForMonth,_that.pageIndexForYear,_that.sharedMaxYForWeek,_that.sharedMaxYForMonth,_that.sharedMaxYForYear,_that.pageDataCache,_that.totalCompletions,_that.averagePerDay,_that.periodLabel);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HabitPerformanceBlocStatus blocStatus,  TimePeriodType selectedPeriodType,  HabitPerformanceChartType chartType,  String? habitId,  String? unitName,  int pageIndexForWeek,  int pageIndexForMonth,  int pageIndexForYear,  double sharedMaxYForWeek,  double sharedMaxYForMonth,  double sharedMaxYForYear,  Map<TimePeriodType, Map<int, List<HabitPerformanceChartPoint>>> pageDataCache,  double totalCompletions,  double averagePerDay,  String periodLabel)?  $default,) {final _that = this;
switch (_that) {
case _HabitPerformanceBlocState() when $default != null:
return $default(_that.blocStatus,_that.selectedPeriodType,_that.chartType,_that.habitId,_that.unitName,_that.pageIndexForWeek,_that.pageIndexForMonth,_that.pageIndexForYear,_that.sharedMaxYForWeek,_that.sharedMaxYForMonth,_that.sharedMaxYForYear,_that.pageDataCache,_that.totalCompletions,_that.averagePerDay,_that.periodLabel);case _:
  return null;

}
}

}

/// @nodoc


class _HabitPerformanceBlocState extends HabitPerformanceBlocState {
  const _HabitPerformanceBlocState({this.blocStatus = HabitPerformanceBlocStatus.loading, this.selectedPeriodType = TimePeriodType.week, this.chartType = HabitPerformanceChartType.line, this.habitId, this.unitName, this.pageIndexForWeek = 0, this.pageIndexForMonth = 0, this.pageIndexForYear = 0, this.sharedMaxYForWeek = 1.0, this.sharedMaxYForMonth = 1.0, this.sharedMaxYForYear = 1.0, final  Map<TimePeriodType, Map<int, List<HabitPerformanceChartPoint>>> pageDataCache = const {}, this.totalCompletions = 0.0, this.averagePerDay = 0.0, this.periodLabel = ''}): _pageDataCache = pageDataCache,super._();
  

@override@JsonKey() final  HabitPerformanceBlocStatus blocStatus;
@override@JsonKey() final  TimePeriodType selectedPeriodType;
@override@JsonKey() final  HabitPerformanceChartType chartType;
@override final  String? habitId;
@override final  String? unitName;
@override@JsonKey() final  int pageIndexForWeek;
@override@JsonKey() final  int pageIndexForMonth;
@override@JsonKey() final  int pageIndexForYear;
@override@JsonKey() final  double sharedMaxYForWeek;
@override@JsonKey() final  double sharedMaxYForMonth;
@override@JsonKey() final  double sharedMaxYForYear;
 final  Map<TimePeriodType, Map<int, List<HabitPerformanceChartPoint>>> _pageDataCache;
@override@JsonKey() Map<TimePeriodType, Map<int, List<HabitPerformanceChartPoint>>> get pageDataCache {
  if (_pageDataCache is EqualUnmodifiableMapView) return _pageDataCache;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_pageDataCache);
}

@override@JsonKey() final  double totalCompletions;
@override@JsonKey() final  double averagePerDay;
@override@JsonKey() final  String periodLabel;

/// Create a copy of HabitPerformanceBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitPerformanceBlocStateCopyWith<_HabitPerformanceBlocState> get copyWith => __$HabitPerformanceBlocStateCopyWithImpl<_HabitPerformanceBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitPerformanceBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.selectedPeriodType, selectedPeriodType) || other.selectedPeriodType == selectedPeriodType)&&(identical(other.chartType, chartType) || other.chartType == chartType)&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.unitName, unitName) || other.unitName == unitName)&&(identical(other.pageIndexForWeek, pageIndexForWeek) || other.pageIndexForWeek == pageIndexForWeek)&&(identical(other.pageIndexForMonth, pageIndexForMonth) || other.pageIndexForMonth == pageIndexForMonth)&&(identical(other.pageIndexForYear, pageIndexForYear) || other.pageIndexForYear == pageIndexForYear)&&(identical(other.sharedMaxYForWeek, sharedMaxYForWeek) || other.sharedMaxYForWeek == sharedMaxYForWeek)&&(identical(other.sharedMaxYForMonth, sharedMaxYForMonth) || other.sharedMaxYForMonth == sharedMaxYForMonth)&&(identical(other.sharedMaxYForYear, sharedMaxYForYear) || other.sharedMaxYForYear == sharedMaxYForYear)&&const DeepCollectionEquality().equals(other._pageDataCache, _pageDataCache)&&(identical(other.totalCompletions, totalCompletions) || other.totalCompletions == totalCompletions)&&(identical(other.averagePerDay, averagePerDay) || other.averagePerDay == averagePerDay)&&(identical(other.periodLabel, periodLabel) || other.periodLabel == periodLabel));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,selectedPeriodType,chartType,habitId,unitName,pageIndexForWeek,pageIndexForMonth,pageIndexForYear,sharedMaxYForWeek,sharedMaxYForMonth,sharedMaxYForYear,const DeepCollectionEquality().hash(_pageDataCache),totalCompletions,averagePerDay,periodLabel);

@override
String toString() {
  return 'HabitPerformanceBlocState(blocStatus: $blocStatus, selectedPeriodType: $selectedPeriodType, chartType: $chartType, habitId: $habitId, unitName: $unitName, pageIndexForWeek: $pageIndexForWeek, pageIndexForMonth: $pageIndexForMonth, pageIndexForYear: $pageIndexForYear, sharedMaxYForWeek: $sharedMaxYForWeek, sharedMaxYForMonth: $sharedMaxYForMonth, sharedMaxYForYear: $sharedMaxYForYear, pageDataCache: $pageDataCache, totalCompletions: $totalCompletions, averagePerDay: $averagePerDay, periodLabel: $periodLabel)';
}


}

/// @nodoc
abstract mixin class _$HabitPerformanceBlocStateCopyWith<$Res> implements $HabitPerformanceBlocStateCopyWith<$Res> {
  factory _$HabitPerformanceBlocStateCopyWith(_HabitPerformanceBlocState value, $Res Function(_HabitPerformanceBlocState) _then) = __$HabitPerformanceBlocStateCopyWithImpl;
@override @useResult
$Res call({
 HabitPerformanceBlocStatus blocStatus, TimePeriodType selectedPeriodType, HabitPerformanceChartType chartType, String? habitId, String? unitName, int pageIndexForWeek, int pageIndexForMonth, int pageIndexForYear, double sharedMaxYForWeek, double sharedMaxYForMonth, double sharedMaxYForYear, Map<TimePeriodType, Map<int, List<HabitPerformanceChartPoint>>> pageDataCache, double totalCompletions, double averagePerDay, String periodLabel
});




}
/// @nodoc
class __$HabitPerformanceBlocStateCopyWithImpl<$Res>
    implements _$HabitPerformanceBlocStateCopyWith<$Res> {
  __$HabitPerformanceBlocStateCopyWithImpl(this._self, this._then);

  final _HabitPerformanceBlocState _self;
  final $Res Function(_HabitPerformanceBlocState) _then;

/// Create a copy of HabitPerformanceBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? selectedPeriodType = null,Object? chartType = null,Object? habitId = freezed,Object? unitName = freezed,Object? pageIndexForWeek = null,Object? pageIndexForMonth = null,Object? pageIndexForYear = null,Object? sharedMaxYForWeek = null,Object? sharedMaxYForMonth = null,Object? sharedMaxYForYear = null,Object? pageDataCache = null,Object? totalCompletions = null,Object? averagePerDay = null,Object? periodLabel = null,}) {
  return _then(_HabitPerformanceBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as HabitPerformanceBlocStatus,selectedPeriodType: null == selectedPeriodType ? _self.selectedPeriodType : selectedPeriodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,chartType: null == chartType ? _self.chartType : chartType // ignore: cast_nullable_to_non_nullable
as HabitPerformanceChartType,habitId: freezed == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String?,unitName: freezed == unitName ? _self.unitName : unitName // ignore: cast_nullable_to_non_nullable
as String?,pageIndexForWeek: null == pageIndexForWeek ? _self.pageIndexForWeek : pageIndexForWeek // ignore: cast_nullable_to_non_nullable
as int,pageIndexForMonth: null == pageIndexForMonth ? _self.pageIndexForMonth : pageIndexForMonth // ignore: cast_nullable_to_non_nullable
as int,pageIndexForYear: null == pageIndexForYear ? _self.pageIndexForYear : pageIndexForYear // ignore: cast_nullable_to_non_nullable
as int,sharedMaxYForWeek: null == sharedMaxYForWeek ? _self.sharedMaxYForWeek : sharedMaxYForWeek // ignore: cast_nullable_to_non_nullable
as double,sharedMaxYForMonth: null == sharedMaxYForMonth ? _self.sharedMaxYForMonth : sharedMaxYForMonth // ignore: cast_nullable_to_non_nullable
as double,sharedMaxYForYear: null == sharedMaxYForYear ? _self.sharedMaxYForYear : sharedMaxYForYear // ignore: cast_nullable_to_non_nullable
as double,pageDataCache: null == pageDataCache ? _self._pageDataCache : pageDataCache // ignore: cast_nullable_to_non_nullable
as Map<TimePeriodType, Map<int, List<HabitPerformanceChartPoint>>>,totalCompletions: null == totalCompletions ? _self.totalCompletions : totalCompletions // ignore: cast_nullable_to_non_nullable
as double,averagePerDay: null == averagePerDay ? _self.averagePerDay : averagePerDay // ignore: cast_nullable_to_non_nullable
as double,periodLabel: null == periodLabel ? _self.periodLabel : periodLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
