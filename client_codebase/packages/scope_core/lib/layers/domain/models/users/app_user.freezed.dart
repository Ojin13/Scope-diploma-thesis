// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppUser {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get userName; bool get isAnonymous; String get email; bool get isDeleted; int get goldAmount; int get expAmount; int get silverAmount; int get armor; int get strength; int get intelligence; int get speed; int get luck; int get vitality; AvatarClass? get avatarClass; int get realLifeStrength; int get realLifeIntelligence; int get realLifeSocial; int get realLifeVitality; int get realLifeClarity; int get realLifeCharisma; int get realLifeWillpower; bool get hasCompletedChecklist; OnboardingGender? get gender; int? get birthYear; String? get profilePictureFilename;// Apple's team-scoped user id for credential state checks. Client-side
// only, refreshed from Apple on each sign-in. Firebase Auth owns the
// Apple to user link, so the backend has no use for this value.
 String? get appleUserIdentifier;// Per-device mirror of the server's User.ResetAt (UTC). Client-side
// only, never sent on outbound UserDto. Sent back on each sync as
// clientResetAtUtc so the backend can spot a stale device and reply
// with 409 RESET_REQUIRED.
 DateTime? get lastResetAtUtc;
/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppUserCopyWith<AppUser> get copyWith => _$AppUserCopyWithImpl<AppUser>(this as AppUser, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppUser&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.isAnonymous, isAnonymous) || other.isAnonymous == isAnonymous)&&(identical(other.email, email) || other.email == email)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.goldAmount, goldAmount) || other.goldAmount == goldAmount)&&(identical(other.expAmount, expAmount) || other.expAmount == expAmount)&&(identical(other.silverAmount, silverAmount) || other.silverAmount == silverAmount)&&(identical(other.armor, armor) || other.armor == armor)&&(identical(other.strength, strength) || other.strength == strength)&&(identical(other.intelligence, intelligence) || other.intelligence == intelligence)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.luck, luck) || other.luck == luck)&&(identical(other.vitality, vitality) || other.vitality == vitality)&&(identical(other.avatarClass, avatarClass) || other.avatarClass == avatarClass)&&(identical(other.realLifeStrength, realLifeStrength) || other.realLifeStrength == realLifeStrength)&&(identical(other.realLifeIntelligence, realLifeIntelligence) || other.realLifeIntelligence == realLifeIntelligence)&&(identical(other.realLifeSocial, realLifeSocial) || other.realLifeSocial == realLifeSocial)&&(identical(other.realLifeVitality, realLifeVitality) || other.realLifeVitality == realLifeVitality)&&(identical(other.realLifeClarity, realLifeClarity) || other.realLifeClarity == realLifeClarity)&&(identical(other.realLifeCharisma, realLifeCharisma) || other.realLifeCharisma == realLifeCharisma)&&(identical(other.realLifeWillpower, realLifeWillpower) || other.realLifeWillpower == realLifeWillpower)&&(identical(other.hasCompletedChecklist, hasCompletedChecklist) || other.hasCompletedChecklist == hasCompletedChecklist)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthYear, birthYear) || other.birthYear == birthYear)&&(identical(other.profilePictureFilename, profilePictureFilename) || other.profilePictureFilename == profilePictureFilename)&&(identical(other.appleUserIdentifier, appleUserIdentifier) || other.appleUserIdentifier == appleUserIdentifier)&&(identical(other.lastResetAtUtc, lastResetAtUtc) || other.lastResetAtUtc == lastResetAtUtc));
}


@override
int get hashCode => Object.hashAll([runtimeType,createdAt,updatedAtUtc,id,userName,isAnonymous,email,isDeleted,goldAmount,expAmount,silverAmount,armor,strength,intelligence,speed,luck,vitality,avatarClass,realLifeStrength,realLifeIntelligence,realLifeSocial,realLifeVitality,realLifeClarity,realLifeCharisma,realLifeWillpower,hasCompletedChecklist,gender,birthYear,profilePictureFilename,appleUserIdentifier,lastResetAtUtc]);

@override
String toString() {
  return 'AppUser(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, userName: $userName, isAnonymous: $isAnonymous, email: $email, isDeleted: $isDeleted, goldAmount: $goldAmount, expAmount: $expAmount, silverAmount: $silverAmount, armor: $armor, strength: $strength, intelligence: $intelligence, speed: $speed, luck: $luck, vitality: $vitality, avatarClass: $avatarClass, realLifeStrength: $realLifeStrength, realLifeIntelligence: $realLifeIntelligence, realLifeSocial: $realLifeSocial, realLifeVitality: $realLifeVitality, realLifeClarity: $realLifeClarity, realLifeCharisma: $realLifeCharisma, realLifeWillpower: $realLifeWillpower, hasCompletedChecklist: $hasCompletedChecklist, gender: $gender, birthYear: $birthYear, profilePictureFilename: $profilePictureFilename, appleUserIdentifier: $appleUserIdentifier, lastResetAtUtc: $lastResetAtUtc)';
}


}

/// @nodoc
abstract mixin class $AppUserCopyWith<$Res>  {
  factory $AppUserCopyWith(AppUser value, $Res Function(AppUser) _then) = _$AppUserCopyWithImpl;
@useResult
$Res call({
 String id, String userName, bool isAnonymous, String email, bool isDeleted, int goldAmount, int expAmount, int silverAmount, int armor, int strength, int intelligence, int speed, int luck, int vitality, AvatarClass? avatarClass, int realLifeStrength, int realLifeIntelligence, int realLifeSocial, int realLifeVitality, int realLifeClarity, int realLifeCharisma, int realLifeWillpower, bool hasCompletedChecklist, OnboardingGender? gender, int? birthYear, String? profilePictureFilename, DateTime? createdAt, DateTime? updatedAtUtc, String? appleUserIdentifier, DateTime? lastResetAtUtc
});




}
/// @nodoc
class _$AppUserCopyWithImpl<$Res>
    implements $AppUserCopyWith<$Res> {
  _$AppUserCopyWithImpl(this._self, this._then);

  final AppUser _self;
  final $Res Function(AppUser) _then;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userName = null,Object? isAnonymous = null,Object? email = null,Object? isDeleted = null,Object? goldAmount = null,Object? expAmount = null,Object? silverAmount = null,Object? armor = null,Object? strength = null,Object? intelligence = null,Object? speed = null,Object? luck = null,Object? vitality = null,Object? avatarClass = freezed,Object? realLifeStrength = null,Object? realLifeIntelligence = null,Object? realLifeSocial = null,Object? realLifeVitality = null,Object? realLifeClarity = null,Object? realLifeCharisma = null,Object? realLifeWillpower = null,Object? hasCompletedChecklist = null,Object? gender = freezed,Object? birthYear = freezed,Object? profilePictureFilename = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,Object? appleUserIdentifier = freezed,Object? lastResetAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,isAnonymous: null == isAnonymous ? _self.isAnonymous : isAnonymous // ignore: cast_nullable_to_non_nullable
as bool,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,goldAmount: null == goldAmount ? _self.goldAmount : goldAmount // ignore: cast_nullable_to_non_nullable
as int,expAmount: null == expAmount ? _self.expAmount : expAmount // ignore: cast_nullable_to_non_nullable
as int,silverAmount: null == silverAmount ? _self.silverAmount : silverAmount // ignore: cast_nullable_to_non_nullable
as int,armor: null == armor ? _self.armor : armor // ignore: cast_nullable_to_non_nullable
as int,strength: null == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as int,intelligence: null == intelligence ? _self.intelligence : intelligence // ignore: cast_nullable_to_non_nullable
as int,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as int,luck: null == luck ? _self.luck : luck // ignore: cast_nullable_to_non_nullable
as int,vitality: null == vitality ? _self.vitality : vitality // ignore: cast_nullable_to_non_nullable
as int,avatarClass: freezed == avatarClass ? _self.avatarClass : avatarClass // ignore: cast_nullable_to_non_nullable
as AvatarClass?,realLifeStrength: null == realLifeStrength ? _self.realLifeStrength : realLifeStrength // ignore: cast_nullable_to_non_nullable
as int,realLifeIntelligence: null == realLifeIntelligence ? _self.realLifeIntelligence : realLifeIntelligence // ignore: cast_nullable_to_non_nullable
as int,realLifeSocial: null == realLifeSocial ? _self.realLifeSocial : realLifeSocial // ignore: cast_nullable_to_non_nullable
as int,realLifeVitality: null == realLifeVitality ? _self.realLifeVitality : realLifeVitality // ignore: cast_nullable_to_non_nullable
as int,realLifeClarity: null == realLifeClarity ? _self.realLifeClarity : realLifeClarity // ignore: cast_nullable_to_non_nullable
as int,realLifeCharisma: null == realLifeCharisma ? _self.realLifeCharisma : realLifeCharisma // ignore: cast_nullable_to_non_nullable
as int,realLifeWillpower: null == realLifeWillpower ? _self.realLifeWillpower : realLifeWillpower // ignore: cast_nullable_to_non_nullable
as int,hasCompletedChecklist: null == hasCompletedChecklist ? _self.hasCompletedChecklist : hasCompletedChecklist // ignore: cast_nullable_to_non_nullable
as bool,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as OnboardingGender?,birthYear: freezed == birthYear ? _self.birthYear : birthYear // ignore: cast_nullable_to_non_nullable
as int?,profilePictureFilename: freezed == profilePictureFilename ? _self.profilePictureFilename : profilePictureFilename // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,appleUserIdentifier: freezed == appleUserIdentifier ? _self.appleUserIdentifier : appleUserIdentifier // ignore: cast_nullable_to_non_nullable
as String?,lastResetAtUtc: freezed == lastResetAtUtc ? _self.lastResetAtUtc : lastResetAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppUser].
extension AppUserPatterns on AppUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppUser value)  $default,){
final _that = this;
switch (_that) {
case _AppUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppUser value)?  $default,){
final _that = this;
switch (_that) {
case _AppUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userName,  bool isAnonymous,  String email,  bool isDeleted,  int goldAmount,  int expAmount,  int silverAmount,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality,  AvatarClass? avatarClass,  int realLifeStrength,  int realLifeIntelligence,  int realLifeSocial,  int realLifeVitality,  int realLifeClarity,  int realLifeCharisma,  int realLifeWillpower,  bool hasCompletedChecklist,  OnboardingGender? gender,  int? birthYear,  String? profilePictureFilename,  DateTime? createdAt,  DateTime? updatedAtUtc,  String? appleUserIdentifier,  DateTime? lastResetAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppUser() when $default != null:
return $default(_that.id,_that.userName,_that.isAnonymous,_that.email,_that.isDeleted,_that.goldAmount,_that.expAmount,_that.silverAmount,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality,_that.avatarClass,_that.realLifeStrength,_that.realLifeIntelligence,_that.realLifeSocial,_that.realLifeVitality,_that.realLifeClarity,_that.realLifeCharisma,_that.realLifeWillpower,_that.hasCompletedChecklist,_that.gender,_that.birthYear,_that.profilePictureFilename,_that.createdAt,_that.updatedAtUtc,_that.appleUserIdentifier,_that.lastResetAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userName,  bool isAnonymous,  String email,  bool isDeleted,  int goldAmount,  int expAmount,  int silverAmount,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality,  AvatarClass? avatarClass,  int realLifeStrength,  int realLifeIntelligence,  int realLifeSocial,  int realLifeVitality,  int realLifeClarity,  int realLifeCharisma,  int realLifeWillpower,  bool hasCompletedChecklist,  OnboardingGender? gender,  int? birthYear,  String? profilePictureFilename,  DateTime? createdAt,  DateTime? updatedAtUtc,  String? appleUserIdentifier,  DateTime? lastResetAtUtc)  $default,) {final _that = this;
switch (_that) {
case _AppUser():
return $default(_that.id,_that.userName,_that.isAnonymous,_that.email,_that.isDeleted,_that.goldAmount,_that.expAmount,_that.silverAmount,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality,_that.avatarClass,_that.realLifeStrength,_that.realLifeIntelligence,_that.realLifeSocial,_that.realLifeVitality,_that.realLifeClarity,_that.realLifeCharisma,_that.realLifeWillpower,_that.hasCompletedChecklist,_that.gender,_that.birthYear,_that.profilePictureFilename,_that.createdAt,_that.updatedAtUtc,_that.appleUserIdentifier,_that.lastResetAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userName,  bool isAnonymous,  String email,  bool isDeleted,  int goldAmount,  int expAmount,  int silverAmount,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality,  AvatarClass? avatarClass,  int realLifeStrength,  int realLifeIntelligence,  int realLifeSocial,  int realLifeVitality,  int realLifeClarity,  int realLifeCharisma,  int realLifeWillpower,  bool hasCompletedChecklist,  OnboardingGender? gender,  int? birthYear,  String? profilePictureFilename,  DateTime? createdAt,  DateTime? updatedAtUtc,  String? appleUserIdentifier,  DateTime? lastResetAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _AppUser() when $default != null:
return $default(_that.id,_that.userName,_that.isAnonymous,_that.email,_that.isDeleted,_that.goldAmount,_that.expAmount,_that.silverAmount,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality,_that.avatarClass,_that.realLifeStrength,_that.realLifeIntelligence,_that.realLifeSocial,_that.realLifeVitality,_that.realLifeClarity,_that.realLifeCharisma,_that.realLifeWillpower,_that.hasCompletedChecklist,_that.gender,_that.birthYear,_that.profilePictureFilename,_that.createdAt,_that.updatedAtUtc,_that.appleUserIdentifier,_that.lastResetAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _AppUser extends AppUser {
   _AppUser({required this.id, required this.userName, required this.isAnonymous, required this.email, required this.isDeleted, required this.goldAmount, required this.expAmount, this.silverAmount = 0, this.armor = 0, this.strength = 0, this.intelligence = 0, this.speed = 0, this.luck = 0, this.vitality = 0, this.avatarClass, this.realLifeStrength = 50, this.realLifeIntelligence = 50, this.realLifeSocial = 50, this.realLifeVitality = 50, this.realLifeClarity = 50, this.realLifeCharisma = 50, this.realLifeWillpower = 50, this.hasCompletedChecklist = false, this.gender, this.birthYear, this.profilePictureFilename, final  DateTime? createdAt, final  DateTime? updatedAtUtc, this.appleUserIdentifier, this.lastResetAtUtc}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String userName;
@override final  bool isAnonymous;
@override final  String email;
@override final  bool isDeleted;
@override final  int goldAmount;
@override final  int expAmount;
@override@JsonKey() final  int silverAmount;
@override@JsonKey() final  int armor;
@override@JsonKey() final  int strength;
@override@JsonKey() final  int intelligence;
@override@JsonKey() final  int speed;
@override@JsonKey() final  int luck;
@override@JsonKey() final  int vitality;
@override final  AvatarClass? avatarClass;
@override@JsonKey() final  int realLifeStrength;
@override@JsonKey() final  int realLifeIntelligence;
@override@JsonKey() final  int realLifeSocial;
@override@JsonKey() final  int realLifeVitality;
@override@JsonKey() final  int realLifeClarity;
@override@JsonKey() final  int realLifeCharisma;
@override@JsonKey() final  int realLifeWillpower;
@override@JsonKey() final  bool hasCompletedChecklist;
@override final  OnboardingGender? gender;
@override final  int? birthYear;
@override final  String? profilePictureFilename;
// Apple's team-scoped user id for credential state checks. Client-side
// only, refreshed from Apple on each sign-in. Firebase Auth owns the
// Apple to user link, so the backend has no use for this value.
@override final  String? appleUserIdentifier;
// Per-device mirror of the server's User.ResetAt (UTC). Client-side
// only, never sent on outbound UserDto. Sent back on each sync as
// clientResetAtUtc so the backend can spot a stale device and reply
// with 409 RESET_REQUIRED.
@override final  DateTime? lastResetAtUtc;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppUserCopyWith<_AppUser> get copyWith => __$AppUserCopyWithImpl<_AppUser>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppUser&&(identical(other.id, id) || other.id == id)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.isAnonymous, isAnonymous) || other.isAnonymous == isAnonymous)&&(identical(other.email, email) || other.email == email)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.goldAmount, goldAmount) || other.goldAmount == goldAmount)&&(identical(other.expAmount, expAmount) || other.expAmount == expAmount)&&(identical(other.silverAmount, silverAmount) || other.silverAmount == silverAmount)&&(identical(other.armor, armor) || other.armor == armor)&&(identical(other.strength, strength) || other.strength == strength)&&(identical(other.intelligence, intelligence) || other.intelligence == intelligence)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.luck, luck) || other.luck == luck)&&(identical(other.vitality, vitality) || other.vitality == vitality)&&(identical(other.avatarClass, avatarClass) || other.avatarClass == avatarClass)&&(identical(other.realLifeStrength, realLifeStrength) || other.realLifeStrength == realLifeStrength)&&(identical(other.realLifeIntelligence, realLifeIntelligence) || other.realLifeIntelligence == realLifeIntelligence)&&(identical(other.realLifeSocial, realLifeSocial) || other.realLifeSocial == realLifeSocial)&&(identical(other.realLifeVitality, realLifeVitality) || other.realLifeVitality == realLifeVitality)&&(identical(other.realLifeClarity, realLifeClarity) || other.realLifeClarity == realLifeClarity)&&(identical(other.realLifeCharisma, realLifeCharisma) || other.realLifeCharisma == realLifeCharisma)&&(identical(other.realLifeWillpower, realLifeWillpower) || other.realLifeWillpower == realLifeWillpower)&&(identical(other.hasCompletedChecklist, hasCompletedChecklist) || other.hasCompletedChecklist == hasCompletedChecklist)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthYear, birthYear) || other.birthYear == birthYear)&&(identical(other.profilePictureFilename, profilePictureFilename) || other.profilePictureFilename == profilePictureFilename)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.appleUserIdentifier, appleUserIdentifier) || other.appleUserIdentifier == appleUserIdentifier)&&(identical(other.lastResetAtUtc, lastResetAtUtc) || other.lastResetAtUtc == lastResetAtUtc));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,userName,isAnonymous,email,isDeleted,goldAmount,expAmount,silverAmount,armor,strength,intelligence,speed,luck,vitality,avatarClass,realLifeStrength,realLifeIntelligence,realLifeSocial,realLifeVitality,realLifeClarity,realLifeCharisma,realLifeWillpower,hasCompletedChecklist,gender,birthYear,profilePictureFilename,createdAt,updatedAtUtc,appleUserIdentifier,lastResetAtUtc]);

@override
String toString() {
  return 'AppUser(id: $id, userName: $userName, isAnonymous: $isAnonymous, email: $email, isDeleted: $isDeleted, goldAmount: $goldAmount, expAmount: $expAmount, silverAmount: $silverAmount, armor: $armor, strength: $strength, intelligence: $intelligence, speed: $speed, luck: $luck, vitality: $vitality, avatarClass: $avatarClass, realLifeStrength: $realLifeStrength, realLifeIntelligence: $realLifeIntelligence, realLifeSocial: $realLifeSocial, realLifeVitality: $realLifeVitality, realLifeClarity: $realLifeClarity, realLifeCharisma: $realLifeCharisma, realLifeWillpower: $realLifeWillpower, hasCompletedChecklist: $hasCompletedChecklist, gender: $gender, birthYear: $birthYear, profilePictureFilename: $profilePictureFilename, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, appleUserIdentifier: $appleUserIdentifier, lastResetAtUtc: $lastResetAtUtc)';
}


}

/// @nodoc
abstract mixin class _$AppUserCopyWith<$Res> implements $AppUserCopyWith<$Res> {
  factory _$AppUserCopyWith(_AppUser value, $Res Function(_AppUser) _then) = __$AppUserCopyWithImpl;
@override @useResult
$Res call({
 String id, String userName, bool isAnonymous, String email, bool isDeleted, int goldAmount, int expAmount, int silverAmount, int armor, int strength, int intelligence, int speed, int luck, int vitality, AvatarClass? avatarClass, int realLifeStrength, int realLifeIntelligence, int realLifeSocial, int realLifeVitality, int realLifeClarity, int realLifeCharisma, int realLifeWillpower, bool hasCompletedChecklist, OnboardingGender? gender, int? birthYear, String? profilePictureFilename, DateTime? createdAt, DateTime? updatedAtUtc, String? appleUserIdentifier, DateTime? lastResetAtUtc
});




}
/// @nodoc
class __$AppUserCopyWithImpl<$Res>
    implements _$AppUserCopyWith<$Res> {
  __$AppUserCopyWithImpl(this._self, this._then);

  final _AppUser _self;
  final $Res Function(_AppUser) _then;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userName = null,Object? isAnonymous = null,Object? email = null,Object? isDeleted = null,Object? goldAmount = null,Object? expAmount = null,Object? silverAmount = null,Object? armor = null,Object? strength = null,Object? intelligence = null,Object? speed = null,Object? luck = null,Object? vitality = null,Object? avatarClass = freezed,Object? realLifeStrength = null,Object? realLifeIntelligence = null,Object? realLifeSocial = null,Object? realLifeVitality = null,Object? realLifeClarity = null,Object? realLifeCharisma = null,Object? realLifeWillpower = null,Object? hasCompletedChecklist = null,Object? gender = freezed,Object? birthYear = freezed,Object? profilePictureFilename = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,Object? appleUserIdentifier = freezed,Object? lastResetAtUtc = freezed,}) {
  return _then(_AppUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,isAnonymous: null == isAnonymous ? _self.isAnonymous : isAnonymous // ignore: cast_nullable_to_non_nullable
as bool,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,goldAmount: null == goldAmount ? _self.goldAmount : goldAmount // ignore: cast_nullable_to_non_nullable
as int,expAmount: null == expAmount ? _self.expAmount : expAmount // ignore: cast_nullable_to_non_nullable
as int,silverAmount: null == silverAmount ? _self.silverAmount : silverAmount // ignore: cast_nullable_to_non_nullable
as int,armor: null == armor ? _self.armor : armor // ignore: cast_nullable_to_non_nullable
as int,strength: null == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as int,intelligence: null == intelligence ? _self.intelligence : intelligence // ignore: cast_nullable_to_non_nullable
as int,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as int,luck: null == luck ? _self.luck : luck // ignore: cast_nullable_to_non_nullable
as int,vitality: null == vitality ? _self.vitality : vitality // ignore: cast_nullable_to_non_nullable
as int,avatarClass: freezed == avatarClass ? _self.avatarClass : avatarClass // ignore: cast_nullable_to_non_nullable
as AvatarClass?,realLifeStrength: null == realLifeStrength ? _self.realLifeStrength : realLifeStrength // ignore: cast_nullable_to_non_nullable
as int,realLifeIntelligence: null == realLifeIntelligence ? _self.realLifeIntelligence : realLifeIntelligence // ignore: cast_nullable_to_non_nullable
as int,realLifeSocial: null == realLifeSocial ? _self.realLifeSocial : realLifeSocial // ignore: cast_nullable_to_non_nullable
as int,realLifeVitality: null == realLifeVitality ? _self.realLifeVitality : realLifeVitality // ignore: cast_nullable_to_non_nullable
as int,realLifeClarity: null == realLifeClarity ? _self.realLifeClarity : realLifeClarity // ignore: cast_nullable_to_non_nullable
as int,realLifeCharisma: null == realLifeCharisma ? _self.realLifeCharisma : realLifeCharisma // ignore: cast_nullable_to_non_nullable
as int,realLifeWillpower: null == realLifeWillpower ? _self.realLifeWillpower : realLifeWillpower // ignore: cast_nullable_to_non_nullable
as int,hasCompletedChecklist: null == hasCompletedChecklist ? _self.hasCompletedChecklist : hasCompletedChecklist // ignore: cast_nullable_to_non_nullable
as bool,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as OnboardingGender?,birthYear: freezed == birthYear ? _self.birthYear : birthYear // ignore: cast_nullable_to_non_nullable
as int?,profilePictureFilename: freezed == profilePictureFilename ? _self.profilePictureFilename : profilePictureFilename // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,appleUserIdentifier: freezed == appleUserIdentifier ? _self.appleUserIdentifier : appleUserIdentifier // ignore: cast_nullable_to_non_nullable
as String?,lastResetAtUtc: freezed == lastResetAtUtc ? _self.lastResetAtUtc : lastResetAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
