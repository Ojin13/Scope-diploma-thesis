// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_equipment_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserEquipmentResponseDto {

 String get id; String get userName; int get expAmount; AvatarClass? get avatarClass; String? get profilePictureFilename; int get armor; int get strength; int get intelligence; int get speed; int get luck; int get vitality; int get realLifeStrength; int get realLifeIntelligence; int get realLifeSocial; int get realLifeVitality; int get realLifeClarity; int get realLifeCharisma; int get realLifeWillpower; List<UserEquippedItemDto> get equippedItems;
/// Create a copy of UserEquipmentResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserEquipmentResponseDtoCopyWith<UserEquipmentResponseDto> get copyWith => _$UserEquipmentResponseDtoCopyWithImpl<UserEquipmentResponseDto>(this as UserEquipmentResponseDto, _$identity);

  /// Serializes this UserEquipmentResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserEquipmentResponseDto&&(identical(other.id, id) || other.id == id)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.expAmount, expAmount) || other.expAmount == expAmount)&&(identical(other.avatarClass, avatarClass) || other.avatarClass == avatarClass)&&(identical(other.profilePictureFilename, profilePictureFilename) || other.profilePictureFilename == profilePictureFilename)&&(identical(other.armor, armor) || other.armor == armor)&&(identical(other.strength, strength) || other.strength == strength)&&(identical(other.intelligence, intelligence) || other.intelligence == intelligence)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.luck, luck) || other.luck == luck)&&(identical(other.vitality, vitality) || other.vitality == vitality)&&(identical(other.realLifeStrength, realLifeStrength) || other.realLifeStrength == realLifeStrength)&&(identical(other.realLifeIntelligence, realLifeIntelligence) || other.realLifeIntelligence == realLifeIntelligence)&&(identical(other.realLifeSocial, realLifeSocial) || other.realLifeSocial == realLifeSocial)&&(identical(other.realLifeVitality, realLifeVitality) || other.realLifeVitality == realLifeVitality)&&(identical(other.realLifeClarity, realLifeClarity) || other.realLifeClarity == realLifeClarity)&&(identical(other.realLifeCharisma, realLifeCharisma) || other.realLifeCharisma == realLifeCharisma)&&(identical(other.realLifeWillpower, realLifeWillpower) || other.realLifeWillpower == realLifeWillpower)&&const DeepCollectionEquality().equals(other.equippedItems, equippedItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,userName,expAmount,avatarClass,profilePictureFilename,armor,strength,intelligence,speed,luck,vitality,realLifeStrength,realLifeIntelligence,realLifeSocial,realLifeVitality,realLifeClarity,realLifeCharisma,realLifeWillpower,const DeepCollectionEquality().hash(equippedItems)]);

@override
String toString() {
  return 'UserEquipmentResponseDto(id: $id, userName: $userName, expAmount: $expAmount, avatarClass: $avatarClass, profilePictureFilename: $profilePictureFilename, armor: $armor, strength: $strength, intelligence: $intelligence, speed: $speed, luck: $luck, vitality: $vitality, realLifeStrength: $realLifeStrength, realLifeIntelligence: $realLifeIntelligence, realLifeSocial: $realLifeSocial, realLifeVitality: $realLifeVitality, realLifeClarity: $realLifeClarity, realLifeCharisma: $realLifeCharisma, realLifeWillpower: $realLifeWillpower, equippedItems: $equippedItems)';
}


}

/// @nodoc
abstract mixin class $UserEquipmentResponseDtoCopyWith<$Res>  {
  factory $UserEquipmentResponseDtoCopyWith(UserEquipmentResponseDto value, $Res Function(UserEquipmentResponseDto) _then) = _$UserEquipmentResponseDtoCopyWithImpl;
@useResult
$Res call({
 String id, String userName, int expAmount, AvatarClass? avatarClass, String? profilePictureFilename, int armor, int strength, int intelligence, int speed, int luck, int vitality, int realLifeStrength, int realLifeIntelligence, int realLifeSocial, int realLifeVitality, int realLifeClarity, int realLifeCharisma, int realLifeWillpower, List<UserEquippedItemDto> equippedItems
});




}
/// @nodoc
class _$UserEquipmentResponseDtoCopyWithImpl<$Res>
    implements $UserEquipmentResponseDtoCopyWith<$Res> {
  _$UserEquipmentResponseDtoCopyWithImpl(this._self, this._then);

  final UserEquipmentResponseDto _self;
  final $Res Function(UserEquipmentResponseDto) _then;

/// Create a copy of UserEquipmentResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userName = null,Object? expAmount = null,Object? avatarClass = freezed,Object? profilePictureFilename = freezed,Object? armor = null,Object? strength = null,Object? intelligence = null,Object? speed = null,Object? luck = null,Object? vitality = null,Object? realLifeStrength = null,Object? realLifeIntelligence = null,Object? realLifeSocial = null,Object? realLifeVitality = null,Object? realLifeClarity = null,Object? realLifeCharisma = null,Object? realLifeWillpower = null,Object? equippedItems = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,expAmount: null == expAmount ? _self.expAmount : expAmount // ignore: cast_nullable_to_non_nullable
as int,avatarClass: freezed == avatarClass ? _self.avatarClass : avatarClass // ignore: cast_nullable_to_non_nullable
as AvatarClass?,profilePictureFilename: freezed == profilePictureFilename ? _self.profilePictureFilename : profilePictureFilename // ignore: cast_nullable_to_non_nullable
as String?,armor: null == armor ? _self.armor : armor // ignore: cast_nullable_to_non_nullable
as int,strength: null == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as int,intelligence: null == intelligence ? _self.intelligence : intelligence // ignore: cast_nullable_to_non_nullable
as int,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as int,luck: null == luck ? _self.luck : luck // ignore: cast_nullable_to_non_nullable
as int,vitality: null == vitality ? _self.vitality : vitality // ignore: cast_nullable_to_non_nullable
as int,realLifeStrength: null == realLifeStrength ? _self.realLifeStrength : realLifeStrength // ignore: cast_nullable_to_non_nullable
as int,realLifeIntelligence: null == realLifeIntelligence ? _self.realLifeIntelligence : realLifeIntelligence // ignore: cast_nullable_to_non_nullable
as int,realLifeSocial: null == realLifeSocial ? _self.realLifeSocial : realLifeSocial // ignore: cast_nullable_to_non_nullable
as int,realLifeVitality: null == realLifeVitality ? _self.realLifeVitality : realLifeVitality // ignore: cast_nullable_to_non_nullable
as int,realLifeClarity: null == realLifeClarity ? _self.realLifeClarity : realLifeClarity // ignore: cast_nullable_to_non_nullable
as int,realLifeCharisma: null == realLifeCharisma ? _self.realLifeCharisma : realLifeCharisma // ignore: cast_nullable_to_non_nullable
as int,realLifeWillpower: null == realLifeWillpower ? _self.realLifeWillpower : realLifeWillpower // ignore: cast_nullable_to_non_nullable
as int,equippedItems: null == equippedItems ? _self.equippedItems : equippedItems // ignore: cast_nullable_to_non_nullable
as List<UserEquippedItemDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [UserEquipmentResponseDto].
extension UserEquipmentResponseDtoPatterns on UserEquipmentResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserEquipmentResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserEquipmentResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserEquipmentResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _UserEquipmentResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserEquipmentResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _UserEquipmentResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userName,  int expAmount,  AvatarClass? avatarClass,  String? profilePictureFilename,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality,  int realLifeStrength,  int realLifeIntelligence,  int realLifeSocial,  int realLifeVitality,  int realLifeClarity,  int realLifeCharisma,  int realLifeWillpower,  List<UserEquippedItemDto> equippedItems)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserEquipmentResponseDto() when $default != null:
return $default(_that.id,_that.userName,_that.expAmount,_that.avatarClass,_that.profilePictureFilename,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality,_that.realLifeStrength,_that.realLifeIntelligence,_that.realLifeSocial,_that.realLifeVitality,_that.realLifeClarity,_that.realLifeCharisma,_that.realLifeWillpower,_that.equippedItems);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userName,  int expAmount,  AvatarClass? avatarClass,  String? profilePictureFilename,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality,  int realLifeStrength,  int realLifeIntelligence,  int realLifeSocial,  int realLifeVitality,  int realLifeClarity,  int realLifeCharisma,  int realLifeWillpower,  List<UserEquippedItemDto> equippedItems)  $default,) {final _that = this;
switch (_that) {
case _UserEquipmentResponseDto():
return $default(_that.id,_that.userName,_that.expAmount,_that.avatarClass,_that.profilePictureFilename,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality,_that.realLifeStrength,_that.realLifeIntelligence,_that.realLifeSocial,_that.realLifeVitality,_that.realLifeClarity,_that.realLifeCharisma,_that.realLifeWillpower,_that.equippedItems);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userName,  int expAmount,  AvatarClass? avatarClass,  String? profilePictureFilename,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality,  int realLifeStrength,  int realLifeIntelligence,  int realLifeSocial,  int realLifeVitality,  int realLifeClarity,  int realLifeCharisma,  int realLifeWillpower,  List<UserEquippedItemDto> equippedItems)?  $default,) {final _that = this;
switch (_that) {
case _UserEquipmentResponseDto() when $default != null:
return $default(_that.id,_that.userName,_that.expAmount,_that.avatarClass,_that.profilePictureFilename,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality,_that.realLifeStrength,_that.realLifeIntelligence,_that.realLifeSocial,_that.realLifeVitality,_that.realLifeClarity,_that.realLifeCharisma,_that.realLifeWillpower,_that.equippedItems);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserEquipmentResponseDto implements UserEquipmentResponseDto {
  const _UserEquipmentResponseDto({required this.id, required this.userName, required this.expAmount, this.avatarClass, this.profilePictureFilename, this.armor = 0, this.strength = 0, this.intelligence = 0, this.speed = 0, this.luck = 0, this.vitality = 0, this.realLifeStrength = 50, this.realLifeIntelligence = 50, this.realLifeSocial = 50, this.realLifeVitality = 50, this.realLifeClarity = 50, this.realLifeCharisma = 50, this.realLifeWillpower = 50, final  List<UserEquippedItemDto> equippedItems = const []}): _equippedItems = equippedItems;
  factory _UserEquipmentResponseDto.fromJson(Map<String, dynamic> json) => _$UserEquipmentResponseDtoFromJson(json);

@override final  String id;
@override final  String userName;
@override final  int expAmount;
@override final  AvatarClass? avatarClass;
@override final  String? profilePictureFilename;
@override@JsonKey() final  int armor;
@override@JsonKey() final  int strength;
@override@JsonKey() final  int intelligence;
@override@JsonKey() final  int speed;
@override@JsonKey() final  int luck;
@override@JsonKey() final  int vitality;
@override@JsonKey() final  int realLifeStrength;
@override@JsonKey() final  int realLifeIntelligence;
@override@JsonKey() final  int realLifeSocial;
@override@JsonKey() final  int realLifeVitality;
@override@JsonKey() final  int realLifeClarity;
@override@JsonKey() final  int realLifeCharisma;
@override@JsonKey() final  int realLifeWillpower;
 final  List<UserEquippedItemDto> _equippedItems;
@override@JsonKey() List<UserEquippedItemDto> get equippedItems {
  if (_equippedItems is EqualUnmodifiableListView) return _equippedItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_equippedItems);
}


/// Create a copy of UserEquipmentResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserEquipmentResponseDtoCopyWith<_UserEquipmentResponseDto> get copyWith => __$UserEquipmentResponseDtoCopyWithImpl<_UserEquipmentResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserEquipmentResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserEquipmentResponseDto&&(identical(other.id, id) || other.id == id)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.expAmount, expAmount) || other.expAmount == expAmount)&&(identical(other.avatarClass, avatarClass) || other.avatarClass == avatarClass)&&(identical(other.profilePictureFilename, profilePictureFilename) || other.profilePictureFilename == profilePictureFilename)&&(identical(other.armor, armor) || other.armor == armor)&&(identical(other.strength, strength) || other.strength == strength)&&(identical(other.intelligence, intelligence) || other.intelligence == intelligence)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.luck, luck) || other.luck == luck)&&(identical(other.vitality, vitality) || other.vitality == vitality)&&(identical(other.realLifeStrength, realLifeStrength) || other.realLifeStrength == realLifeStrength)&&(identical(other.realLifeIntelligence, realLifeIntelligence) || other.realLifeIntelligence == realLifeIntelligence)&&(identical(other.realLifeSocial, realLifeSocial) || other.realLifeSocial == realLifeSocial)&&(identical(other.realLifeVitality, realLifeVitality) || other.realLifeVitality == realLifeVitality)&&(identical(other.realLifeClarity, realLifeClarity) || other.realLifeClarity == realLifeClarity)&&(identical(other.realLifeCharisma, realLifeCharisma) || other.realLifeCharisma == realLifeCharisma)&&(identical(other.realLifeWillpower, realLifeWillpower) || other.realLifeWillpower == realLifeWillpower)&&const DeepCollectionEquality().equals(other._equippedItems, _equippedItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,userName,expAmount,avatarClass,profilePictureFilename,armor,strength,intelligence,speed,luck,vitality,realLifeStrength,realLifeIntelligence,realLifeSocial,realLifeVitality,realLifeClarity,realLifeCharisma,realLifeWillpower,const DeepCollectionEquality().hash(_equippedItems)]);

@override
String toString() {
  return 'UserEquipmentResponseDto(id: $id, userName: $userName, expAmount: $expAmount, avatarClass: $avatarClass, profilePictureFilename: $profilePictureFilename, armor: $armor, strength: $strength, intelligence: $intelligence, speed: $speed, luck: $luck, vitality: $vitality, realLifeStrength: $realLifeStrength, realLifeIntelligence: $realLifeIntelligence, realLifeSocial: $realLifeSocial, realLifeVitality: $realLifeVitality, realLifeClarity: $realLifeClarity, realLifeCharisma: $realLifeCharisma, realLifeWillpower: $realLifeWillpower, equippedItems: $equippedItems)';
}


}

/// @nodoc
abstract mixin class _$UserEquipmentResponseDtoCopyWith<$Res> implements $UserEquipmentResponseDtoCopyWith<$Res> {
  factory _$UserEquipmentResponseDtoCopyWith(_UserEquipmentResponseDto value, $Res Function(_UserEquipmentResponseDto) _then) = __$UserEquipmentResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String userName, int expAmount, AvatarClass? avatarClass, String? profilePictureFilename, int armor, int strength, int intelligence, int speed, int luck, int vitality, int realLifeStrength, int realLifeIntelligence, int realLifeSocial, int realLifeVitality, int realLifeClarity, int realLifeCharisma, int realLifeWillpower, List<UserEquippedItemDto> equippedItems
});




}
/// @nodoc
class __$UserEquipmentResponseDtoCopyWithImpl<$Res>
    implements _$UserEquipmentResponseDtoCopyWith<$Res> {
  __$UserEquipmentResponseDtoCopyWithImpl(this._self, this._then);

  final _UserEquipmentResponseDto _self;
  final $Res Function(_UserEquipmentResponseDto) _then;

/// Create a copy of UserEquipmentResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userName = null,Object? expAmount = null,Object? avatarClass = freezed,Object? profilePictureFilename = freezed,Object? armor = null,Object? strength = null,Object? intelligence = null,Object? speed = null,Object? luck = null,Object? vitality = null,Object? realLifeStrength = null,Object? realLifeIntelligence = null,Object? realLifeSocial = null,Object? realLifeVitality = null,Object? realLifeClarity = null,Object? realLifeCharisma = null,Object? realLifeWillpower = null,Object? equippedItems = null,}) {
  return _then(_UserEquipmentResponseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,expAmount: null == expAmount ? _self.expAmount : expAmount // ignore: cast_nullable_to_non_nullable
as int,avatarClass: freezed == avatarClass ? _self.avatarClass : avatarClass // ignore: cast_nullable_to_non_nullable
as AvatarClass?,profilePictureFilename: freezed == profilePictureFilename ? _self.profilePictureFilename : profilePictureFilename // ignore: cast_nullable_to_non_nullable
as String?,armor: null == armor ? _self.armor : armor // ignore: cast_nullable_to_non_nullable
as int,strength: null == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as int,intelligence: null == intelligence ? _self.intelligence : intelligence // ignore: cast_nullable_to_non_nullable
as int,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as int,luck: null == luck ? _self.luck : luck // ignore: cast_nullable_to_non_nullable
as int,vitality: null == vitality ? _self.vitality : vitality // ignore: cast_nullable_to_non_nullable
as int,realLifeStrength: null == realLifeStrength ? _self.realLifeStrength : realLifeStrength // ignore: cast_nullable_to_non_nullable
as int,realLifeIntelligence: null == realLifeIntelligence ? _self.realLifeIntelligence : realLifeIntelligence // ignore: cast_nullable_to_non_nullable
as int,realLifeSocial: null == realLifeSocial ? _self.realLifeSocial : realLifeSocial // ignore: cast_nullable_to_non_nullable
as int,realLifeVitality: null == realLifeVitality ? _self.realLifeVitality : realLifeVitality // ignore: cast_nullable_to_non_nullable
as int,realLifeClarity: null == realLifeClarity ? _self.realLifeClarity : realLifeClarity // ignore: cast_nullable_to_non_nullable
as int,realLifeCharisma: null == realLifeCharisma ? _self.realLifeCharisma : realLifeCharisma // ignore: cast_nullable_to_non_nullable
as int,realLifeWillpower: null == realLifeWillpower ? _self.realLifeWillpower : realLifeWillpower // ignore: cast_nullable_to_non_nullable
as int,equippedItems: null == equippedItems ? _self._equippedItems : equippedItems // ignore: cast_nullable_to_non_nullable
as List<UserEquippedItemDto>,
  ));
}


}

// dart format on
