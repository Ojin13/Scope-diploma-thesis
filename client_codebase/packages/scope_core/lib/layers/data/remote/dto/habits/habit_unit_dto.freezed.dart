// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_unit_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HabitUnitDto {

 String get id; String get name; UnitType get unitType; bool get isGlobal; bool get isArchived; bool get isTemplate; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; bool get isClonedFromPremade;
/// Create a copy of HabitUnitDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitUnitDtoCopyWith<HabitUnitDto> get copyWith => _$HabitUnitDtoCopyWithImpl<HabitUnitDto>(this as HabitUnitDto, _$identity);

  /// Serializes this HabitUnitDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitUnitDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.unitType, unitType) || other.unitType == unitType)&&(identical(other.isGlobal, isGlobal) || other.isGlobal == isGlobal)&&(identical(other.isArchived, isArchived) || other.isArchived == isArchived)&&(identical(other.isTemplate, isTemplate) || other.isTemplate == isTemplate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.isClonedFromPremade, isClonedFromPremade) || other.isClonedFromPremade == isClonedFromPremade));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,unitType,isGlobal,isArchived,isTemplate,createdAt,updatedAt,isDeleted,isClonedFromPremade);

@override
String toString() {
  return 'HabitUnitDto(id: $id, name: $name, unitType: $unitType, isGlobal: $isGlobal, isArchived: $isArchived, isTemplate: $isTemplate, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, isClonedFromPremade: $isClonedFromPremade)';
}


}

/// @nodoc
abstract mixin class $HabitUnitDtoCopyWith<$Res>  {
  factory $HabitUnitDtoCopyWith(HabitUnitDto value, $Res Function(HabitUnitDto) _then) = _$HabitUnitDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, UnitType unitType, bool isGlobal, bool isArchived, bool isTemplate, DateTime createdAt, DateTime updatedAt, bool isDeleted, bool isClonedFromPremade
});




}
/// @nodoc
class _$HabitUnitDtoCopyWithImpl<$Res>
    implements $HabitUnitDtoCopyWith<$Res> {
  _$HabitUnitDtoCopyWithImpl(this._self, this._then);

  final HabitUnitDto _self;
  final $Res Function(HabitUnitDto) _then;

/// Create a copy of HabitUnitDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? unitType = null,Object? isGlobal = null,Object? isArchived = null,Object? isTemplate = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? isClonedFromPremade = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unitType: null == unitType ? _self.unitType : unitType // ignore: cast_nullable_to_non_nullable
as UnitType,isGlobal: null == isGlobal ? _self.isGlobal : isGlobal // ignore: cast_nullable_to_non_nullable
as bool,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,isTemplate: null == isTemplate ? _self.isTemplate : isTemplate // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,isClonedFromPremade: null == isClonedFromPremade ? _self.isClonedFromPremade : isClonedFromPremade // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitUnitDto].
extension HabitUnitDtoPatterns on HabitUnitDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitUnitDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitUnitDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitUnitDto value)  $default,){
final _that = this;
switch (_that) {
case _HabitUnitDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitUnitDto value)?  $default,){
final _that = this;
switch (_that) {
case _HabitUnitDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  UnitType unitType,  bool isGlobal,  bool isArchived,  bool isTemplate,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  bool isClonedFromPremade)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitUnitDto() when $default != null:
return $default(_that.id,_that.name,_that.unitType,_that.isGlobal,_that.isArchived,_that.isTemplate,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.isClonedFromPremade);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  UnitType unitType,  bool isGlobal,  bool isArchived,  bool isTemplate,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  bool isClonedFromPremade)  $default,) {final _that = this;
switch (_that) {
case _HabitUnitDto():
return $default(_that.id,_that.name,_that.unitType,_that.isGlobal,_that.isArchived,_that.isTemplate,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.isClonedFromPremade);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  UnitType unitType,  bool isGlobal,  bool isArchived,  bool isTemplate,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  bool isClonedFromPremade)?  $default,) {final _that = this;
switch (_that) {
case _HabitUnitDto() when $default != null:
return $default(_that.id,_that.name,_that.unitType,_that.isGlobal,_that.isArchived,_that.isTemplate,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.isClonedFromPremade);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HabitUnitDto implements HabitUnitDto {
  const _HabitUnitDto({required this.id, required this.name, required this.unitType, required this.isGlobal, required this.isArchived, required this.isTemplate, required this.createdAt, required this.updatedAt, required this.isDeleted, this.isClonedFromPremade = false});
  factory _HabitUnitDto.fromJson(Map<String, dynamic> json) => _$HabitUnitDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  UnitType unitType;
@override final  bool isGlobal;
@override final  bool isArchived;
@override final  bool isTemplate;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override@JsonKey() final  bool isClonedFromPremade;

/// Create a copy of HabitUnitDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitUnitDtoCopyWith<_HabitUnitDto> get copyWith => __$HabitUnitDtoCopyWithImpl<_HabitUnitDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HabitUnitDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitUnitDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.unitType, unitType) || other.unitType == unitType)&&(identical(other.isGlobal, isGlobal) || other.isGlobal == isGlobal)&&(identical(other.isArchived, isArchived) || other.isArchived == isArchived)&&(identical(other.isTemplate, isTemplate) || other.isTemplate == isTemplate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.isClonedFromPremade, isClonedFromPremade) || other.isClonedFromPremade == isClonedFromPremade));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,unitType,isGlobal,isArchived,isTemplate,createdAt,updatedAt,isDeleted,isClonedFromPremade);

@override
String toString() {
  return 'HabitUnitDto(id: $id, name: $name, unitType: $unitType, isGlobal: $isGlobal, isArchived: $isArchived, isTemplate: $isTemplate, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, isClonedFromPremade: $isClonedFromPremade)';
}


}

/// @nodoc
abstract mixin class _$HabitUnitDtoCopyWith<$Res> implements $HabitUnitDtoCopyWith<$Res> {
  factory _$HabitUnitDtoCopyWith(_HabitUnitDto value, $Res Function(_HabitUnitDto) _then) = __$HabitUnitDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, UnitType unitType, bool isGlobal, bool isArchived, bool isTemplate, DateTime createdAt, DateTime updatedAt, bool isDeleted, bool isClonedFromPremade
});




}
/// @nodoc
class __$HabitUnitDtoCopyWithImpl<$Res>
    implements _$HabitUnitDtoCopyWith<$Res> {
  __$HabitUnitDtoCopyWithImpl(this._self, this._then);

  final _HabitUnitDto _self;
  final $Res Function(_HabitUnitDto) _then;

/// Create a copy of HabitUnitDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? unitType = null,Object? isGlobal = null,Object? isArchived = null,Object? isTemplate = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? isClonedFromPremade = null,}) {
  return _then(_HabitUnitDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unitType: null == unitType ? _self.unitType : unitType // ignore: cast_nullable_to_non_nullable
as UnitType,isGlobal: null == isGlobal ? _self.isGlobal : isGlobal // ignore: cast_nullable_to_non_nullable
as bool,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,isTemplate: null == isTemplate ? _self.isTemplate : isTemplate // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,isClonedFromPremade: null == isClonedFromPremade ? _self.isClonedFromPremade : isClonedFromPremade // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
