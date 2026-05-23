// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'soldier.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Soldier {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get habitId; String get name; SoldierClassType get soldierClass; int get armor; int get strength; int get intelligence; int get speed; int get luck; int get vitality; bool get isDeleted; int get level; int get maxHp; int get currentHp; String get imagePath;
/// Create a copy of Soldier
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SoldierCopyWith<Soldier> get copyWith => _$SoldierCopyWithImpl<Soldier>(this as Soldier, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Soldier&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.name, name) || other.name == name)&&(identical(other.soldierClass, soldierClass) || other.soldierClass == soldierClass)&&(identical(other.armor, armor) || other.armor == armor)&&(identical(other.strength, strength) || other.strength == strength)&&(identical(other.intelligence, intelligence) || other.intelligence == intelligence)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.luck, luck) || other.luck == luck)&&(identical(other.vitality, vitality) || other.vitality == vitality)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.level, level) || other.level == level)&&(identical(other.maxHp, maxHp) || other.maxHp == maxHp)&&(identical(other.currentHp, currentHp) || other.currentHp == currentHp)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,habitId,name,soldierClass,armor,strength,intelligence,speed,luck,vitality,isDeleted,level,maxHp,currentHp,imagePath);

@override
String toString() {
  return 'Soldier(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, habitId: $habitId, name: $name, soldierClass: $soldierClass, armor: $armor, strength: $strength, intelligence: $intelligence, speed: $speed, luck: $luck, vitality: $vitality, isDeleted: $isDeleted, level: $level, maxHp: $maxHp, currentHp: $currentHp, imagePath: $imagePath)';
}


}

/// @nodoc
abstract mixin class $SoldierCopyWith<$Res>  {
  factory $SoldierCopyWith(Soldier value, $Res Function(Soldier) _then) = _$SoldierCopyWithImpl;
@useResult
$Res call({
 String id, String habitId, String name, SoldierClassType soldierClass, int armor, int strength, int intelligence, int speed, int luck, int vitality, bool isDeleted, int level, int maxHp, int currentHp, String imagePath, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class _$SoldierCopyWithImpl<$Res>
    implements $SoldierCopyWith<$Res> {
  _$SoldierCopyWithImpl(this._self, this._then);

  final Soldier _self;
  final $Res Function(Soldier) _then;

/// Create a copy of Soldier
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? habitId = null,Object? name = null,Object? soldierClass = null,Object? armor = null,Object? strength = null,Object? intelligence = null,Object? speed = null,Object? luck = null,Object? vitality = null,Object? isDeleted = null,Object? level = null,Object? maxHp = null,Object? currentHp = null,Object? imagePath = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,soldierClass: null == soldierClass ? _self.soldierClass : soldierClass // ignore: cast_nullable_to_non_nullable
as SoldierClassType,armor: null == armor ? _self.armor : armor // ignore: cast_nullable_to_non_nullable
as int,strength: null == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as int,intelligence: null == intelligence ? _self.intelligence : intelligence // ignore: cast_nullable_to_non_nullable
as int,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as int,luck: null == luck ? _self.luck : luck // ignore: cast_nullable_to_non_nullable
as int,vitality: null == vitality ? _self.vitality : vitality // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,maxHp: null == maxHp ? _self.maxHp : maxHp // ignore: cast_nullable_to_non_nullable
as int,currentHp: null == currentHp ? _self.currentHp : currentHp // ignore: cast_nullable_to_non_nullable
as int,imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Soldier].
extension SoldierPatterns on Soldier {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Soldier value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Soldier() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Soldier value)  $default,){
final _that = this;
switch (_that) {
case _Soldier():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Soldier value)?  $default,){
final _that = this;
switch (_that) {
case _Soldier() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String habitId,  String name,  SoldierClassType soldierClass,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality,  bool isDeleted,  int level,  int maxHp,  int currentHp,  String imagePath,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Soldier() when $default != null:
return $default(_that.id,_that.habitId,_that.name,_that.soldierClass,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality,_that.isDeleted,_that.level,_that.maxHp,_that.currentHp,_that.imagePath,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String habitId,  String name,  SoldierClassType soldierClass,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality,  bool isDeleted,  int level,  int maxHp,  int currentHp,  String imagePath,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _Soldier():
return $default(_that.id,_that.habitId,_that.name,_that.soldierClass,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality,_that.isDeleted,_that.level,_that.maxHp,_that.currentHp,_that.imagePath,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String habitId,  String name,  SoldierClassType soldierClass,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality,  bool isDeleted,  int level,  int maxHp,  int currentHp,  String imagePath,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _Soldier() when $default != null:
return $default(_that.id,_that.habitId,_that.name,_that.soldierClass,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality,_that.isDeleted,_that.level,_that.maxHp,_that.currentHp,_that.imagePath,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _Soldier extends Soldier {
   _Soldier({required this.id, required this.habitId, required this.name, required this.soldierClass, required this.armor, required this.strength, required this.intelligence, required this.speed, required this.luck, required this.vitality, required this.isDeleted, this.level = 1, this.maxHp = 100, this.currentHp = 85, this.imagePath = '', final  DateTime? createdAt, final  DateTime? updatedAtUtc}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String habitId;
@override final  String name;
@override final  SoldierClassType soldierClass;
@override final  int armor;
@override final  int strength;
@override final  int intelligence;
@override final  int speed;
@override final  int luck;
@override final  int vitality;
@override final  bool isDeleted;
@override@JsonKey() final  int level;
@override@JsonKey() final  int maxHp;
@override@JsonKey() final  int currentHp;
@override@JsonKey() final  String imagePath;

/// Create a copy of Soldier
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SoldierCopyWith<_Soldier> get copyWith => __$SoldierCopyWithImpl<_Soldier>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Soldier&&(identical(other.id, id) || other.id == id)&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.name, name) || other.name == name)&&(identical(other.soldierClass, soldierClass) || other.soldierClass == soldierClass)&&(identical(other.armor, armor) || other.armor == armor)&&(identical(other.strength, strength) || other.strength == strength)&&(identical(other.intelligence, intelligence) || other.intelligence == intelligence)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.luck, luck) || other.luck == luck)&&(identical(other.vitality, vitality) || other.vitality == vitality)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.level, level) || other.level == level)&&(identical(other.maxHp, maxHp) || other.maxHp == maxHp)&&(identical(other.currentHp, currentHp) || other.currentHp == currentHp)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,habitId,name,soldierClass,armor,strength,intelligence,speed,luck,vitality,isDeleted,level,maxHp,currentHp,imagePath,createdAt,updatedAtUtc);

@override
String toString() {
  return 'Soldier(id: $id, habitId: $habitId, name: $name, soldierClass: $soldierClass, armor: $armor, strength: $strength, intelligence: $intelligence, speed: $speed, luck: $luck, vitality: $vitality, isDeleted: $isDeleted, level: $level, maxHp: $maxHp, currentHp: $currentHp, imagePath: $imagePath, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$SoldierCopyWith<$Res> implements $SoldierCopyWith<$Res> {
  factory _$SoldierCopyWith(_Soldier value, $Res Function(_Soldier) _then) = __$SoldierCopyWithImpl;
@override @useResult
$Res call({
 String id, String habitId, String name, SoldierClassType soldierClass, int armor, int strength, int intelligence, int speed, int luck, int vitality, bool isDeleted, int level, int maxHp, int currentHp, String imagePath, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class __$SoldierCopyWithImpl<$Res>
    implements _$SoldierCopyWith<$Res> {
  __$SoldierCopyWithImpl(this._self, this._then);

  final _Soldier _self;
  final $Res Function(_Soldier) _then;

/// Create a copy of Soldier
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? habitId = null,Object? name = null,Object? soldierClass = null,Object? armor = null,Object? strength = null,Object? intelligence = null,Object? speed = null,Object? luck = null,Object? vitality = null,Object? isDeleted = null,Object? level = null,Object? maxHp = null,Object? currentHp = null,Object? imagePath = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_Soldier(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,soldierClass: null == soldierClass ? _self.soldierClass : soldierClass // ignore: cast_nullable_to_non_nullable
as SoldierClassType,armor: null == armor ? _self.armor : armor // ignore: cast_nullable_to_non_nullable
as int,strength: null == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as int,intelligence: null == intelligence ? _self.intelligence : intelligence // ignore: cast_nullable_to_non_nullable
as int,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as int,luck: null == luck ? _self.luck : luck // ignore: cast_nullable_to_non_nullable
as int,vitality: null == vitality ? _self.vitality : vitality // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,maxHp: null == maxHp ? _self.maxHp : maxHp // ignore: cast_nullable_to_non_nullable
as int,currentHp: null == currentHp ? _self.currentHp : currentHp // ignore: cast_nullable_to_non_nullable
as int,imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
