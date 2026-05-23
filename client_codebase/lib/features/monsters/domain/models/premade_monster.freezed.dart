// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_monster.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PremadeMonster {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get name; String get description; MonsterClassType get monsterClass; int get armorWeight; int get strengthWeight; int get intelligenceWeight; int get speedWeight; int get luckWeight; int get vitalityWeight; String get imagePath; bool get isDeleted; String? get iconPath; String? get element;
/// Create a copy of PremadeMonster
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeMonsterCopyWith<PremadeMonster> get copyWith => _$PremadeMonsterCopyWithImpl<PremadeMonster>(this as PremadeMonster, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeMonster&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.monsterClass, monsterClass) || other.monsterClass == monsterClass)&&(identical(other.armorWeight, armorWeight) || other.armorWeight == armorWeight)&&(identical(other.strengthWeight, strengthWeight) || other.strengthWeight == strengthWeight)&&(identical(other.intelligenceWeight, intelligenceWeight) || other.intelligenceWeight == intelligenceWeight)&&(identical(other.speedWeight, speedWeight) || other.speedWeight == speedWeight)&&(identical(other.luckWeight, luckWeight) || other.luckWeight == luckWeight)&&(identical(other.vitalityWeight, vitalityWeight) || other.vitalityWeight == vitalityWeight)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.iconPath, iconPath) || other.iconPath == iconPath)&&(identical(other.element, element) || other.element == element));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,name,description,monsterClass,armorWeight,strengthWeight,intelligenceWeight,speedWeight,luckWeight,vitalityWeight,imagePath,isDeleted,iconPath,element);

@override
String toString() {
  return 'PremadeMonster(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, name: $name, description: $description, monsterClass: $monsterClass, armorWeight: $armorWeight, strengthWeight: $strengthWeight, intelligenceWeight: $intelligenceWeight, speedWeight: $speedWeight, luckWeight: $luckWeight, vitalityWeight: $vitalityWeight, imagePath: $imagePath, isDeleted: $isDeleted, iconPath: $iconPath, element: $element)';
}


}

/// @nodoc
abstract mixin class $PremadeMonsterCopyWith<$Res>  {
  factory $PremadeMonsterCopyWith(PremadeMonster value, $Res Function(PremadeMonster) _then) = _$PremadeMonsterCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, MonsterClassType monsterClass, int armorWeight, int strengthWeight, int intelligenceWeight, int speedWeight, int luckWeight, int vitalityWeight, String imagePath, bool isDeleted, String? iconPath, String? element, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class _$PremadeMonsterCopyWithImpl<$Res>
    implements $PremadeMonsterCopyWith<$Res> {
  _$PremadeMonsterCopyWithImpl(this._self, this._then);

  final PremadeMonster _self;
  final $Res Function(PremadeMonster) _then;

/// Create a copy of PremadeMonster
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? monsterClass = null,Object? armorWeight = null,Object? strengthWeight = null,Object? intelligenceWeight = null,Object? speedWeight = null,Object? luckWeight = null,Object? vitalityWeight = null,Object? imagePath = null,Object? isDeleted = null,Object? iconPath = freezed,Object? element = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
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
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,iconPath: freezed == iconPath ? _self.iconPath : iconPath // ignore: cast_nullable_to_non_nullable
as String?,element: freezed == element ? _self.element : element // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PremadeMonster].
extension PremadeMonsterPatterns on PremadeMonster {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeMonster value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeMonster() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeMonster value)  $default,){
final _that = this;
switch (_that) {
case _PremadeMonster():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeMonster value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeMonster() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  MonsterClassType monsterClass,  int armorWeight,  int strengthWeight,  int intelligenceWeight,  int speedWeight,  int luckWeight,  int vitalityWeight,  String imagePath,  bool isDeleted,  String? iconPath,  String? element,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeMonster() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.monsterClass,_that.armorWeight,_that.strengthWeight,_that.intelligenceWeight,_that.speedWeight,_that.luckWeight,_that.vitalityWeight,_that.imagePath,_that.isDeleted,_that.iconPath,_that.element,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  MonsterClassType monsterClass,  int armorWeight,  int strengthWeight,  int intelligenceWeight,  int speedWeight,  int luckWeight,  int vitalityWeight,  String imagePath,  bool isDeleted,  String? iconPath,  String? element,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _PremadeMonster():
return $default(_that.id,_that.name,_that.description,_that.monsterClass,_that.armorWeight,_that.strengthWeight,_that.intelligenceWeight,_that.speedWeight,_that.luckWeight,_that.vitalityWeight,_that.imagePath,_that.isDeleted,_that.iconPath,_that.element,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  MonsterClassType monsterClass,  int armorWeight,  int strengthWeight,  int intelligenceWeight,  int speedWeight,  int luckWeight,  int vitalityWeight,  String imagePath,  bool isDeleted,  String? iconPath,  String? element,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _PremadeMonster() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.monsterClass,_that.armorWeight,_that.strengthWeight,_that.intelligenceWeight,_that.speedWeight,_that.luckWeight,_that.vitalityWeight,_that.imagePath,_that.isDeleted,_that.iconPath,_that.element,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _PremadeMonster extends PremadeMonster {
   _PremadeMonster({required this.id, required this.name, required this.description, required this.monsterClass, required this.armorWeight, required this.strengthWeight, required this.intelligenceWeight, required this.speedWeight, required this.luckWeight, required this.vitalityWeight, required this.imagePath, required this.isDeleted, this.iconPath, this.element, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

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
@override final  bool isDeleted;
@override final  String? iconPath;
@override final  String? element;

/// Create a copy of PremadeMonster
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeMonsterCopyWith<_PremadeMonster> get copyWith => __$PremadeMonsterCopyWithImpl<_PremadeMonster>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeMonster&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.monsterClass, monsterClass) || other.monsterClass == monsterClass)&&(identical(other.armorWeight, armorWeight) || other.armorWeight == armorWeight)&&(identical(other.strengthWeight, strengthWeight) || other.strengthWeight == strengthWeight)&&(identical(other.intelligenceWeight, intelligenceWeight) || other.intelligenceWeight == intelligenceWeight)&&(identical(other.speedWeight, speedWeight) || other.speedWeight == speedWeight)&&(identical(other.luckWeight, luckWeight) || other.luckWeight == luckWeight)&&(identical(other.vitalityWeight, vitalityWeight) || other.vitalityWeight == vitalityWeight)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.iconPath, iconPath) || other.iconPath == iconPath)&&(identical(other.element, element) || other.element == element)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,description,monsterClass,armorWeight,strengthWeight,intelligenceWeight,speedWeight,luckWeight,vitalityWeight,imagePath,isDeleted,iconPath,element,createdAt,updatedAtUtc);

@override
String toString() {
  return 'PremadeMonster(id: $id, name: $name, description: $description, monsterClass: $monsterClass, armorWeight: $armorWeight, strengthWeight: $strengthWeight, intelligenceWeight: $intelligenceWeight, speedWeight: $speedWeight, luckWeight: $luckWeight, vitalityWeight: $vitalityWeight, imagePath: $imagePath, isDeleted: $isDeleted, iconPath: $iconPath, element: $element, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$PremadeMonsterCopyWith<$Res> implements $PremadeMonsterCopyWith<$Res> {
  factory _$PremadeMonsterCopyWith(_PremadeMonster value, $Res Function(_PremadeMonster) _then) = __$PremadeMonsterCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, MonsterClassType monsterClass, int armorWeight, int strengthWeight, int intelligenceWeight, int speedWeight, int luckWeight, int vitalityWeight, String imagePath, bool isDeleted, String? iconPath, String? element, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class __$PremadeMonsterCopyWithImpl<$Res>
    implements _$PremadeMonsterCopyWith<$Res> {
  __$PremadeMonsterCopyWithImpl(this._self, this._then);

  final _PremadeMonster _self;
  final $Res Function(_PremadeMonster) _then;

/// Create a copy of PremadeMonster
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? monsterClass = null,Object? armorWeight = null,Object? strengthWeight = null,Object? intelligenceWeight = null,Object? speedWeight = null,Object? luckWeight = null,Object? vitalityWeight = null,Object? imagePath = null,Object? isDeleted = null,Object? iconPath = freezed,Object? element = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_PremadeMonster(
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
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,iconPath: freezed == iconPath ? _self.iconPath : iconPath // ignore: cast_nullable_to_non_nullable
as String?,element: freezed == element ? _self.element : element // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
