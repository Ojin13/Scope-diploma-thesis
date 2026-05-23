// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_shop_item_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DailyShopItemDto {

 String get id; String get name; String get description; String get imagePath; ItemType get itemType; String get baseStats; String get bonusStats; int get buyPrice; int get itemLevel; ItemRarity get rarity; String get templateId; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted;
/// Create a copy of DailyShopItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyShopItemDtoCopyWith<DailyShopItemDto> get copyWith => _$DailyShopItemDtoCopyWithImpl<DailyShopItemDto>(this as DailyShopItemDto, _$identity);

  /// Serializes this DailyShopItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyShopItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.baseStats, baseStats) || other.baseStats == baseStats)&&(identical(other.bonusStats, bonusStats) || other.bonusStats == bonusStats)&&(identical(other.buyPrice, buyPrice) || other.buyPrice == buyPrice)&&(identical(other.itemLevel, itemLevel) || other.itemLevel == itemLevel)&&(identical(other.rarity, rarity) || other.rarity == rarity)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,imagePath,itemType,baseStats,bonusStats,buyPrice,itemLevel,rarity,templateId,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'DailyShopItemDto(id: $id, name: $name, description: $description, imagePath: $imagePath, itemType: $itemType, baseStats: $baseStats, bonusStats: $bonusStats, buyPrice: $buyPrice, itemLevel: $itemLevel, rarity: $rarity, templateId: $templateId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $DailyShopItemDtoCopyWith<$Res>  {
  factory $DailyShopItemDtoCopyWith(DailyShopItemDto value, $Res Function(DailyShopItemDto) _then) = _$DailyShopItemDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String imagePath, ItemType itemType, String baseStats, String bonusStats, int buyPrice, int itemLevel, ItemRarity rarity, String templateId, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class _$DailyShopItemDtoCopyWithImpl<$Res>
    implements $DailyShopItemDtoCopyWith<$Res> {
  _$DailyShopItemDtoCopyWithImpl(this._self, this._then);

  final DailyShopItemDto _self;
  final $Res Function(DailyShopItemDto) _then;

/// Create a copy of DailyShopItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? imagePath = null,Object? itemType = null,Object? baseStats = null,Object? bonusStats = null,Object? buyPrice = null,Object? itemLevel = null,Object? rarity = null,Object? templateId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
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
as ItemRarity,templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DailyShopItemDto].
extension DailyShopItemDtoPatterns on DailyShopItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyShopItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyShopItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyShopItemDto value)  $default,){
final _that = this;
switch (_that) {
case _DailyShopItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyShopItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _DailyShopItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String imagePath,  ItemType itemType,  String baseStats,  String bonusStats,  int buyPrice,  int itemLevel,  ItemRarity rarity,  String templateId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyShopItemDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.imagePath,_that.itemType,_that.baseStats,_that.bonusStats,_that.buyPrice,_that.itemLevel,_that.rarity,_that.templateId,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String imagePath,  ItemType itemType,  String baseStats,  String bonusStats,  int buyPrice,  int itemLevel,  ItemRarity rarity,  String templateId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)  $default,) {final _that = this;
switch (_that) {
case _DailyShopItemDto():
return $default(_that.id,_that.name,_that.description,_that.imagePath,_that.itemType,_that.baseStats,_that.bonusStats,_that.buyPrice,_that.itemLevel,_that.rarity,_that.templateId,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  String imagePath,  ItemType itemType,  String baseStats,  String bonusStats,  int buyPrice,  int itemLevel,  ItemRarity rarity,  String templateId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,) {final _that = this;
switch (_that) {
case _DailyShopItemDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.imagePath,_that.itemType,_that.baseStats,_that.bonusStats,_that.buyPrice,_that.itemLevel,_that.rarity,_that.templateId,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DailyShopItemDto implements DailyShopItemDto {
  const _DailyShopItemDto({required this.id, required this.name, required this.description, required this.imagePath, required this.itemType, required this.baseStats, required this.bonusStats, required this.buyPrice, required this.itemLevel, required this.rarity, required this.templateId, required this.createdAt, required this.updatedAt, required this.isDeleted});
  factory _DailyShopItemDto.fromJson(Map<String, dynamic> json) => _$DailyShopItemDtoFromJson(json);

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
@override final  String templateId;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;

/// Create a copy of DailyShopItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyShopItemDtoCopyWith<_DailyShopItemDto> get copyWith => __$DailyShopItemDtoCopyWithImpl<_DailyShopItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DailyShopItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyShopItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.baseStats, baseStats) || other.baseStats == baseStats)&&(identical(other.bonusStats, bonusStats) || other.bonusStats == bonusStats)&&(identical(other.buyPrice, buyPrice) || other.buyPrice == buyPrice)&&(identical(other.itemLevel, itemLevel) || other.itemLevel == itemLevel)&&(identical(other.rarity, rarity) || other.rarity == rarity)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,imagePath,itemType,baseStats,bonusStats,buyPrice,itemLevel,rarity,templateId,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'DailyShopItemDto(id: $id, name: $name, description: $description, imagePath: $imagePath, itemType: $itemType, baseStats: $baseStats, bonusStats: $bonusStats, buyPrice: $buyPrice, itemLevel: $itemLevel, rarity: $rarity, templateId: $templateId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class _$DailyShopItemDtoCopyWith<$Res> implements $DailyShopItemDtoCopyWith<$Res> {
  factory _$DailyShopItemDtoCopyWith(_DailyShopItemDto value, $Res Function(_DailyShopItemDto) _then) = __$DailyShopItemDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String imagePath, ItemType itemType, String baseStats, String bonusStats, int buyPrice, int itemLevel, ItemRarity rarity, String templateId, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class __$DailyShopItemDtoCopyWithImpl<$Res>
    implements _$DailyShopItemDtoCopyWith<$Res> {
  __$DailyShopItemDtoCopyWithImpl(this._self, this._then);

  final _DailyShopItemDto _self;
  final $Res Function(_DailyShopItemDto) _then;

/// Create a copy of DailyShopItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? imagePath = null,Object? itemType = null,Object? baseStats = null,Object? bonusStats = null,Object? buyPrice = null,Object? itemLevel = null,Object? rarity = null,Object? templateId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_DailyShopItemDto(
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
as ItemRarity,templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
