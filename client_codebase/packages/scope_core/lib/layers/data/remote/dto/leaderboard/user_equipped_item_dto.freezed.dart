// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_equipped_item_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserEquippedItemDto {

 String get id; EquipmentSlot get slot; String get itemInstanceId; String get itemName; String get itemDescription; String get imagePath; ItemType get itemType; ItemRarity get rarity; int get itemLevel; int get buyPrice; String get baseStats; String get bonusStats; String? get imageUrl;
/// Create a copy of UserEquippedItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserEquippedItemDtoCopyWith<UserEquippedItemDto> get copyWith => _$UserEquippedItemDtoCopyWithImpl<UserEquippedItemDto>(this as UserEquippedItemDto, _$identity);

  /// Serializes this UserEquippedItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserEquippedItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.itemInstanceId, itemInstanceId) || other.itemInstanceId == itemInstanceId)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.itemDescription, itemDescription) || other.itemDescription == itemDescription)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.rarity, rarity) || other.rarity == rarity)&&(identical(other.itemLevel, itemLevel) || other.itemLevel == itemLevel)&&(identical(other.buyPrice, buyPrice) || other.buyPrice == buyPrice)&&(identical(other.baseStats, baseStats) || other.baseStats == baseStats)&&(identical(other.bonusStats, bonusStats) || other.bonusStats == bonusStats)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slot,itemInstanceId,itemName,itemDescription,imagePath,itemType,rarity,itemLevel,buyPrice,baseStats,bonusStats,imageUrl);

@override
String toString() {
  return 'UserEquippedItemDto(id: $id, slot: $slot, itemInstanceId: $itemInstanceId, itemName: $itemName, itemDescription: $itemDescription, imagePath: $imagePath, itemType: $itemType, rarity: $rarity, itemLevel: $itemLevel, buyPrice: $buyPrice, baseStats: $baseStats, bonusStats: $bonusStats, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class $UserEquippedItemDtoCopyWith<$Res>  {
  factory $UserEquippedItemDtoCopyWith(UserEquippedItemDto value, $Res Function(UserEquippedItemDto) _then) = _$UserEquippedItemDtoCopyWithImpl;
@useResult
$Res call({
 String id, EquipmentSlot slot, String itemInstanceId, String itemName, String itemDescription, String imagePath, ItemType itemType, ItemRarity rarity, int itemLevel, int buyPrice, String baseStats, String bonusStats, String? imageUrl
});




}
/// @nodoc
class _$UserEquippedItemDtoCopyWithImpl<$Res>
    implements $UserEquippedItemDtoCopyWith<$Res> {
  _$UserEquippedItemDtoCopyWithImpl(this._self, this._then);

  final UserEquippedItemDto _self;
  final $Res Function(UserEquippedItemDto) _then;

/// Create a copy of UserEquippedItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slot = null,Object? itemInstanceId = null,Object? itemName = null,Object? itemDescription = null,Object? imagePath = null,Object? itemType = null,Object? rarity = null,Object? itemLevel = null,Object? buyPrice = null,Object? baseStats = null,Object? bonusStats = null,Object? imageUrl = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as EquipmentSlot,itemInstanceId: null == itemInstanceId ? _self.itemInstanceId : itemInstanceId // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,itemDescription: null == itemDescription ? _self.itemDescription : itemDescription // ignore: cast_nullable_to_non_nullable
as String,imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,itemType: null == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as ItemType,rarity: null == rarity ? _self.rarity : rarity // ignore: cast_nullable_to_non_nullable
as ItemRarity,itemLevel: null == itemLevel ? _self.itemLevel : itemLevel // ignore: cast_nullable_to_non_nullable
as int,buyPrice: null == buyPrice ? _self.buyPrice : buyPrice // ignore: cast_nullable_to_non_nullable
as int,baseStats: null == baseStats ? _self.baseStats : baseStats // ignore: cast_nullable_to_non_nullable
as String,bonusStats: null == bonusStats ? _self.bonusStats : bonusStats // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserEquippedItemDto].
extension UserEquippedItemDtoPatterns on UserEquippedItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserEquippedItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserEquippedItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserEquippedItemDto value)  $default,){
final _that = this;
switch (_that) {
case _UserEquippedItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserEquippedItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _UserEquippedItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  EquipmentSlot slot,  String itemInstanceId,  String itemName,  String itemDescription,  String imagePath,  ItemType itemType,  ItemRarity rarity,  int itemLevel,  int buyPrice,  String baseStats,  String bonusStats,  String? imageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserEquippedItemDto() when $default != null:
return $default(_that.id,_that.slot,_that.itemInstanceId,_that.itemName,_that.itemDescription,_that.imagePath,_that.itemType,_that.rarity,_that.itemLevel,_that.buyPrice,_that.baseStats,_that.bonusStats,_that.imageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  EquipmentSlot slot,  String itemInstanceId,  String itemName,  String itemDescription,  String imagePath,  ItemType itemType,  ItemRarity rarity,  int itemLevel,  int buyPrice,  String baseStats,  String bonusStats,  String? imageUrl)  $default,) {final _that = this;
switch (_that) {
case _UserEquippedItemDto():
return $default(_that.id,_that.slot,_that.itemInstanceId,_that.itemName,_that.itemDescription,_that.imagePath,_that.itemType,_that.rarity,_that.itemLevel,_that.buyPrice,_that.baseStats,_that.bonusStats,_that.imageUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  EquipmentSlot slot,  String itemInstanceId,  String itemName,  String itemDescription,  String imagePath,  ItemType itemType,  ItemRarity rarity,  int itemLevel,  int buyPrice,  String baseStats,  String bonusStats,  String? imageUrl)?  $default,) {final _that = this;
switch (_that) {
case _UserEquippedItemDto() when $default != null:
return $default(_that.id,_that.slot,_that.itemInstanceId,_that.itemName,_that.itemDescription,_that.imagePath,_that.itemType,_that.rarity,_that.itemLevel,_that.buyPrice,_that.baseStats,_that.bonusStats,_that.imageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserEquippedItemDto implements UserEquippedItemDto {
  const _UserEquippedItemDto({required this.id, required this.slot, required this.itemInstanceId, required this.itemName, required this.itemDescription, required this.imagePath, required this.itemType, required this.rarity, required this.itemLevel, required this.buyPrice, required this.baseStats, required this.bonusStats, this.imageUrl});
  factory _UserEquippedItemDto.fromJson(Map<String, dynamic> json) => _$UserEquippedItemDtoFromJson(json);

@override final  String id;
@override final  EquipmentSlot slot;
@override final  String itemInstanceId;
@override final  String itemName;
@override final  String itemDescription;
@override final  String imagePath;
@override final  ItemType itemType;
@override final  ItemRarity rarity;
@override final  int itemLevel;
@override final  int buyPrice;
@override final  String baseStats;
@override final  String bonusStats;
@override final  String? imageUrl;

/// Create a copy of UserEquippedItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserEquippedItemDtoCopyWith<_UserEquippedItemDto> get copyWith => __$UserEquippedItemDtoCopyWithImpl<_UserEquippedItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserEquippedItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserEquippedItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.itemInstanceId, itemInstanceId) || other.itemInstanceId == itemInstanceId)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.itemDescription, itemDescription) || other.itemDescription == itemDescription)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.rarity, rarity) || other.rarity == rarity)&&(identical(other.itemLevel, itemLevel) || other.itemLevel == itemLevel)&&(identical(other.buyPrice, buyPrice) || other.buyPrice == buyPrice)&&(identical(other.baseStats, baseStats) || other.baseStats == baseStats)&&(identical(other.bonusStats, bonusStats) || other.bonusStats == bonusStats)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slot,itemInstanceId,itemName,itemDescription,imagePath,itemType,rarity,itemLevel,buyPrice,baseStats,bonusStats,imageUrl);

@override
String toString() {
  return 'UserEquippedItemDto(id: $id, slot: $slot, itemInstanceId: $itemInstanceId, itemName: $itemName, itemDescription: $itemDescription, imagePath: $imagePath, itemType: $itemType, rarity: $rarity, itemLevel: $itemLevel, buyPrice: $buyPrice, baseStats: $baseStats, bonusStats: $bonusStats, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class _$UserEquippedItemDtoCopyWith<$Res> implements $UserEquippedItemDtoCopyWith<$Res> {
  factory _$UserEquippedItemDtoCopyWith(_UserEquippedItemDto value, $Res Function(_UserEquippedItemDto) _then) = __$UserEquippedItemDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, EquipmentSlot slot, String itemInstanceId, String itemName, String itemDescription, String imagePath, ItemType itemType, ItemRarity rarity, int itemLevel, int buyPrice, String baseStats, String bonusStats, String? imageUrl
});




}
/// @nodoc
class __$UserEquippedItemDtoCopyWithImpl<$Res>
    implements _$UserEquippedItemDtoCopyWith<$Res> {
  __$UserEquippedItemDtoCopyWithImpl(this._self, this._then);

  final _UserEquippedItemDto _self;
  final $Res Function(_UserEquippedItemDto) _then;

/// Create a copy of UserEquippedItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slot = null,Object? itemInstanceId = null,Object? itemName = null,Object? itemDescription = null,Object? imagePath = null,Object? itemType = null,Object? rarity = null,Object? itemLevel = null,Object? buyPrice = null,Object? baseStats = null,Object? bonusStats = null,Object? imageUrl = freezed,}) {
  return _then(_UserEquippedItemDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as EquipmentSlot,itemInstanceId: null == itemInstanceId ? _self.itemInstanceId : itemInstanceId // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,itemDescription: null == itemDescription ? _self.itemDescription : itemDescription // ignore: cast_nullable_to_non_nullable
as String,imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,itemType: null == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as ItemType,rarity: null == rarity ? _self.rarity : rarity // ignore: cast_nullable_to_non_nullable
as ItemRarity,itemLevel: null == itemLevel ? _self.itemLevel : itemLevel // ignore: cast_nullable_to_non_nullable
as int,buyPrice: null == buyPrice ? _self.buyPrice : buyPrice // ignore: cast_nullable_to_non_nullable
as int,baseStats: null == baseStats ? _self.baseStats : baseStats // ignore: cast_nullable_to_non_nullable
as String,bonusStats: null == bonusStats ? _self.bonusStats : bonusStats // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
