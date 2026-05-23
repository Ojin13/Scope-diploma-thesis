// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'soldier_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SoldierDto {

 String get id; String get habitId; String get name; SoldierClassType get soldierClass; int get armor; int get strength; int get intelligence; int get speed; int get luck; int get vitality; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted;
/// Create a copy of SoldierDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SoldierDtoCopyWith<SoldierDto> get copyWith => _$SoldierDtoCopyWithImpl<SoldierDto>(this as SoldierDto, _$identity);

  /// Serializes this SoldierDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SoldierDto&&(identical(other.id, id) || other.id == id)&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.name, name) || other.name == name)&&(identical(other.soldierClass, soldierClass) || other.soldierClass == soldierClass)&&(identical(other.armor, armor) || other.armor == armor)&&(identical(other.strength, strength) || other.strength == strength)&&(identical(other.intelligence, intelligence) || other.intelligence == intelligence)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.luck, luck) || other.luck == luck)&&(identical(other.vitality, vitality) || other.vitality == vitality)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,habitId,name,soldierClass,armor,strength,intelligence,speed,luck,vitality,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'SoldierDto(id: $id, habitId: $habitId, name: $name, soldierClass: $soldierClass, armor: $armor, strength: $strength, intelligence: $intelligence, speed: $speed, luck: $luck, vitality: $vitality, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $SoldierDtoCopyWith<$Res>  {
  factory $SoldierDtoCopyWith(SoldierDto value, $Res Function(SoldierDto) _then) = _$SoldierDtoCopyWithImpl;
@useResult
$Res call({
 String id, String habitId, String name, SoldierClassType soldierClass, int armor, int strength, int intelligence, int speed, int luck, int vitality, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class _$SoldierDtoCopyWithImpl<$Res>
    implements $SoldierDtoCopyWith<$Res> {
  _$SoldierDtoCopyWithImpl(this._self, this._then);

  final SoldierDto _self;
  final $Res Function(SoldierDto) _then;

/// Create a copy of SoldierDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? habitId = null,Object? name = null,Object? soldierClass = null,Object? armor = null,Object? strength = null,Object? intelligence = null,Object? speed = null,Object? luck = null,Object? vitality = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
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
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SoldierDto].
extension SoldierDtoPatterns on SoldierDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SoldierDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SoldierDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SoldierDto value)  $default,){
final _that = this;
switch (_that) {
case _SoldierDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SoldierDto value)?  $default,){
final _that = this;
switch (_that) {
case _SoldierDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String habitId,  String name,  SoldierClassType soldierClass,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SoldierDto() when $default != null:
return $default(_that.id,_that.habitId,_that.name,_that.soldierClass,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String habitId,  String name,  SoldierClassType soldierClass,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)  $default,) {final _that = this;
switch (_that) {
case _SoldierDto():
return $default(_that.id,_that.habitId,_that.name,_that.soldierClass,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String habitId,  String name,  SoldierClassType soldierClass,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,) {final _that = this;
switch (_that) {
case _SoldierDto() when $default != null:
return $default(_that.id,_that.habitId,_that.name,_that.soldierClass,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SoldierDto implements SoldierDto {
  const _SoldierDto({required this.id, required this.habitId, required this.name, required this.soldierClass, required this.armor, required this.strength, required this.intelligence, required this.speed, required this.luck, required this.vitality, required this.createdAt, required this.updatedAt, required this.isDeleted});
  factory _SoldierDto.fromJson(Map<String, dynamic> json) => _$SoldierDtoFromJson(json);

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
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;

/// Create a copy of SoldierDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SoldierDtoCopyWith<_SoldierDto> get copyWith => __$SoldierDtoCopyWithImpl<_SoldierDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SoldierDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SoldierDto&&(identical(other.id, id) || other.id == id)&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.name, name) || other.name == name)&&(identical(other.soldierClass, soldierClass) || other.soldierClass == soldierClass)&&(identical(other.armor, armor) || other.armor == armor)&&(identical(other.strength, strength) || other.strength == strength)&&(identical(other.intelligence, intelligence) || other.intelligence == intelligence)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.luck, luck) || other.luck == luck)&&(identical(other.vitality, vitality) || other.vitality == vitality)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,habitId,name,soldierClass,armor,strength,intelligence,speed,luck,vitality,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'SoldierDto(id: $id, habitId: $habitId, name: $name, soldierClass: $soldierClass, armor: $armor, strength: $strength, intelligence: $intelligence, speed: $speed, luck: $luck, vitality: $vitality, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class _$SoldierDtoCopyWith<$Res> implements $SoldierDtoCopyWith<$Res> {
  factory _$SoldierDtoCopyWith(_SoldierDto value, $Res Function(_SoldierDto) _then) = __$SoldierDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String habitId, String name, SoldierClassType soldierClass, int armor, int strength, int intelligence, int speed, int luck, int vitality, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class __$SoldierDtoCopyWithImpl<$Res>
    implements _$SoldierDtoCopyWith<$Res> {
  __$SoldierDtoCopyWithImpl(this._self, this._then);

  final _SoldierDto _self;
  final $Res Function(_SoldierDto) _then;

/// Create a copy of SoldierDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? habitId = null,Object? name = null,Object? soldierClass = null,Object? armor = null,Object? strength = null,Object? intelligence = null,Object? speed = null,Object? luck = null,Object? vitality = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_SoldierDto(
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
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
