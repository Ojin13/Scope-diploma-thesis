// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_instance_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ItemInstanceDto {

 String get id; String get name; String get description; String get imagePath; ItemType get itemType; String get baseStats; String get bonusStats; int get buyPrice; int get itemLevel; ItemRarity get rarity; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; String? get imageUrl;
/// Create a copy of ItemInstanceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemInstanceDtoCopyWith<ItemInstanceDto> get copyWith => _$ItemInstanceDtoCopyWithImpl<ItemInstanceDto>(this as ItemInstanceDto, _$identity);

  /// Serializes this ItemInstanceDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemInstanceDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.baseStats, baseStats) || other.baseStats == baseStats)&&(identical(other.bonusStats, bonusStats) || other.bonusStats == bonusStats)&&(identical(other.buyPrice, buyPrice) || other.buyPrice == buyPrice)&&(identical(other.itemLevel, itemLevel) || other.itemLevel == itemLevel)&&(identical(other.rarity, rarity) || other.rarity == rarity)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,imagePath,itemType,baseStats,bonusStats,buyPrice,itemLevel,rarity,createdAt,updatedAt,isDeleted,imageUrl);

@override
String toString() {
  return 'ItemInstanceDto(id: $id, name: $name, description: $description, imagePath: $imagePath, itemType: $itemType, baseStats: $baseStats, bonusStats: $bonusStats, buyPrice: $buyPrice, itemLevel: $itemLevel, rarity: $rarity, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class $ItemInstanceDtoCopyWith<$Res>  {
  factory $ItemInstanceDtoCopyWith(ItemInstanceDto value, $Res Function(ItemInstanceDto) _then) = _$ItemInstanceDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String imagePath, ItemType itemType, String baseStats, String bonusStats, int buyPrice, int itemLevel, ItemRarity rarity, DateTime createdAt, DateTime updatedAt, bool isDeleted, String? imageUrl
});




}
/// @nodoc
class _$ItemInstanceDtoCopyWithImpl<$Res>
    implements $ItemInstanceDtoCopyWith<$Res> {
  _$ItemInstanceDtoCopyWithImpl(this._self, this._then);

  final ItemInstanceDto _self;
  final $Res Function(ItemInstanceDto) _then;

/// Create a copy of ItemInstanceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? imagePath = null,Object? itemType = null,Object? baseStats = null,Object? bonusStats = null,Object? buyPrice = null,Object? itemLevel = null,Object? rarity = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? imageUrl = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,itemType: null == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as ItemType,baseStats: null == baseStats ? _self.baseStats : baseStats // ignore: cast_nullable_to_non_nullable
as String,bonusStats: null == bonusStats ? _self.bonusStats : bonusStats // ignore: cast_nullable_to_non_nullable
as String,buyPrice: null == buyPrice ? _self.buyPrice : buyPrice // ignore: cast_nullable_to_non_nullable
as int,itemLevel: null == itemLevel ? _self.itemLevel : itemLevel // ignore: cast_nullable_to_non_nullable
as int,rarity: null == rarity ? _self.rarity : rarity // ignore: cast_nullable_to_non_nullable
as ItemRarity,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemInstanceDto].
extension ItemInstanceDtoPatterns on ItemInstanceDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemInstanceDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemInstanceDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemInstanceDto value)  $default,){
final _that = this;
switch (_that) {
case _ItemInstanceDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemInstanceDto value)?  $default,){
final _that = this;
switch (_that) {
case _ItemInstanceDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String imagePath,  ItemType itemType,  String baseStats,  String bonusStats,  int buyPrice,  int itemLevel,  ItemRarity rarity,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? imageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemInstanceDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.imagePath,_that.itemType,_that.baseStats,_that.bonusStats,_that.buyPrice,_that.itemLevel,_that.rarity,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.imageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String imagePath,  ItemType itemType,  String baseStats,  String bonusStats,  int buyPrice,  int itemLevel,  ItemRarity rarity,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? imageUrl)  $default,) {final _that = this;
switch (_that) {
case _ItemInstanceDto():
return $default(_that.id,_that.name,_that.description,_that.imagePath,_that.itemType,_that.baseStats,_that.bonusStats,_that.buyPrice,_that.itemLevel,_that.rarity,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.imageUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  String imagePath,  ItemType itemType,  String baseStats,  String bonusStats,  int buyPrice,  int itemLevel,  ItemRarity rarity,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? imageUrl)?  $default,) {final _that = this;
switch (_that) {
case _ItemInstanceDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.imagePath,_that.itemType,_that.baseStats,_that.bonusStats,_that.buyPrice,_that.itemLevel,_that.rarity,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.imageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemInstanceDto implements ItemInstanceDto {
  const _ItemInstanceDto({required this.id, required this.name, required this.description, required this.imagePath, required this.itemType, required this.baseStats, required this.bonusStats, required this.buyPrice, required this.itemLevel, required this.rarity, required this.createdAt, required this.updatedAt, required this.isDeleted, this.imageUrl});
  factory _ItemInstanceDto.fromJson(Map<String, dynamic> json) => _$ItemInstanceDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override final  String imagePath;
@override final  ItemType itemType;
@override final  String baseStats;
@override final  String bonusStats;
@override final  int buyPrice;
@override final  int itemLevel;
@override final  ItemRarity rarity;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override final  String? imageUrl;

/// Create a copy of ItemInstanceDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemInstanceDtoCopyWith<_ItemInstanceDto> get copyWith => __$ItemInstanceDtoCopyWithImpl<_ItemInstanceDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemInstanceDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemInstanceDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.baseStats, baseStats) || other.baseStats == baseStats)&&(identical(other.bonusStats, bonusStats) || other.bonusStats == bonusStats)&&(identical(other.buyPrice, buyPrice) || other.buyPrice == buyPrice)&&(identical(other.itemLevel, itemLevel) || other.itemLevel == itemLevel)&&(identical(other.rarity, rarity) || other.rarity == rarity)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,imagePath,itemType,baseStats,bonusStats,buyPrice,itemLevel,rarity,createdAt,updatedAt,isDeleted,imageUrl);

@override
String toString() {
  return 'ItemInstanceDto(id: $id, name: $name, description: $description, imagePath: $imagePath, itemType: $itemType, baseStats: $baseStats, bonusStats: $bonusStats, buyPrice: $buyPrice, itemLevel: $itemLevel, rarity: $rarity, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class _$ItemInstanceDtoCopyWith<$Res> implements $ItemInstanceDtoCopyWith<$Res> {
  factory _$ItemInstanceDtoCopyWith(_ItemInstanceDto value, $Res Function(_ItemInstanceDto) _then) = __$ItemInstanceDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String imagePath, ItemType itemType, String baseStats, String bonusStats, int buyPrice, int itemLevel, ItemRarity rarity, DateTime createdAt, DateTime updatedAt, bool isDeleted, String? imageUrl
});




}
/// @nodoc
class __$ItemInstanceDtoCopyWithImpl<$Res>
    implements _$ItemInstanceDtoCopyWith<$Res> {
  __$ItemInstanceDtoCopyWithImpl(this._self, this._then);

  final _ItemInstanceDto _self;
  final $Res Function(_ItemInstanceDto) _then;

/// Create a copy of ItemInstanceDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? imagePath = null,Object? itemType = null,Object? baseStats = null,Object? bonusStats = null,Object? buyPrice = null,Object? itemLevel = null,Object? rarity = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? imageUrl = freezed,}) {
  return _then(_ItemInstanceDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,itemType: null == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as ItemType,baseStats: null == baseStats ? _self.baseStats : baseStats // ignore: cast_nullable_to_non_nullable
as String,bonusStats: null == bonusStats ? _self.bonusStats : bonusStats // ignore: cast_nullable_to_non_nullable
as String,buyPrice: null == buyPrice ? _self.buyPrice : buyPrice // ignore: cast_nullable_to_non_nullable
as int,itemLevel: null == itemLevel ? _self.itemLevel : itemLevel // ignore: cast_nullable_to_non_nullable
as int,rarity: null == rarity ? _self.rarity : rarity // ignore: cast_nullable_to_non_nullable
as ItemRarity,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
