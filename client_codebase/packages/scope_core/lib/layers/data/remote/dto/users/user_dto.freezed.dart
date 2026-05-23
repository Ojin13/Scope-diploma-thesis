// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserDto {

 String get id; String get userName; String get email; bool get isAnonymous; bool get isDeleted; DateTime get createdAt; DateTime get updatedAt; int get goldAmount; int get expAmount; int get silverAmount; int get armor; int get strength; int get intelligence; int get speed; int get luck; int get vitality; int get realLifeStrength; int get realLifeIntelligence; int get realLifeSocial; int get realLifeVitality; int get realLifeClarity; int get realLifeCharisma; int get realLifeWillpower; bool get hasCompletedChecklist; AvatarClass? get avatarClass; OnboardingGender? get gender; int? get birthYear; String? get profilePictureFilename;
/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserDtoCopyWith<UserDto> get copyWith => _$UserDtoCopyWithImpl<UserDto>(this as UserDto, _$identity);

  /// Serializes this UserDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.email, email) || other.email == email)&&(identical(other.isAnonymous, isAnonymous) || other.isAnonymous == isAnonymous)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.goldAmount, goldAmount) || other.goldAmount == goldAmount)&&(identical(other.expAmount, expAmount) || other.expAmount == expAmount)&&(identical(other.silverAmount, silverAmount) || other.silverAmount == silverAmount)&&(identical(other.armor, armor) || other.armor == armor)&&(identical(other.strength, strength) || other.strength == strength)&&(identical(other.intelligence, intelligence) || other.intelligence == intelligence)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.luck, luck) || other.luck == luck)&&(identical(other.vitality, vitality) || other.vitality == vitality)&&(identical(other.realLifeStrength, realLifeStrength) || other.realLifeStrength == realLifeStrength)&&(identical(other.realLifeIntelligence, realLifeIntelligence) || other.realLifeIntelligence == realLifeIntelligence)&&(identical(other.realLifeSocial, realLifeSocial) || other.realLifeSocial == realLifeSocial)&&(identical(other.realLifeVitality, realLifeVitality) || other.realLifeVitality == realLifeVitality)&&(identical(other.realLifeClarity, realLifeClarity) || other.realLifeClarity == realLifeClarity)&&(identical(other.realLifeCharisma, realLifeCharisma) || other.realLifeCharisma == realLifeCharisma)&&(identical(other.realLifeWillpower, realLifeWillpower) || other.realLifeWillpower == realLifeWillpower)&&(identical(other.hasCompletedChecklist, hasCompletedChecklist) || other.hasCompletedChecklist == hasCompletedChecklist)&&(identical(other.avatarClass, avatarClass) || other.avatarClass == avatarClass)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthYear, birthYear) || other.birthYear == birthYear)&&(identical(other.profilePictureFilename, profilePictureFilename) || other.profilePictureFilename == profilePictureFilename));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,userName,email,isAnonymous,isDeleted,createdAt,updatedAt,goldAmount,expAmount,silverAmount,armor,strength,intelligence,speed,luck,vitality,realLifeStrength,realLifeIntelligence,realLifeSocial,realLifeVitality,realLifeClarity,realLifeCharisma,realLifeWillpower,hasCompletedChecklist,avatarClass,gender,birthYear,profilePictureFilename]);

@override
String toString() {
  return 'UserDto(id: $id, userName: $userName, email: $email, isAnonymous: $isAnonymous, isDeleted: $isDeleted, createdAt: $createdAt, updatedAt: $updatedAt, goldAmount: $goldAmount, expAmount: $expAmount, silverAmount: $silverAmount, armor: $armor, strength: $strength, intelligence: $intelligence, speed: $speed, luck: $luck, vitality: $vitality, realLifeStrength: $realLifeStrength, realLifeIntelligence: $realLifeIntelligence, realLifeSocial: $realLifeSocial, realLifeVitality: $realLifeVitality, realLifeClarity: $realLifeClarity, realLifeCharisma: $realLifeCharisma, realLifeWillpower: $realLifeWillpower, hasCompletedChecklist: $hasCompletedChecklist, avatarClass: $avatarClass, gender: $gender, birthYear: $birthYear, profilePictureFilename: $profilePictureFilename)';
}


}

/// @nodoc
abstract mixin class $UserDtoCopyWith<$Res>  {
  factory $UserDtoCopyWith(UserDto value, $Res Function(UserDto) _then) = _$UserDtoCopyWithImpl;
@useResult
$Res call({
 String id, String userName, String email, bool isAnonymous, bool isDeleted, DateTime createdAt, DateTime updatedAt, int goldAmount, int expAmount, int silverAmount, int armor, int strength, int intelligence, int speed, int luck, int vitality, int realLifeStrength, int realLifeIntelligence, int realLifeSocial, int realLifeVitality, int realLifeClarity, int realLifeCharisma, int realLifeWillpower, bool hasCompletedChecklist, AvatarClass? avatarClass, OnboardingGender? gender, int? birthYear, String? profilePictureFilename
});




}
/// @nodoc
class _$UserDtoCopyWithImpl<$Res>
    implements $UserDtoCopyWith<$Res> {
  _$UserDtoCopyWithImpl(this._self, this._then);

  final UserDto _self;
  final $Res Function(UserDto) _then;

/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userName = null,Object? email = null,Object? isAnonymous = null,Object? isDeleted = null,Object? createdAt = null,Object? updatedAt = null,Object? goldAmount = null,Object? expAmount = null,Object? silverAmount = null,Object? armor = null,Object? strength = null,Object? intelligence = null,Object? speed = null,Object? luck = null,Object? vitality = null,Object? realLifeStrength = null,Object? realLifeIntelligence = null,Object? realLifeSocial = null,Object? realLifeVitality = null,Object? realLifeClarity = null,Object? realLifeCharisma = null,Object? realLifeWillpower = null,Object? hasCompletedChecklist = null,Object? avatarClass = freezed,Object? gender = freezed,Object? birthYear = freezed,Object? profilePictureFilename = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,isAnonymous: null == isAnonymous ? _self.isAnonymous : isAnonymous // ignore: cast_nullable_to_non_nullable
as bool,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,goldAmount: null == goldAmount ? _self.goldAmount : goldAmount // ignore: cast_nullable_to_non_nullable
as int,expAmount: null == expAmount ? _self.expAmount : expAmount // ignore: cast_nullable_to_non_nullable
as int,silverAmount: null == silverAmount ? _self.silverAmount : silverAmount // ignore: cast_nullable_to_non_nullable
as int,armor: null == armor ? _self.armor : armor // ignore: cast_nullable_to_non_nullable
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
as int,hasCompletedChecklist: null == hasCompletedChecklist ? _self.hasCompletedChecklist : hasCompletedChecklist // ignore: cast_nullable_to_non_nullable
as bool,avatarClass: freezed == avatarClass ? _self.avatarClass : avatarClass // ignore: cast_nullable_to_non_nullable
as AvatarClass?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as OnboardingGender?,birthYear: freezed == birthYear ? _self.birthYear : birthYear // ignore: cast_nullable_to_non_nullable
as int?,profilePictureFilename: freezed == profilePictureFilename ? _self.profilePictureFilename : profilePictureFilename // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserDto].
extension UserDtoPatterns on UserDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserDto value)  $default,){
final _that = this;
switch (_that) {
case _UserDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserDto value)?  $default,){
final _that = this;
switch (_that) {
case _UserDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userName,  String email,  bool isAnonymous,  bool isDeleted,  DateTime createdAt,  DateTime updatedAt,  int goldAmount,  int expAmount,  int silverAmount,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality,  int realLifeStrength,  int realLifeIntelligence,  int realLifeSocial,  int realLifeVitality,  int realLifeClarity,  int realLifeCharisma,  int realLifeWillpower,  bool hasCompletedChecklist,  AvatarClass? avatarClass,  OnboardingGender? gender,  int? birthYear,  String? profilePictureFilename)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserDto() when $default != null:
return $default(_that.id,_that.userName,_that.email,_that.isAnonymous,_that.isDeleted,_that.createdAt,_that.updatedAt,_that.goldAmount,_that.expAmount,_that.silverAmount,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality,_that.realLifeStrength,_that.realLifeIntelligence,_that.realLifeSocial,_that.realLifeVitality,_that.realLifeClarity,_that.realLifeCharisma,_that.realLifeWillpower,_that.hasCompletedChecklist,_that.avatarClass,_that.gender,_that.birthYear,_that.profilePictureFilename);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userName,  String email,  bool isAnonymous,  bool isDeleted,  DateTime createdAt,  DateTime updatedAt,  int goldAmount,  int expAmount,  int silverAmount,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality,  int realLifeStrength,  int realLifeIntelligence,  int realLifeSocial,  int realLifeVitality,  int realLifeClarity,  int realLifeCharisma,  int realLifeWillpower,  bool hasCompletedChecklist,  AvatarClass? avatarClass,  OnboardingGender? gender,  int? birthYear,  String? profilePictureFilename)  $default,) {final _that = this;
switch (_that) {
case _UserDto():
return $default(_that.id,_that.userName,_that.email,_that.isAnonymous,_that.isDeleted,_that.createdAt,_that.updatedAt,_that.goldAmount,_that.expAmount,_that.silverAmount,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality,_that.realLifeStrength,_that.realLifeIntelligence,_that.realLifeSocial,_that.realLifeVitality,_that.realLifeClarity,_that.realLifeCharisma,_that.realLifeWillpower,_that.hasCompletedChecklist,_that.avatarClass,_that.gender,_that.birthYear,_that.profilePictureFilename);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userName,  String email,  bool isAnonymous,  bool isDeleted,  DateTime createdAt,  DateTime updatedAt,  int goldAmount,  int expAmount,  int silverAmount,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality,  int realLifeStrength,  int realLifeIntelligence,  int realLifeSocial,  int realLifeVitality,  int realLifeClarity,  int realLifeCharisma,  int realLifeWillpower,  bool hasCompletedChecklist,  AvatarClass? avatarClass,  OnboardingGender? gender,  int? birthYear,  String? profilePictureFilename)?  $default,) {final _that = this;
switch (_that) {
case _UserDto() when $default != null:
return $default(_that.id,_that.userName,_that.email,_that.isAnonymous,_that.isDeleted,_that.createdAt,_that.updatedAt,_that.goldAmount,_that.expAmount,_that.silverAmount,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality,_that.realLifeStrength,_that.realLifeIntelligence,_that.realLifeSocial,_that.realLifeVitality,_that.realLifeClarity,_that.realLifeCharisma,_that.realLifeWillpower,_that.hasCompletedChecklist,_that.avatarClass,_that.gender,_that.birthYear,_that.profilePictureFilename);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserDto implements UserDto {
  const _UserDto({required this.id, required this.userName, required this.email, required this.isAnonymous, required this.isDeleted, required this.createdAt, required this.updatedAt, this.goldAmount = 0, this.expAmount = 0, this.silverAmount = 0, this.armor = 0, this.strength = 0, this.intelligence = 0, this.speed = 0, this.luck = 0, this.vitality = 0, this.realLifeStrength = 50, this.realLifeIntelligence = 50, this.realLifeSocial = 50, this.realLifeVitality = 50, this.realLifeClarity = 50, this.realLifeCharisma = 50, this.realLifeWillpower = 50, this.hasCompletedChecklist = false, this.avatarClass, this.gender, this.birthYear, this.profilePictureFilename});
  factory _UserDto.fromJson(Map<String, dynamic> json) => _$UserDtoFromJson(json);

@override final  String id;
@override final  String userName;
@override final  String email;
@override final  bool isAnonymous;
@override final  bool isDeleted;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override@JsonKey() final  int goldAmount;
@override@JsonKey() final  int expAmount;
@override@JsonKey() final  int silverAmount;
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
@override@JsonKey() final  bool hasCompletedChecklist;
@override final  AvatarClass? avatarClass;
@override final  OnboardingGender? gender;
@override final  int? birthYear;
@override final  String? profilePictureFilename;

/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserDtoCopyWith<_UserDto> get copyWith => __$UserDtoCopyWithImpl<_UserDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.email, email) || other.email == email)&&(identical(other.isAnonymous, isAnonymous) || other.isAnonymous == isAnonymous)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.goldAmount, goldAmount) || other.goldAmount == goldAmount)&&(identical(other.expAmount, expAmount) || other.expAmount == expAmount)&&(identical(other.silverAmount, silverAmount) || other.silverAmount == silverAmount)&&(identical(other.armor, armor) || other.armor == armor)&&(identical(other.strength, strength) || other.strength == strength)&&(identical(other.intelligence, intelligence) || other.intelligence == intelligence)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.luck, luck) || other.luck == luck)&&(identical(other.vitality, vitality) || other.vitality == vitality)&&(identical(other.realLifeStrength, realLifeStrength) || other.realLifeStrength == realLifeStrength)&&(identical(other.realLifeIntelligence, realLifeIntelligence) || other.realLifeIntelligence == realLifeIntelligence)&&(identical(other.realLifeSocial, realLifeSocial) || other.realLifeSocial == realLifeSocial)&&(identical(other.realLifeVitality, realLifeVitality) || other.realLifeVitality == realLifeVitality)&&(identical(other.realLifeClarity, realLifeClarity) || other.realLifeClarity == realLifeClarity)&&(identical(other.realLifeCharisma, realLifeCharisma) || other.realLifeCharisma == realLifeCharisma)&&(identical(other.realLifeWillpower, realLifeWillpower) || other.realLifeWillpower == realLifeWillpower)&&(identical(other.hasCompletedChecklist, hasCompletedChecklist) || other.hasCompletedChecklist == hasCompletedChecklist)&&(identical(other.avatarClass, avatarClass) || other.avatarClass == avatarClass)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthYear, birthYear) || other.birthYear == birthYear)&&(identical(other.profilePictureFilename, profilePictureFilename) || other.profilePictureFilename == profilePictureFilename));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,userName,email,isAnonymous,isDeleted,createdAt,updatedAt,goldAmount,expAmount,silverAmount,armor,strength,intelligence,speed,luck,vitality,realLifeStrength,realLifeIntelligence,realLifeSocial,realLifeVitality,realLifeClarity,realLifeCharisma,realLifeWillpower,hasCompletedChecklist,avatarClass,gender,birthYear,profilePictureFilename]);

@override
String toString() {
  return 'UserDto(id: $id, userName: $userName, email: $email, isAnonymous: $isAnonymous, isDeleted: $isDeleted, createdAt: $createdAt, updatedAt: $updatedAt, goldAmount: $goldAmount, expAmount: $expAmount, silverAmount: $silverAmount, armor: $armor, strength: $strength, intelligence: $intelligence, speed: $speed, luck: $luck, vitality: $vitality, realLifeStrength: $realLifeStrength, realLifeIntelligence: $realLifeIntelligence, realLifeSocial: $realLifeSocial, realLifeVitality: $realLifeVitality, realLifeClarity: $realLifeClarity, realLifeCharisma: $realLifeCharisma, realLifeWillpower: $realLifeWillpower, hasCompletedChecklist: $hasCompletedChecklist, avatarClass: $avatarClass, gender: $gender, birthYear: $birthYear, profilePictureFilename: $profilePictureFilename)';
}


}

/// @nodoc
abstract mixin class _$UserDtoCopyWith<$Res> implements $UserDtoCopyWith<$Res> {
  factory _$UserDtoCopyWith(_UserDto value, $Res Function(_UserDto) _then) = __$UserDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String userName, String email, bool isAnonymous, bool isDeleted, DateTime createdAt, DateTime updatedAt, int goldAmount, int expAmount, int silverAmount, int armor, int strength, int intelligence, int speed, int luck, int vitality, int realLifeStrength, int realLifeIntelligence, int realLifeSocial, int realLifeVitality, int realLifeClarity, int realLifeCharisma, int realLifeWillpower, bool hasCompletedChecklist, AvatarClass? avatarClass, OnboardingGender? gender, int? birthYear, String? profilePictureFilename
});




}
/// @nodoc
class __$UserDtoCopyWithImpl<$Res>
    implements _$UserDtoCopyWith<$Res> {
  __$UserDtoCopyWithImpl(this._self, this._then);

  final _UserDto _self;
  final $Res Function(_UserDto) _then;

/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userName = null,Object? email = null,Object? isAnonymous = null,Object? isDeleted = null,Object? createdAt = null,Object? updatedAt = null,Object? goldAmount = null,Object? expAmount = null,Object? silverAmount = null,Object? armor = null,Object? strength = null,Object? intelligence = null,Object? speed = null,Object? luck = null,Object? vitality = null,Object? realLifeStrength = null,Object? realLifeIntelligence = null,Object? realLifeSocial = null,Object? realLifeVitality = null,Object? realLifeClarity = null,Object? realLifeCharisma = null,Object? realLifeWillpower = null,Object? hasCompletedChecklist = null,Object? avatarClass = freezed,Object? gender = freezed,Object? birthYear = freezed,Object? profilePictureFilename = freezed,}) {
  return _then(_UserDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,isAnonymous: null == isAnonymous ? _self.isAnonymous : isAnonymous // ignore: cast_nullable_to_non_nullable
as bool,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,goldAmount: null == goldAmount ? _self.goldAmount : goldAmount // ignore: cast_nullable_to_non_nullable
as int,expAmount: null == expAmount ? _self.expAmount : expAmount // ignore: cast_nullable_to_non_nullable
as int,silverAmount: null == silverAmount ? _self.silverAmount : silverAmount // ignore: cast_nullable_to_non_nullable
as int,armor: null == armor ? _self.armor : armor // ignore: cast_nullable_to_non_nullable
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
as int,hasCompletedChecklist: null == hasCompletedChecklist ? _self.hasCompletedChecklist : hasCompletedChecklist // ignore: cast_nullable_to_non_nullable
as bool,avatarClass: freezed == avatarClass ? _self.avatarClass : avatarClass // ignore: cast_nullable_to_non_nullable
as AvatarClass?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as OnboardingGender?,birthYear: freezed == birthYear ? _self.birthYear : birthYear // ignore: cast_nullable_to_non_nullable
as int?,profilePictureFilename: freezed == profilePictureFilename ? _self.profilePictureFilename : profilePictureFilename // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
