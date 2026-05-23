// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_period_statistics_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitPeriodStatisticsDto {

 double get totalCompletions; double get averagePerDay; int get daysInPeriod; DateTime get startDate; DateTime get endDate;
/// Create a copy of HabitPeriodStatisticsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitPeriodStatisticsDtoCopyWith<HabitPeriodStatisticsDto> get copyWith => _$HabitPeriodStatisticsDtoCopyWithImpl<HabitPeriodStatisticsDto>(this as HabitPeriodStatisticsDto, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitPeriodStatisticsDto&&(identical(other.totalCompletions, totalCompletions) || other.totalCompletions == totalCompletions)&&(identical(other.averagePerDay, averagePerDay) || other.averagePerDay == averagePerDay)&&(identical(other.daysInPeriod, daysInPeriod) || other.daysInPeriod == daysInPeriod)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate));
}


@override
int get hashCode => Object.hash(runtimeType,totalCompletions,averagePerDay,daysInPeriod,startDate,endDate);

@override
String toString() {
  return 'HabitPeriodStatisticsDto(totalCompletions: $totalCompletions, averagePerDay: $averagePerDay, daysInPeriod: $daysInPeriod, startDate: $startDate, endDate: $endDate)';
}


}

/// @nodoc
abstract mixin class $HabitPeriodStatisticsDtoCopyWith<$Res>  {
  factory $HabitPeriodStatisticsDtoCopyWith(HabitPeriodStatisticsDto value, $Res Function(HabitPeriodStatisticsDto) _then) = _$HabitPeriodStatisticsDtoCopyWithImpl;
@useResult
$Res call({
 double totalCompletions, double averagePerDay, int daysInPeriod, DateTime startDate, DateTime endDate
});




}
/// @nodoc
class _$HabitPeriodStatisticsDtoCopyWithImpl<$Res>
    implements $HabitPeriodStatisticsDtoCopyWith<$Res> {
  _$HabitPeriodStatisticsDtoCopyWithImpl(this._self, this._then);

  final HabitPeriodStatisticsDto _self;
  final $Res Function(HabitPeriodStatisticsDto) _then;

/// Create a copy of HabitPeriodStatisticsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalCompletions = null,Object? averagePerDay = null,Object? daysInPeriod = null,Object? startDate = null,Object? endDate = null,}) {
  return _then(_self.copyWith(
totalCompletions: null == totalCompletions ? _self.totalCompletions : totalCompletions // ignore: cast_nullable_to_non_nullable
as double,averagePerDay: null == averagePerDay ? _self.averagePerDay : averagePerDay // ignore: cast_nullable_to_non_nullable
as double,daysInPeriod: null == daysInPeriod ? _self.daysInPeriod : daysInPeriod // ignore: cast_nullable_to_non_nullable
as int,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitPeriodStatisticsDto].
extension HabitPeriodStatisticsDtoPatterns on HabitPeriodStatisticsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitPeriodStatisticsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitPeriodStatisticsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitPeriodStatisticsDto value)  $default,){
final _that = this;
switch (_that) {
case _HabitPeriodStatisticsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitPeriodStatisticsDto value)?  $default,){
final _that = this;
switch (_that) {
case _HabitPeriodStatisticsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double totalCompletions,  double averagePerDay,  int daysInPeriod,  DateTime startDate,  DateTime endDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitPeriodStatisticsDto() when $default != null:
return $default(_that.totalCompletions,_that.averagePerDay,_that.daysInPeriod,_that.startDate,_that.endDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double totalCompletions,  double averagePerDay,  int daysInPeriod,  DateTime startDate,  DateTime endDate)  $default,) {final _that = this;
switch (_that) {
case _HabitPeriodStatisticsDto():
return $default(_that.totalCompletions,_that.averagePerDay,_that.daysInPeriod,_that.startDate,_that.endDate);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double totalCompletions,  double averagePerDay,  int daysInPeriod,  DateTime startDate,  DateTime endDate)?  $default,) {final _that = this;
switch (_that) {
case _HabitPeriodStatisticsDto() when $default != null:
return $default(_that.totalCompletions,_that.averagePerDay,_that.daysInPeriod,_that.startDate,_that.endDate);case _:
  return null;

}
}

}

/// @nodoc


class _HabitPeriodStatisticsDto implements HabitPeriodStatisticsDto {
  const _HabitPeriodStatisticsDto({required this.totalCompletions, required this.averagePerDay, required this.daysInPeriod, required this.startDate, required this.endDate});
  

@override final  double totalCompletions;
@override final  double averagePerDay;
@override final  int daysInPeriod;
@override final  DateTime startDate;
@override final  DateTime endDate;

/// Create a copy of HabitPeriodStatisticsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitPeriodStatisticsDtoCopyWith<_HabitPeriodStatisticsDto> get copyWith => __$HabitPeriodStatisticsDtoCopyWithImpl<_HabitPeriodStatisticsDto>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitPeriodStatisticsDto&&(identical(other.totalCompletions, totalCompletions) || other.totalCompletions == totalCompletions)&&(identical(other.averagePerDay, averagePerDay) || other.averagePerDay == averagePerDay)&&(identical(other.daysInPeriod, daysInPeriod) || other.daysInPeriod == daysInPeriod)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate));
}


@override
int get hashCode => Object.hash(runtimeType,totalCompletions,averagePerDay,daysInPeriod,startDate,endDate);

@override
String toString() {
  return 'HabitPeriodStatisticsDto(totalCompletions: $totalCompletions, averagePerDay: $averagePerDay, daysInPeriod: $daysInPeriod, startDate: $startDate, endDate: $endDate)';
}


}

/// @nodoc
abstract mixin class _$HabitPeriodStatisticsDtoCopyWith<$Res> implements $HabitPeriodStatisticsDtoCopyWith<$Res> {
  factory _$HabitPeriodStatisticsDtoCopyWith(_HabitPeriodStatisticsDto value, $Res Function(_HabitPeriodStatisticsDto) _then) = __$HabitPeriodStatisticsDtoCopyWithImpl;
@override @useResult
$Res call({
 double totalCompletions, double averagePerDay, int daysInPeriod, DateTime startDate, DateTime endDate
});




}
/// @nodoc
class __$HabitPeriodStatisticsDtoCopyWithImpl<$Res>
    implements _$HabitPeriodStatisticsDtoCopyWith<$Res> {
  __$HabitPeriodStatisticsDtoCopyWithImpl(this._self, this._then);

  final _HabitPeriodStatisticsDto _self;
  final $Res Function(_HabitPeriodStatisticsDto) _then;

/// Create a copy of HabitPeriodStatisticsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalCompletions = null,Object? averagePerDay = null,Object? daysInPeriod = null,Object? startDate = null,Object? endDate = null,}) {
  return _then(_HabitPeriodStatisticsDto(
totalCompletions: null == totalCompletions ? _self.totalCompletions : totalCompletions // ignore: cast_nullable_to_non_nullable
as double,averagePerDay: null == averagePerDay ? _self.averagePerDay : averagePerDay // ignore: cast_nullable_to_non_nullable
as double,daysInPeriod: null == daysInPeriod ? _self.daysInPeriod : daysInPeriod // ignore: cast_nullable_to_non_nullable
as int,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
