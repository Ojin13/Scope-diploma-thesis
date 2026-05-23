// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leaderboard_entry_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LeaderboardEntryDto {

 String get id; String get userName; int get rank; int get expAmount; int get level; DateTime get createdAt; AvatarClass? get avatarClass; String? get profilePictureFilename; int get armor; int get strength; int get intelligence; int get speed; int get luck; int get vitality;
/// Create a copy of LeaderboardEntryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaderboardEntryDtoCopyWith<LeaderboardEntryDto> get copyWith => _$LeaderboardEntryDtoCopyWithImpl<LeaderboardEntryDto>(this as LeaderboardEntryDto, _$identity);

  /// Serializes this LeaderboardEntryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaderboardEntryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.expAmount, expAmount) || other.expAmount == expAmount)&&(identical(other.level, level) || other.level == level)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.avatarClass, avatarClass) || other.avatarClass == avatarClass)&&(identical(other.profilePictureFilename, profilePictureFilename) || other.profilePictureFilename == profilePictureFilename)&&(identical(other.armor, armor) || other.armor == armor)&&(identical(other.strength, strength) || other.strength == strength)&&(identical(other.intelligence, intelligence) || other.intelligence == intelligence)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.luck, luck) || other.luck == luck)&&(identical(other.vitality, vitality) || other.vitality == vitality));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userName,rank,expAmount,level,createdAt,avatarClass,profilePictureFilename,armor,strength,intelligence,speed,luck,vitality);

@override
String toString() {
  return 'LeaderboardEntryDto(id: $id, userName: $userName, rank: $rank, expAmount: $expAmount, level: $level, createdAt: $createdAt, avatarClass: $avatarClass, profilePictureFilename: $profilePictureFilename, armor: $armor, strength: $strength, intelligence: $intelligence, speed: $speed, luck: $luck, vitality: $vitality)';
}


}

/// @nodoc
abstract mixin class $LeaderboardEntryDtoCopyWith<$Res>  {
  factory $LeaderboardEntryDtoCopyWith(LeaderboardEntryDto value, $Res Function(LeaderboardEntryDto) _then) = _$LeaderboardEntryDtoCopyWithImpl;
@useResult
$Res call({
 String id, String userName, int rank, int expAmount, int level, DateTime createdAt, AvatarClass? avatarClass, String? profilePictureFilename, int armor, int strength, int intelligence, int speed, int luck, int vitality
});




}
/// @nodoc
class _$LeaderboardEntryDtoCopyWithImpl<$Res>
    implements $LeaderboardEntryDtoCopyWith<$Res> {
  _$LeaderboardEntryDtoCopyWithImpl(this._self, this._then);

  final LeaderboardEntryDto _self;
  final $Res Function(LeaderboardEntryDto) _then;

/// Create a copy of LeaderboardEntryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userName = null,Object? rank = null,Object? expAmount = null,Object? level = null,Object? createdAt = null,Object? avatarClass = freezed,Object? profilePictureFilename = freezed,Object? armor = null,Object? strength = null,Object? intelligence = null,Object? speed = null,Object? luck = null,Object? vitality = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,expAmount: null == expAmount ? _self.expAmount : expAmount // ignore: cast_nullable_to_non_nullable
as int,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,avatarClass: freezed == avatarClass ? _self.avatarClass : avatarClass // ignore: cast_nullable_to_non_nullable
as AvatarClass?,profilePictureFilename: freezed == profilePictureFilename ? _self.profilePictureFilename : profilePictureFilename // ignore: cast_nullable_to_non_nullable
as String?,armor: null == armor ? _self.armor : armor // ignore: cast_nullable_to_non_nullable
as int,strength: null == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as int,intelligence: null == intelligence ? _self.intelligence : intelligence // ignore: cast_nullable_to_non_nullable
as int,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as int,luck: null == luck ? _self.luck : luck // ignore: cast_nullable_to_non_nullable
as int,vitality: null == vitality ? _self.vitality : vitality // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaderboardEntryDto].
extension LeaderboardEntryDtoPatterns on LeaderboardEntryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaderboardEntryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaderboardEntryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaderboardEntryDto value)  $default,){
final _that = this;
switch (_that) {
case _LeaderboardEntryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaderboardEntryDto value)?  $default,){
final _that = this;
switch (_that) {
case _LeaderboardEntryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userName,  int rank,  int expAmount,  int level,  DateTime createdAt,  AvatarClass? avatarClass,  String? profilePictureFilename,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaderboardEntryDto() when $default != null:
return $default(_that.id,_that.userName,_that.rank,_that.expAmount,_that.level,_that.createdAt,_that.avatarClass,_that.profilePictureFilename,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userName,  int rank,  int expAmount,  int level,  DateTime createdAt,  AvatarClass? avatarClass,  String? profilePictureFilename,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality)  $default,) {final _that = this;
switch (_that) {
case _LeaderboardEntryDto():
return $default(_that.id,_that.userName,_that.rank,_that.expAmount,_that.level,_that.createdAt,_that.avatarClass,_that.profilePictureFilename,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userName,  int rank,  int expAmount,  int level,  DateTime createdAt,  AvatarClass? avatarClass,  String? profilePictureFilename,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality)?  $default,) {final _that = this;
switch (_that) {
case _LeaderboardEntryDto() when $default != null:
return $default(_that.id,_that.userName,_that.rank,_that.expAmount,_that.level,_that.createdAt,_that.avatarClass,_that.profilePictureFilename,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaderboardEntryDto implements LeaderboardEntryDto {
  const _LeaderboardEntryDto({required this.id, required this.userName, required this.rank, required this.expAmount, required this.level, required this.createdAt, this.avatarClass, this.profilePictureFilename, this.armor = 0, this.strength = 0, this.intelligence = 0, this.speed = 0, this.luck = 0, this.vitality = 0});
  factory _LeaderboardEntryDto.fromJson(Map<String, dynamic> json) => _$LeaderboardEntryDtoFromJson(json);

@override final  String id;
@override final  String userName;
@override final  int rank;
@override final  int expAmount;
@override final  int level;
@override final  DateTime createdAt;
@override final  AvatarClass? avatarClass;
@override final  String? profilePictureFilename;
@override@JsonKey() final  int armor;
@override@JsonKey() final  int strength;
@override@JsonKey() final  int intelligence;
@override@JsonKey() final  int speed;
@override@JsonKey() final  int luck;
@override@JsonKey() final  int vitality;

/// Create a copy of LeaderboardEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaderboardEntryDtoCopyWith<_LeaderboardEntryDto> get copyWith => __$LeaderboardEntryDtoCopyWithImpl<_LeaderboardEntryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaderboardEntryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaderboardEntryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.expAmount, expAmount) || other.expAmount == expAmount)&&(identical(other.level, level) || other.level == level)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.avatarClass, avatarClass) || other.avatarClass == avatarClass)&&(identical(other.profilePictureFilename, profilePictureFilename) || other.profilePictureFilename == profilePictureFilename)&&(identical(other.armor, armor) || other.armor == armor)&&(identical(other.strength, strength) || other.strength == strength)&&(identical(other.intelligence, intelligence) || other.intelligence == intelligence)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.luck, luck) || other.luck == luck)&&(identical(other.vitality, vitality) || other.vitality == vitality));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userName,rank,expAmount,level,createdAt,avatarClass,profilePictureFilename,armor,strength,intelligence,speed,luck,vitality);

@override
String toString() {
  return 'LeaderboardEntryDto(id: $id, userName: $userName, rank: $rank, expAmount: $expAmount, level: $level, createdAt: $createdAt, avatarClass: $avatarClass, profilePictureFilename: $profilePictureFilename, armor: $armor, strength: $strength, intelligence: $intelligence, speed: $speed, luck: $luck, vitality: $vitality)';
}


}

/// @nodoc
abstract mixin class _$LeaderboardEntryDtoCopyWith<$Res> implements $LeaderboardEntryDtoCopyWith<$Res> {
  factory _$LeaderboardEntryDtoCopyWith(_LeaderboardEntryDto value, $Res Function(_LeaderboardEntryDto) _then) = __$LeaderboardEntryDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String userName, int rank, int expAmount, int level, DateTime createdAt, AvatarClass? avatarClass, String? profilePictureFilename, int armor, int strength, int intelligence, int speed, int luck, int vitality
});




}
/// @nodoc
class __$LeaderboardEntryDtoCopyWithImpl<$Res>
    implements _$LeaderboardEntryDtoCopyWith<$Res> {
  __$LeaderboardEntryDtoCopyWithImpl(this._self, this._then);

  final _LeaderboardEntryDto _self;
  final $Res Function(_LeaderboardEntryDto) _then;

/// Create a copy of LeaderboardEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userName = null,Object? rank = null,Object? expAmount = null,Object? level = null,Object? createdAt = null,Object? avatarClass = freezed,Object? profilePictureFilename = freezed,Object? armor = null,Object? strength = null,Object? intelligence = null,Object? speed = null,Object? luck = null,Object? vitality = null,}) {
  return _then(_LeaderboardEntryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,expAmount: null == expAmount ? _self.expAmount : expAmount // ignore: cast_nullable_to_non_nullable
as int,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,avatarClass: freezed == avatarClass ? _self.avatarClass : avatarClass // ignore: cast_nullable_to_non_nullable
as AvatarClass?,profilePictureFilename: freezed == profilePictureFilename ? _self.profilePictureFilename : profilePictureFilename // ignore: cast_nullable_to_non_nullable
as String?,armor: null == armor ? _self.armor : armor // ignore: cast_nullable_to_non_nullable
as int,strength: null == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as int,intelligence: null == intelligence ? _self.intelligence : intelligence // ignore: cast_nullable_to_non_nullable
as int,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as int,luck: null == luck ? _self.luck : luck // ignore: cast_nullable_to_non_nullable
as int,vitality: null == vitality ? _self.vitality : vitality // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
