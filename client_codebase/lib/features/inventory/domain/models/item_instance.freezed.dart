// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_instance.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ItemInstance {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get name; String get description; String get imagePath; ItemType get itemType; int get itemLevel; ItemRarity get rarity; Map<GameStatKey, int> get baseStats; Map<GameStatKey, int> get bonusStats; int get buyPrice; bool get isDeleted; String? get imageUrl;
/// Create a copy of ItemInstance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemInstanceCopyWith<ItemInstance> get copyWith => _$ItemInstanceCopyWithImpl<ItemInstance>(this as ItemInstance, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemInstance&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.itemLevel, itemLevel) || other.itemLevel == itemLevel)&&(identical(other.rarity, rarity) || other.rarity == rarity)&&const DeepCollectionEquality().equals(other.baseStats, baseStats)&&const DeepCollectionEquality().equals(other.bonusStats, bonusStats)&&(identical(other.buyPrice, buyPrice) || other.buyPrice == buyPrice)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,name,description,imagePath,itemType,itemLevel,rarity,const DeepCollectionEquality().hash(baseStats),const DeepCollectionEquality().hash(bonusStats),buyPrice,isDeleted,imageUrl);

@override
String toString() {
  return 'ItemInstance(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, name: $name, description: $description, imagePath: $imagePath, itemType: $itemType, itemLevel: $itemLevel, rarity: $rarity, baseStats: $baseStats, bonusStats: $bonusStats, buyPrice: $buyPrice, isDeleted: $isDeleted, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class $ItemInstanceCopyWith<$Res>  {
  factory $ItemInstanceCopyWith(ItemInstance value, $Res Function(ItemInstance) _then) = _$ItemInstanceCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String imagePath, ItemType itemType, int itemLevel, ItemRarity rarity, Map<GameStatKey, int> baseStats, Map<GameStatKey, int> bonusStats, int buyPrice, bool isDeleted, String? imageUrl, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class _$ItemInstanceCopyWithImpl<$Res>
    implements $ItemInstanceCopyWith<$Res> {
  _$ItemInstanceCopyWithImpl(this._self, this._then);

  final ItemInstance _self;
  final $Res Function(ItemInstance) _then;

/// Create a copy of ItemInstance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? imagePath = null,Object? itemType = null,Object? itemLevel = null,Object? rarity = null,Object? baseStats = null,Object? bonusStats = null,Object? buyPrice = null,Object? isDeleted = null,Object? imageUrl = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,itemType: null == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as ItemType,itemLevel: null == itemLevel ? _self.itemLevel : itemLevel // ignore: cast_nullable_to_non_nullable
as int,rarity: null == rarity ? _self.rarity : rarity // ignore: cast_nullable_to_non_nullable
as ItemRarity,baseStats: null == baseStats ? _self.baseStats : baseStats // ignore: cast_nullable_to_non_nullable
as Map<GameStatKey, int>,bonusStats: null == bonusStats ? _self.bonusStats : bonusStats // ignore: cast_nullable_to_non_nullable
as Map<GameStatKey, int>,buyPrice: null == buyPrice ? _self.buyPrice : buyPrice // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemInstance].
extension ItemInstancePatterns on ItemInstance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemInstance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemInstance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemInstance value)  $default,){
final _that = this;
switch (_that) {
case _ItemInstance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemInstance value)?  $default,){
final _that = this;
switch (_that) {
case _ItemInstance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String imagePath,  ItemType itemType,  int itemLevel,  ItemRarity rarity,  Map<GameStatKey, int> baseStats,  Map<GameStatKey, int> bonusStats,  int buyPrice,  bool isDeleted,  String? imageUrl,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemInstance() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.imagePath,_that.itemType,_that.itemLevel,_that.rarity,_that.baseStats,_that.bonusStats,_that.buyPrice,_that.isDeleted,_that.imageUrl,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String imagePath,  ItemType itemType,  int itemLevel,  ItemRarity rarity,  Map<GameStatKey, int> baseStats,  Map<GameStatKey, int> bonusStats,  int buyPrice,  bool isDeleted,  String? imageUrl,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _ItemInstance():
return $default(_that.id,_that.name,_that.description,_that.imagePath,_that.itemType,_that.itemLevel,_that.rarity,_that.baseStats,_that.bonusStats,_that.buyPrice,_that.isDeleted,_that.imageUrl,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  String imagePath,  ItemType itemType,  int itemLevel,  ItemRarity rarity,  Map<GameStatKey, int> baseStats,  Map<GameStatKey, int> bonusStats,  int buyPrice,  bool isDeleted,  String? imageUrl,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _ItemInstance() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.imagePath,_that.itemType,_that.itemLevel,_that.rarity,_that.baseStats,_that.bonusStats,_that.buyPrice,_that.isDeleted,_that.imageUrl,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _ItemInstance extends ItemInstance {
   _ItemInstance({required this.id, required this.name, required this.description, required this.imagePath, required this.itemType, required this.itemLevel, required this.rarity, required final  Map<GameStatKey, int> baseStats, required final  Map<GameStatKey, int> bonusStats, required this.buyPrice, required this.isDeleted, this.imageUrl, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): _baseStats = baseStats,_bonusStats = bonusStats,super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String name;
@override final  String description;
@override final  String imagePath;
@override final  ItemType itemType;
@override final  int itemLevel;
@override final  ItemRarity rarity;
 final  Map<GameStatKey, int> _baseStats;
@override Map<GameStatKey, int> get baseStats {
  if (_baseStats is EqualUnmodifiableMapView) return _baseStats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_baseStats);
}

 final  Map<GameStatKey, int> _bonusStats;
@override Map<GameStatKey, int> get bonusStats {
  if (_bonusStats is EqualUnmodifiableMapView) return _bonusStats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_bonusStats);
}

@override final  int buyPrice;
@override final  bool isDeleted;
@override final  String? imageUrl;

/// Create a copy of ItemInstance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemInstanceCopyWith<_ItemInstance> get copyWith => __$ItemInstanceCopyWithImpl<_ItemInstance>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemInstance&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.itemLevel, itemLevel) || other.itemLevel == itemLevel)&&(identical(other.rarity, rarity) || other.rarity == rarity)&&const DeepCollectionEquality().equals(other._baseStats, _baseStats)&&const DeepCollectionEquality().equals(other._bonusStats, _bonusStats)&&(identical(other.buyPrice, buyPrice) || other.buyPrice == buyPrice)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,description,imagePath,itemType,itemLevel,rarity,const DeepCollectionEquality().hash(_baseStats),const DeepCollectionEquality().hash(_bonusStats),buyPrice,isDeleted,imageUrl,createdAt,updatedAtUtc);

@override
String toString() {
  return 'ItemInstance(id: $id, name: $name, description: $description, imagePath: $imagePath, itemType: $itemType, itemLevel: $itemLevel, rarity: $rarity, baseStats: $baseStats, bonusStats: $bonusStats, buyPrice: $buyPrice, isDeleted: $isDeleted, imageUrl: $imageUrl, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$ItemInstanceCopyWith<$Res> implements $ItemInstanceCopyWith<$Res> {
  factory _$ItemInstanceCopyWith(_ItemInstance value, $Res Function(_ItemInstance) _then) = __$ItemInstanceCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String imagePath, ItemType itemType, int itemLevel, ItemRarity rarity, Map<GameStatKey, int> baseStats, Map<GameStatKey, int> bonusStats, int buyPrice, bool isDeleted, String? imageUrl, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class __$ItemInstanceCopyWithImpl<$Res>
    implements _$ItemInstanceCopyWith<$Res> {
  __$ItemInstanceCopyWithImpl(this._self, this._then);

  final _ItemInstance _self;
  final $Res Function(_ItemInstance) _then;

/// Create a copy of ItemInstance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? imagePath = null,Object? itemType = null,Object? itemLevel = null,Object? rarity = null,Object? baseStats = null,Object? bonusStats = null,Object? buyPrice = null,Object? isDeleted = null,Object? imageUrl = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_ItemInstance(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,itemType: null == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as ItemType,itemLevel: null == itemLevel ? _self.itemLevel : itemLevel // ignore: cast_nullable_to_non_nullable
as int,rarity: null == rarity ? _self.rarity : rarity // ignore: cast_nullable_to_non_nullable
as ItemRarity,baseStats: null == baseStats ? _self._baseStats : baseStats // ignore: cast_nullable_to_non_nullable
as Map<GameStatKey, int>,bonusStats: null == bonusStats ? _self._bonusStats : bonusStats // ignore: cast_nullable_to_non_nullable
as Map<GameStatKey, int>,buyPrice: null == buyPrice ? _self.buyPrice : buyPrice // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
