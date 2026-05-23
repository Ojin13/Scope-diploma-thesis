// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'achievement_definition.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AchievementDefinition {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get name; String get description; String get imagePath; int get expReward; int get goldReward; bool get isSecret; AchievementCategory get category; bool get isDeleted; String? get groupId; int get groupOrder;// hydrated by the repository
 bool get isUnlocked; DateTime? get unlockedAt;
/// Create a copy of AchievementDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AchievementDefinitionCopyWith<AchievementDefinition> get copyWith => _$AchievementDefinitionCopyWithImpl<AchievementDefinition>(this as AchievementDefinition, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AchievementDefinition&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.expReward, expReward) || other.expReward == expReward)&&(identical(other.goldReward, goldReward) || other.goldReward == goldReward)&&(identical(other.isSecret, isSecret) || other.isSecret == isSecret)&&(identical(other.category, category) || other.category == category)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.groupOrder, groupOrder) || other.groupOrder == groupOrder)&&(identical(other.isUnlocked, isUnlocked) || other.isUnlocked == isUnlocked)&&(identical(other.unlockedAt, unlockedAt) || other.unlockedAt == unlockedAt));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,name,description,imagePath,expReward,goldReward,isSecret,category,isDeleted,groupId,groupOrder,isUnlocked,unlockedAt);

@override
String toString() {
  return 'AchievementDefinition(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, name: $name, description: $description, imagePath: $imagePath, expReward: $expReward, goldReward: $goldReward, isSecret: $isSecret, category: $category, isDeleted: $isDeleted, groupId: $groupId, groupOrder: $groupOrder, isUnlocked: $isUnlocked, unlockedAt: $unlockedAt)';
}


}

/// @nodoc
abstract mixin class $AchievementDefinitionCopyWith<$Res>  {
  factory $AchievementDefinitionCopyWith(AchievementDefinition value, $Res Function(AchievementDefinition) _then) = _$AchievementDefinitionCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String imagePath, int expReward, int goldReward, bool isSecret, AchievementCategory category, bool isDeleted, String? groupId, int groupOrder, bool isUnlocked, DateTime? unlockedAt, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class _$AchievementDefinitionCopyWithImpl<$Res>
    implements $AchievementDefinitionCopyWith<$Res> {
  _$AchievementDefinitionCopyWithImpl(this._self, this._then);

  final AchievementDefinition _self;
  final $Res Function(AchievementDefinition) _then;

/// Create a copy of AchievementDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? imagePath = null,Object? expReward = null,Object? goldReward = null,Object? isSecret = null,Object? category = null,Object? isDeleted = null,Object? groupId = freezed,Object? groupOrder = null,Object? isUnlocked = null,Object? unlockedAt = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,expReward: null == expReward ? _self.expReward : expReward // ignore: cast_nullable_to_non_nullable
as int,goldReward: null == goldReward ? _self.goldReward : goldReward // ignore: cast_nullable_to_non_nullable
as int,isSecret: null == isSecret ? _self.isSecret : isSecret // ignore: cast_nullable_to_non_nullable
as bool,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as AchievementCategory,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,groupId: freezed == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String?,groupOrder: null == groupOrder ? _self.groupOrder : groupOrder // ignore: cast_nullable_to_non_nullable
as int,isUnlocked: null == isUnlocked ? _self.isUnlocked : isUnlocked // ignore: cast_nullable_to_non_nullable
as bool,unlockedAt: freezed == unlockedAt ? _self.unlockedAt : unlockedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [AchievementDefinition].
extension AchievementDefinitionPatterns on AchievementDefinition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AchievementDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AchievementDefinition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AchievementDefinition value)  $default,){
final _that = this;
switch (_that) {
case _AchievementDefinition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AchievementDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _AchievementDefinition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String imagePath,  int expReward,  int goldReward,  bool isSecret,  AchievementCategory category,  bool isDeleted,  String? groupId,  int groupOrder,  bool isUnlocked,  DateTime? unlockedAt,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AchievementDefinition() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.imagePath,_that.expReward,_that.goldReward,_that.isSecret,_that.category,_that.isDeleted,_that.groupId,_that.groupOrder,_that.isUnlocked,_that.unlockedAt,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String imagePath,  int expReward,  int goldReward,  bool isSecret,  AchievementCategory category,  bool isDeleted,  String? groupId,  int groupOrder,  bool isUnlocked,  DateTime? unlockedAt,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _AchievementDefinition():
return $default(_that.id,_that.name,_that.description,_that.imagePath,_that.expReward,_that.goldReward,_that.isSecret,_that.category,_that.isDeleted,_that.groupId,_that.groupOrder,_that.isUnlocked,_that.unlockedAt,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  String imagePath,  int expReward,  int goldReward,  bool isSecret,  AchievementCategory category,  bool isDeleted,  String? groupId,  int groupOrder,  bool isUnlocked,  DateTime? unlockedAt,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _AchievementDefinition() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.imagePath,_that.expReward,_that.goldReward,_that.isSecret,_that.category,_that.isDeleted,_that.groupId,_that.groupOrder,_that.isUnlocked,_that.unlockedAt,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _AchievementDefinition extends AchievementDefinition {
   _AchievementDefinition({required this.id, required this.name, required this.description, required this.imagePath, required this.expReward, required this.goldReward, required this.isSecret, required this.category, required this.isDeleted, this.groupId, this.groupOrder = 0, this.isUnlocked = false, this.unlockedAt, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String name;
@override final  String description;
@override final  String imagePath;
@override final  int expReward;
@override final  int goldReward;
@override final  bool isSecret;
@override final  AchievementCategory category;
@override final  bool isDeleted;
@override final  String? groupId;
@override@JsonKey() final  int groupOrder;
// hydrated by the repository
@override@JsonKey() final  bool isUnlocked;
@override final  DateTime? unlockedAt;

/// Create a copy of AchievementDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AchievementDefinitionCopyWith<_AchievementDefinition> get copyWith => __$AchievementDefinitionCopyWithImpl<_AchievementDefinition>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AchievementDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.expReward, expReward) || other.expReward == expReward)&&(identical(other.goldReward, goldReward) || other.goldReward == goldReward)&&(identical(other.isSecret, isSecret) || other.isSecret == isSecret)&&(identical(other.category, category) || other.category == category)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.groupOrder, groupOrder) || other.groupOrder == groupOrder)&&(identical(other.isUnlocked, isUnlocked) || other.isUnlocked == isUnlocked)&&(identical(other.unlockedAt, unlockedAt) || other.unlockedAt == unlockedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,description,imagePath,expReward,goldReward,isSecret,category,isDeleted,groupId,groupOrder,isUnlocked,unlockedAt,createdAt,updatedAtUtc);

@override
String toString() {
  return 'AchievementDefinition(id: $id, name: $name, description: $description, imagePath: $imagePath, expReward: $expReward, goldReward: $goldReward, isSecret: $isSecret, category: $category, isDeleted: $isDeleted, groupId: $groupId, groupOrder: $groupOrder, isUnlocked: $isUnlocked, unlockedAt: $unlockedAt, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$AchievementDefinitionCopyWith<$Res> implements $AchievementDefinitionCopyWith<$Res> {
  factory _$AchievementDefinitionCopyWith(_AchievementDefinition value, $Res Function(_AchievementDefinition) _then) = __$AchievementDefinitionCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String imagePath, int expReward, int goldReward, bool isSecret, AchievementCategory category, bool isDeleted, String? groupId, int groupOrder, bool isUnlocked, DateTime? unlockedAt, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class __$AchievementDefinitionCopyWithImpl<$Res>
    implements _$AchievementDefinitionCopyWith<$Res> {
  __$AchievementDefinitionCopyWithImpl(this._self, this._then);

  final _AchievementDefinition _self;
  final $Res Function(_AchievementDefinition) _then;

/// Create a copy of AchievementDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? imagePath = null,Object? expReward = null,Object? goldReward = null,Object? isSecret = null,Object? category = null,Object? isDeleted = null,Object? groupId = freezed,Object? groupOrder = null,Object? isUnlocked = null,Object? unlockedAt = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_AchievementDefinition(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,expReward: null == expReward ? _self.expReward : expReward // ignore: cast_nullable_to_non_nullable
as int,goldReward: null == goldReward ? _self.goldReward : goldReward // ignore: cast_nullable_to_non_nullable
as int,isSecret: null == isSecret ? _self.isSecret : isSecret // ignore: cast_nullable_to_non_nullable
as bool,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as AchievementCategory,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,groupId: freezed == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String?,groupOrder: null == groupOrder ? _self.groupOrder : groupOrder // ignore: cast_nullable_to_non_nullable
as int,isUnlocked: null == isUnlocked ? _self.isUnlocked : isUnlocked // ignore: cast_nullable_to_non_nullable
as bool,unlockedAt: freezed == unlockedAt ? _self.unlockedAt : unlockedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
