// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_unit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitUnit {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get name; UnitType get unitType; bool get isDeleted;// Reserved for default habit units common for all users (eg times, kg, minuts...)
// Global units have no userId and no encryption.
 bool get isGlobal;// Template units belong to custom premade habits (isGlobal=false, userId=null).
// Fetched on-demand via Step 4 sync, never via the regular sync query.
 bool get isTemplate;// Cloned units are user-owned copies of template units, created when a user adds a custom premade habit.
// They skip encryption, are filtered from the unit selector UI, and lock the unit in completion panels.
// Cleared on unlink (triggers encryption on next sync, makes unit selectable again).
 bool get isClonedFromPremade; bool get isArchived;
/// Create a copy of HabitUnit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitUnitCopyWith<HabitUnit> get copyWith => _$HabitUnitCopyWithImpl<HabitUnit>(this as HabitUnit, _$identity);





@override
String toString() {
  return 'HabitUnit(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, name: $name, unitType: $unitType, isDeleted: $isDeleted, isGlobal: $isGlobal, isTemplate: $isTemplate, isClonedFromPremade: $isClonedFromPremade, isArchived: $isArchived)';
}


}

/// @nodoc
abstract mixin class $HabitUnitCopyWith<$Res>  {
  factory $HabitUnitCopyWith(HabitUnit value, $Res Function(HabitUnit) _then) = _$HabitUnitCopyWithImpl;
@useResult
$Res call({
 String id, String name, UnitType unitType, bool isDeleted, bool isGlobal, bool isTemplate, bool isClonedFromPremade, bool isArchived, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class _$HabitUnitCopyWithImpl<$Res>
    implements $HabitUnitCopyWith<$Res> {
  _$HabitUnitCopyWithImpl(this._self, this._then);

  final HabitUnit _self;
  final $Res Function(HabitUnit) _then;

/// Create a copy of HabitUnit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? unitType = null,Object? isDeleted = null,Object? isGlobal = null,Object? isTemplate = null,Object? isClonedFromPremade = null,Object? isArchived = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unitType: null == unitType ? _self.unitType : unitType // ignore: cast_nullable_to_non_nullable
as UnitType,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,isGlobal: null == isGlobal ? _self.isGlobal : isGlobal // ignore: cast_nullable_to_non_nullable
as bool,isTemplate: null == isTemplate ? _self.isTemplate : isTemplate // ignore: cast_nullable_to_non_nullable
as bool,isClonedFromPremade: null == isClonedFromPremade ? _self.isClonedFromPremade : isClonedFromPremade // ignore: cast_nullable_to_non_nullable
as bool,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitUnit].
extension HabitUnitPatterns on HabitUnit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitUnit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitUnit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitUnit value)  $default,){
final _that = this;
switch (_that) {
case _HabitUnit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitUnit value)?  $default,){
final _that = this;
switch (_that) {
case _HabitUnit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  UnitType unitType,  bool isDeleted,  bool isGlobal,  bool isTemplate,  bool isClonedFromPremade,  bool isArchived,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitUnit() when $default != null:
return $default(_that.id,_that.name,_that.unitType,_that.isDeleted,_that.isGlobal,_that.isTemplate,_that.isClonedFromPremade,_that.isArchived,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  UnitType unitType,  bool isDeleted,  bool isGlobal,  bool isTemplate,  bool isClonedFromPremade,  bool isArchived,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _HabitUnit():
return $default(_that.id,_that.name,_that.unitType,_that.isDeleted,_that.isGlobal,_that.isTemplate,_that.isClonedFromPremade,_that.isArchived,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  UnitType unitType,  bool isDeleted,  bool isGlobal,  bool isTemplate,  bool isClonedFromPremade,  bool isArchived,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _HabitUnit() when $default != null:
return $default(_that.id,_that.name,_that.unitType,_that.isDeleted,_that.isGlobal,_that.isTemplate,_that.isClonedFromPremade,_that.isArchived,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _HabitUnit extends HabitUnit {
   _HabitUnit({required this.id, required this.name, required this.unitType, required this.isDeleted, this.isGlobal = false, this.isTemplate = false, this.isClonedFromPremade = false, this.isArchived = false, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String name;
@override final  UnitType unitType;
@override final  bool isDeleted;
// Reserved for default habit units common for all users (eg times, kg, minuts...)
// Global units have no userId and no encryption.
@override@JsonKey() final  bool isGlobal;
// Template units belong to custom premade habits (isGlobal=false, userId=null).
// Fetched on-demand via Step 4 sync, never via the regular sync query.
@override@JsonKey() final  bool isTemplate;
// Cloned units are user-owned copies of template units, created when a user adds a custom premade habit.
// They skip encryption, are filtered from the unit selector UI, and lock the unit in completion panels.
// Cleared on unlink (triggers encryption on next sync, makes unit selectable again).
@override@JsonKey() final  bool isClonedFromPremade;
@override@JsonKey() final  bool isArchived;

/// Create a copy of HabitUnit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitUnitCopyWith<_HabitUnit> get copyWith => __$HabitUnitCopyWithImpl<_HabitUnit>(this, _$identity);





@override
String toString() {
  return 'HabitUnit(id: $id, name: $name, unitType: $unitType, isDeleted: $isDeleted, isGlobal: $isGlobal, isTemplate: $isTemplate, isClonedFromPremade: $isClonedFromPremade, isArchived: $isArchived, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$HabitUnitCopyWith<$Res> implements $HabitUnitCopyWith<$Res> {
  factory _$HabitUnitCopyWith(_HabitUnit value, $Res Function(_HabitUnit) _then) = __$HabitUnitCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, UnitType unitType, bool isDeleted, bool isGlobal, bool isTemplate, bool isClonedFromPremade, bool isArchived, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class __$HabitUnitCopyWithImpl<$Res>
    implements _$HabitUnitCopyWith<$Res> {
  __$HabitUnitCopyWithImpl(this._self, this._then);

  final _HabitUnit _self;
  final $Res Function(_HabitUnit) _then;

/// Create a copy of HabitUnit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? unitType = null,Object? isDeleted = null,Object? isGlobal = null,Object? isTemplate = null,Object? isClonedFromPremade = null,Object? isArchived = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_HabitUnit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unitType: null == unitType ? _self.unitType : unitType // ignore: cast_nullable_to_non_nullable
as UnitType,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,isGlobal: null == isGlobal ? _self.isGlobal : isGlobal // ignore: cast_nullable_to_non_nullable
as bool,isTemplate: null == isTemplate ? _self.isTemplate : isTemplate // ignore: cast_nullable_to_non_nullable
as bool,isClonedFromPremade: null == isClonedFromPremade ? _self.isClonedFromPremade : isClonedFromPremade // ignore: cast_nullable_to_non_nullable
as bool,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
