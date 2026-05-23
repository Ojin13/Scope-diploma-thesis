// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'milestone_slot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MilestoneSlot {

 String get defaultName; TimePeriodType get periodType; DateTime get periodStart;// null for weekly goals, no grouping needed
 String? get parentPeriodLabel;// empty means fall back to defaultName on submit
 String get customName; String get description; bool get isRemoved;
/// Create a copy of MilestoneSlot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MilestoneSlotCopyWith<MilestoneSlot> get copyWith => _$MilestoneSlotCopyWithImpl<MilestoneSlot>(this as MilestoneSlot, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MilestoneSlot&&(identical(other.defaultName, defaultName) || other.defaultName == defaultName)&&(identical(other.periodType, periodType) || other.periodType == periodType)&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.parentPeriodLabel, parentPeriodLabel) || other.parentPeriodLabel == parentPeriodLabel)&&(identical(other.customName, customName) || other.customName == customName)&&(identical(other.description, description) || other.description == description)&&(identical(other.isRemoved, isRemoved) || other.isRemoved == isRemoved));
}


@override
int get hashCode => Object.hash(runtimeType,defaultName,periodType,periodStart,parentPeriodLabel,customName,description,isRemoved);

@override
String toString() {
  return 'MilestoneSlot(defaultName: $defaultName, periodType: $periodType, periodStart: $periodStart, parentPeriodLabel: $parentPeriodLabel, customName: $customName, description: $description, isRemoved: $isRemoved)';
}


}

/// @nodoc
abstract mixin class $MilestoneSlotCopyWith<$Res>  {
  factory $MilestoneSlotCopyWith(MilestoneSlot value, $Res Function(MilestoneSlot) _then) = _$MilestoneSlotCopyWithImpl;
@useResult
$Res call({
 String defaultName, TimePeriodType periodType, DateTime periodStart, String? parentPeriodLabel, String customName, String description, bool isRemoved
});




}
/// @nodoc
class _$MilestoneSlotCopyWithImpl<$Res>
    implements $MilestoneSlotCopyWith<$Res> {
  _$MilestoneSlotCopyWithImpl(this._self, this._then);

  final MilestoneSlot _self;
  final $Res Function(MilestoneSlot) _then;

/// Create a copy of MilestoneSlot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? defaultName = null,Object? periodType = null,Object? periodStart = null,Object? parentPeriodLabel = freezed,Object? customName = null,Object? description = null,Object? isRemoved = null,}) {
  return _then(_self.copyWith(
defaultName: null == defaultName ? _self.defaultName : defaultName // ignore: cast_nullable_to_non_nullable
as String,periodType: null == periodType ? _self.periodType : periodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as DateTime,parentPeriodLabel: freezed == parentPeriodLabel ? _self.parentPeriodLabel : parentPeriodLabel // ignore: cast_nullable_to_non_nullable
as String?,customName: null == customName ? _self.customName : customName // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isRemoved: null == isRemoved ? _self.isRemoved : isRemoved // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MilestoneSlot].
extension MilestoneSlotPatterns on MilestoneSlot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MilestoneSlot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MilestoneSlot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MilestoneSlot value)  $default,){
final _that = this;
switch (_that) {
case _MilestoneSlot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MilestoneSlot value)?  $default,){
final _that = this;
switch (_that) {
case _MilestoneSlot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String defaultName,  TimePeriodType periodType,  DateTime periodStart,  String? parentPeriodLabel,  String customName,  String description,  bool isRemoved)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MilestoneSlot() when $default != null:
return $default(_that.defaultName,_that.periodType,_that.periodStart,_that.parentPeriodLabel,_that.customName,_that.description,_that.isRemoved);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String defaultName,  TimePeriodType periodType,  DateTime periodStart,  String? parentPeriodLabel,  String customName,  String description,  bool isRemoved)  $default,) {final _that = this;
switch (_that) {
case _MilestoneSlot():
return $default(_that.defaultName,_that.periodType,_that.periodStart,_that.parentPeriodLabel,_that.customName,_that.description,_that.isRemoved);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String defaultName,  TimePeriodType periodType,  DateTime periodStart,  String? parentPeriodLabel,  String customName,  String description,  bool isRemoved)?  $default,) {final _that = this;
switch (_that) {
case _MilestoneSlot() when $default != null:
return $default(_that.defaultName,_that.periodType,_that.periodStart,_that.parentPeriodLabel,_that.customName,_that.description,_that.isRemoved);case _:
  return null;

}
}

}

/// @nodoc


class _MilestoneSlot implements MilestoneSlot {
   _MilestoneSlot({required this.defaultName, required this.periodType, required this.periodStart, this.parentPeriodLabel, this.customName = '', this.description = '', this.isRemoved = false});
  

@override final  String defaultName;
@override final  TimePeriodType periodType;
@override final  DateTime periodStart;
// null for weekly goals, no grouping needed
@override final  String? parentPeriodLabel;
// empty means fall back to defaultName on submit
@override@JsonKey() final  String customName;
@override@JsonKey() final  String description;
@override@JsonKey() final  bool isRemoved;

/// Create a copy of MilestoneSlot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MilestoneSlotCopyWith<_MilestoneSlot> get copyWith => __$MilestoneSlotCopyWithImpl<_MilestoneSlot>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MilestoneSlot&&(identical(other.defaultName, defaultName) || other.defaultName == defaultName)&&(identical(other.periodType, periodType) || other.periodType == periodType)&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.parentPeriodLabel, parentPeriodLabel) || other.parentPeriodLabel == parentPeriodLabel)&&(identical(other.customName, customName) || other.customName == customName)&&(identical(other.description, description) || other.description == description)&&(identical(other.isRemoved, isRemoved) || other.isRemoved == isRemoved));
}


@override
int get hashCode => Object.hash(runtimeType,defaultName,periodType,periodStart,parentPeriodLabel,customName,description,isRemoved);

@override
String toString() {
  return 'MilestoneSlot(defaultName: $defaultName, periodType: $periodType, periodStart: $periodStart, parentPeriodLabel: $parentPeriodLabel, customName: $customName, description: $description, isRemoved: $isRemoved)';
}


}

/// @nodoc
abstract mixin class _$MilestoneSlotCopyWith<$Res> implements $MilestoneSlotCopyWith<$Res> {
  factory _$MilestoneSlotCopyWith(_MilestoneSlot value, $Res Function(_MilestoneSlot) _then) = __$MilestoneSlotCopyWithImpl;
@override @useResult
$Res call({
 String defaultName, TimePeriodType periodType, DateTime periodStart, String? parentPeriodLabel, String customName, String description, bool isRemoved
});




}
/// @nodoc
class __$MilestoneSlotCopyWithImpl<$Res>
    implements _$MilestoneSlotCopyWith<$Res> {
  __$MilestoneSlotCopyWithImpl(this._self, this._then);

  final _MilestoneSlot _self;
  final $Res Function(_MilestoneSlot) _then;

/// Create a copy of MilestoneSlot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? defaultName = null,Object? periodType = null,Object? periodStart = null,Object? parentPeriodLabel = freezed,Object? customName = null,Object? description = null,Object? isRemoved = null,}) {
  return _then(_MilestoneSlot(
defaultName: null == defaultName ? _self.defaultName : defaultName // ignore: cast_nullable_to_non_nullable
as String,periodType: null == periodType ? _self.periodType : periodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as DateTime,parentPeriodLabel: freezed == parentPeriodLabel ? _self.parentPeriodLabel : parentPeriodLabel // ignore: cast_nullable_to_non_nullable
as String?,customName: null == customName ? _self.customName : customName // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isRemoved: null == isRemoved ? _self.isRemoved : isRemoved // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
