// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_performance_chart_point.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitPerformanceChartPoint {

 int get index; double get value; String get label; String? get tooltipLabel;
/// Create a copy of HabitPerformanceChartPoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitPerformanceChartPointCopyWith<HabitPerformanceChartPoint> get copyWith => _$HabitPerformanceChartPointCopyWithImpl<HabitPerformanceChartPoint>(this as HabitPerformanceChartPoint, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitPerformanceChartPoint&&(identical(other.index, index) || other.index == index)&&(identical(other.value, value) || other.value == value)&&(identical(other.label, label) || other.label == label)&&(identical(other.tooltipLabel, tooltipLabel) || other.tooltipLabel == tooltipLabel));
}


@override
int get hashCode => Object.hash(runtimeType,index,value,label,tooltipLabel);

@override
String toString() {
  return 'HabitPerformanceChartPoint(index: $index, value: $value, label: $label, tooltipLabel: $tooltipLabel)';
}


}

/// @nodoc
abstract mixin class $HabitPerformanceChartPointCopyWith<$Res>  {
  factory $HabitPerformanceChartPointCopyWith(HabitPerformanceChartPoint value, $Res Function(HabitPerformanceChartPoint) _then) = _$HabitPerformanceChartPointCopyWithImpl;
@useResult
$Res call({
 int index, double value, String label, String? tooltipLabel
});




}
/// @nodoc
class _$HabitPerformanceChartPointCopyWithImpl<$Res>
    implements $HabitPerformanceChartPointCopyWith<$Res> {
  _$HabitPerformanceChartPointCopyWithImpl(this._self, this._then);

  final HabitPerformanceChartPoint _self;
  final $Res Function(HabitPerformanceChartPoint) _then;

/// Create a copy of HabitPerformanceChartPoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = null,Object? value = null,Object? label = null,Object? tooltipLabel = freezed,}) {
  return _then(_self.copyWith(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,tooltipLabel: freezed == tooltipLabel ? _self.tooltipLabel : tooltipLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitPerformanceChartPoint].
extension HabitPerformanceChartPointPatterns on HabitPerformanceChartPoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitPerformanceChartPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitPerformanceChartPoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitPerformanceChartPoint value)  $default,){
final _that = this;
switch (_that) {
case _HabitPerformanceChartPoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitPerformanceChartPoint value)?  $default,){
final _that = this;
switch (_that) {
case _HabitPerformanceChartPoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int index,  double value,  String label,  String? tooltipLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitPerformanceChartPoint() when $default != null:
return $default(_that.index,_that.value,_that.label,_that.tooltipLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int index,  double value,  String label,  String? tooltipLabel)  $default,) {final _that = this;
switch (_that) {
case _HabitPerformanceChartPoint():
return $default(_that.index,_that.value,_that.label,_that.tooltipLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int index,  double value,  String label,  String? tooltipLabel)?  $default,) {final _that = this;
switch (_that) {
case _HabitPerformanceChartPoint() when $default != null:
return $default(_that.index,_that.value,_that.label,_that.tooltipLabel);case _:
  return null;

}
}

}

/// @nodoc


class _HabitPerformanceChartPoint implements HabitPerformanceChartPoint {
  const _HabitPerformanceChartPoint({required this.index, required this.value, required this.label, this.tooltipLabel});
  

@override final  int index;
@override final  double value;
@override final  String label;
@override final  String? tooltipLabel;

/// Create a copy of HabitPerformanceChartPoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitPerformanceChartPointCopyWith<_HabitPerformanceChartPoint> get copyWith => __$HabitPerformanceChartPointCopyWithImpl<_HabitPerformanceChartPoint>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitPerformanceChartPoint&&(identical(other.index, index) || other.index == index)&&(identical(other.value, value) || other.value == value)&&(identical(other.label, label) || other.label == label)&&(identical(other.tooltipLabel, tooltipLabel) || other.tooltipLabel == tooltipLabel));
}


@override
int get hashCode => Object.hash(runtimeType,index,value,label,tooltipLabel);

@override
String toString() {
  return 'HabitPerformanceChartPoint(index: $index, value: $value, label: $label, tooltipLabel: $tooltipLabel)';
}


}

/// @nodoc
abstract mixin class _$HabitPerformanceChartPointCopyWith<$Res> implements $HabitPerformanceChartPointCopyWith<$Res> {
  factory _$HabitPerformanceChartPointCopyWith(_HabitPerformanceChartPoint value, $Res Function(_HabitPerformanceChartPoint) _then) = __$HabitPerformanceChartPointCopyWithImpl;
@override @useResult
$Res call({
 int index, double value, String label, String? tooltipLabel
});




}
/// @nodoc
class __$HabitPerformanceChartPointCopyWithImpl<$Res>
    implements _$HabitPerformanceChartPointCopyWith<$Res> {
  __$HabitPerformanceChartPointCopyWithImpl(this._self, this._then);

  final _HabitPerformanceChartPoint _self;
  final $Res Function(_HabitPerformanceChartPoint) _then;

/// Create a copy of HabitPerformanceChartPoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = null,Object? value = null,Object? label = null,Object? tooltipLabel = freezed,}) {
  return _then(_HabitPerformanceChartPoint(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,tooltipLabel: freezed == tooltipLabel ? _self.tooltipLabel : tooltipLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
