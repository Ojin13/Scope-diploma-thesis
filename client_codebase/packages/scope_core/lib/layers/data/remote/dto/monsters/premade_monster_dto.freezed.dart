// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_monster_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PremadeMonsterDto {

 String get id; String get name; String get description; MonsterClassType get monsterClass; int get armorWeight; int get strengthWeight; int get intelligenceWeight; int get speedWeight; int get luckWeight; int get vitalityWeight; String get imagePath; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; String? get iconPath; String? get element;
/// Create a copy of PremadeMonsterDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeMonsterDtoCopyWith<PremadeMonsterDto> get copyWith => _$PremadeMonsterDtoCopyWithImpl<PremadeMonsterDto>(this as PremadeMonsterDto, _$identity);

  /// Serializes this PremadeMonsterDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeMonsterDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.monsterClass, monsterClass) || other.monsterClass == monsterClass)&&(identical(other.armorWeight, armorWeight) || other.armorWeight == armorWeight)&&(identical(other.strengthWeight, strengthWeight) || other.strengthWeight == strengthWeight)&&(identical(other.intelligenceWeight, intelligenceWeight) || other.intelligenceWeight == intelligenceWeight)&&(identical(other.speedWeight, speedWeight) || other.speedWeight == speedWeight)&&(identical(other.luckWeight, luckWeight) || other.luckWeight == luckWeight)&&(identical(other.vitalityWeight, vitalityWeight) || other.vitalityWeight == vitalityWeight)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.iconPath, iconPath) || other.iconPath == iconPath)&&(identical(other.element, element) || other.element == element));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,monsterClass,armorWeight,strengthWeight,intelligenceWeight,speedWeight,luckWeight,vitalityWeight,imagePath,createdAt,updatedAt,isDeleted,iconPath,element);

@override
String toString() {
  return 'PremadeMonsterDto(id: $id, name: $name, description: $description, monsterClass: $monsterClass, armorWeight: $armorWeight, strengthWeight: $strengthWeight, intelligenceWeight: $intelligenceWeight, speedWeight: $speedWeight, luckWeight: $luckWeight, vitalityWeight: $vitalityWeight, imagePath: $imagePath, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, iconPath: $iconPath, element: $element)';
}


}

/// @nodoc
abstract mixin class $PremadeMonsterDtoCopyWith<$Res>  {
  factory $PremadeMonsterDtoCopyWith(PremadeMonsterDto value, $Res Function(PremadeMonsterDto) _then) = _$PremadeMonsterDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, MonsterClassType monsterClass, int armorWeight, int strengthWeight, int intelligenceWeight, int speedWeight, int luckWeight, int vitalityWeight, String imagePath, DateTime createdAt, DateTime updatedAt, bool isDeleted, String? iconPath, String? element
});




}
/// @nodoc
class _$PremadeMonsterDtoCopyWithImpl<$Res>
    implements $PremadeMonsterDtoCopyWith<$Res> {
  _$PremadeMonsterDtoCopyWithImpl(this._self, this._then);

  final PremadeMonsterDto _self;
  final $Res Function(PremadeMonsterDto) _then;

/// Create a copy of PremadeMonsterDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? monsterClass = null,Object? armorWeight = null,Object? strengthWeight = null,Object? intelligenceWeight = null,Object? speedWeight = null,Object? luckWeight = null,Object? vitalityWeight = null,Object? imagePath = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? iconPath = freezed,Object? element = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,monsterClass: null == monsterClass ? _self.monsterClass : monsterClass // ignore: cast_nullable_to_non_nullable
as MonsterClassType,armorWeight: null == armorWeight ? _self.armorWeight : armorWeight // ignore: cast_nullable_to_non_nullable
as int,strengthWeight: null == strengthWeight ? _self.strengthWeight : strengthWeight // ignore: cast_nullable_to_non_nullable
as int,intelligenceWeight: null == intelligenceWeight ? _self.intelligenceWeight : intelligenceWeight // ignore: cast_nullable_to_non_nullable
as int,speedWeight: null == speedWeight ? _self.speedWeight : speedWeight // ignore: cast_nullable_to_non_nullable
as int,luckWeight: null == luckWeight ? _self.luckWeight : luckWeight // ignore: cast_nullable_to_non_nullable
as int,vitalityWeight: null == vitalityWeight ? _self.vitalityWeight : vitalityWeight // ignore: cast_nullable_to_non_nullable
as int,imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,iconPath: freezed == iconPath ? _self.iconPath : iconPath // ignore: cast_nullable_to_non_nullable
as String?,element: freezed == element ? _self.element : element // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PremadeMonsterDto].
extension PremadeMonsterDtoPatterns on PremadeMonsterDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeMonsterDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeMonsterDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeMonsterDto value)  $default,){
final _that = this;
switch (_that) {
case _PremadeMonsterDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeMonsterDto value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeMonsterDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  MonsterClassType monsterClass,  int armorWeight,  int strengthWeight,  int intelligenceWeight,  int speedWeight,  int luckWeight,  int vitalityWeight,  String imagePath,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? iconPath,  String? element)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeMonsterDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.monsterClass,_that.armorWeight,_that.strengthWeight,_that.intelligenceWeight,_that.speedWeight,_that.luckWeight,_that.vitalityWeight,_that.imagePath,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.iconPath,_that.element);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  MonsterClassType monsterClass,  int armorWeight,  int strengthWeight,  int intelligenceWeight,  int speedWeight,  int luckWeight,  int vitalityWeight,  String imagePath,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? iconPath,  String? element)  $default,) {final _that = this;
switch (_that) {
case _PremadeMonsterDto():
return $default(_that.id,_that.name,_that.description,_that.monsterClass,_that.armorWeight,_that.strengthWeight,_that.intelligenceWeight,_that.speedWeight,_that.luckWeight,_that.vitalityWeight,_that.imagePath,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.iconPath,_that.element);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  MonsterClassType monsterClass,  int armorWeight,  int strengthWeight,  int intelligenceWeight,  int speedWeight,  int luckWeight,  int vitalityWeight,  String imagePath,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? iconPath,  String? element)?  $default,) {final _that = this;
switch (_that) {
case _PremadeMonsterDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.monsterClass,_that.armorWeight,_that.strengthWeight,_that.intelligenceWeight,_that.speedWeight,_that.luckWeight,_that.vitalityWeight,_that.imagePath,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.iconPath,_that.element);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PremadeMonsterDto implements PremadeMonsterDto {
  const _PremadeMonsterDto({required this.id, required this.name, required this.description, required this.monsterClass, required this.armorWeight, required this.strengthWeight, required this.intelligenceWeight, required this.speedWeight, required this.luckWeight, required this.vitalityWeight, required this.imagePath, required this.createdAt, required this.updatedAt, required this.isDeleted, this.iconPath, this.element});
  factory _PremadeMonsterDto.fromJson(Map<String, dynamic> json) => _$PremadeMonsterDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override final  MonsterClassType monsterClass;
@override final  int armorWeight;
@override final  int strengthWeight;
@override final  int intelligenceWeight;
@override final  int speedWeight;
@override final  int luckWeight;
@override final  int vitalityWeight;
@override final  String imagePath;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override final  String? iconPath;
@override final  String? element;

/// Create a copy of PremadeMonsterDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeMonsterDtoCopyWith<_PremadeMonsterDto> get copyWith => __$PremadeMonsterDtoCopyWithImpl<_PremadeMonsterDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PremadeMonsterDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeMonsterDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.monsterClass, monsterClass) || other.monsterClass == monsterClass)&&(identical(other.armorWeight, armorWeight) || other.armorWeight == armorWeight)&&(identical(other.strengthWeight, strengthWeight) || other.strengthWeight == strengthWeight)&&(identical(other.intelligenceWeight, intelligenceWeight) || other.intelligenceWeight == intelligenceWeight)&&(identical(other.speedWeight, speedWeight) || other.speedWeight == speedWeight)&&(identical(other.luckWeight, luckWeight) || other.luckWeight == luckWeight)&&(identical(other.vitalityWeight, vitalityWeight) || other.vitalityWeight == vitalityWeight)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.iconPath, iconPath) || other.iconPath == iconPath)&&(identical(other.element, element) || other.element == element));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,monsterClass,armorWeight,strengthWeight,intelligenceWeight,speedWeight,luckWeight,vitalityWeight,imagePath,createdAt,updatedAt,isDeleted,iconPath,element);

@override
String toString() {
  return 'PremadeMonsterDto(id: $id, name: $name, description: $description, monsterClass: $monsterClass, armorWeight: $armorWeight, strengthWeight: $strengthWeight, intelligenceWeight: $intelligenceWeight, speedWeight: $speedWeight, luckWeight: $luckWeight, vitalityWeight: $vitalityWeight, imagePath: $imagePath, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, iconPath: $iconPath, element: $element)';
}


}

/// @nodoc
abstract mixin class _$PremadeMonsterDtoCopyWith<$Res> implements $PremadeMonsterDtoCopyWith<$Res> {
  factory _$PremadeMonsterDtoCopyWith(_PremadeMonsterDto value, $Res Function(_PremadeMonsterDto) _then) = __$PremadeMonsterDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, MonsterClassType monsterClass, int armorWeight, int strengthWeight, int intelligenceWeight, int speedWeight, int luckWeight, int vitalityWeight, String imagePath, DateTime createdAt, DateTime updatedAt, bool isDeleted, String? iconPath, String? element
});




}
/// @nodoc
class __$PremadeMonsterDtoCopyWithImpl<$Res>
    implements _$PremadeMonsterDtoCopyWith<$Res> {
  __$PremadeMonsterDtoCopyWithImpl(this._self, this._then);

  final _PremadeMonsterDto _self;
  final $Res Function(_PremadeMonsterDto) _then;

/// Create a copy of PremadeMonsterDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? monsterClass = null,Object? armorWeight = null,Object? strengthWeight = null,Object? intelligenceWeight = null,Object? speedWeight = null,Object? luckWeight = null,Object? vitalityWeight = null,Object? imagePath = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? iconPath = freezed,Object? element = freezed,}) {
  return _then(_PremadeMonsterDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,monsterClass: null == monsterClass ? _self.monsterClass : monsterClass // ignore: cast_nullable_to_non_nullable
as MonsterClassType,armorWeight: null == armorWeight ? _self.armorWeight : armorWeight // ignore: cast_nullable_to_non_nullable
as int,strengthWeight: null == strengthWeight ? _self.strengthWeight : strengthWeight // ignore: cast_nullable_to_non_nullable
as int,intelligenceWeight: null == intelligenceWeight ? _self.intelligenceWeight : intelligenceWeight // ignore: cast_nullable_to_non_nullable
as int,speedWeight: null == speedWeight ? _self.speedWeight : speedWeight // ignore: cast_nullable_to_non_nullable
as int,luckWeight: null == luckWeight ? _self.luckWeight : luckWeight // ignore: cast_nullable_to_non_nullable
as int,vitalityWeight: null == vitalityWeight ? _self.vitalityWeight : vitalityWeight // ignore: cast_nullable_to_non_nullable
as int,imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,iconPath: freezed == iconPath ? _self.iconPath : iconPath // ignore: cast_nullable_to_non_nullable
as String?,element: freezed == element ? _self.element : element // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
