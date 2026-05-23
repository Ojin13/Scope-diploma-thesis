// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'select_avatar_class_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SelectAvatarClassRequestDto {

 AvatarClass get avatarClass; int get armor; int get strength; int get intelligence; int get speed; int get luck; int get vitality;
/// Create a copy of SelectAvatarClassRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelectAvatarClassRequestDtoCopyWith<SelectAvatarClassRequestDto> get copyWith => _$SelectAvatarClassRequestDtoCopyWithImpl<SelectAvatarClassRequestDto>(this as SelectAvatarClassRequestDto, _$identity);

  /// Serializes this SelectAvatarClassRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectAvatarClassRequestDto&&(identical(other.avatarClass, avatarClass) || other.avatarClass == avatarClass)&&(identical(other.armor, armor) || other.armor == armor)&&(identical(other.strength, strength) || other.strength == strength)&&(identical(other.intelligence, intelligence) || other.intelligence == intelligence)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.luck, luck) || other.luck == luck)&&(identical(other.vitality, vitality) || other.vitality == vitality));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,avatarClass,armor,strength,intelligence,speed,luck,vitality);

@override
String toString() {
  return 'SelectAvatarClassRequestDto(avatarClass: $avatarClass, armor: $armor, strength: $strength, intelligence: $intelligence, speed: $speed, luck: $luck, vitality: $vitality)';
}


}

/// @nodoc
abstract mixin class $SelectAvatarClassRequestDtoCopyWith<$Res>  {
  factory $SelectAvatarClassRequestDtoCopyWith(SelectAvatarClassRequestDto value, $Res Function(SelectAvatarClassRequestDto) _then) = _$SelectAvatarClassRequestDtoCopyWithImpl;
@useResult
$Res call({
 AvatarClass avatarClass, int armor, int strength, int intelligence, int speed, int luck, int vitality
});




}
/// @nodoc
class _$SelectAvatarClassRequestDtoCopyWithImpl<$Res>
    implements $SelectAvatarClassRequestDtoCopyWith<$Res> {
  _$SelectAvatarClassRequestDtoCopyWithImpl(this._self, this._then);

  final SelectAvatarClassRequestDto _self;
  final $Res Function(SelectAvatarClassRequestDto) _then;

/// Create a copy of SelectAvatarClassRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? avatarClass = null,Object? armor = null,Object? strength = null,Object? intelligence = null,Object? speed = null,Object? luck = null,Object? vitality = null,}) {
  return _then(_self.copyWith(
avatarClass: null == avatarClass ? _self.avatarClass : avatarClass // ignore: cast_nullable_to_non_nullable
as AvatarClass,armor: null == armor ? _self.armor : armor // ignore: cast_nullable_to_non_nullable
as int,strength: null == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as int,intelligence: null == intelligence ? _self.intelligence : intelligence // ignore: cast_nullable_to_non_nullable
as int,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as int,luck: null == luck ? _self.luck : luck // ignore: cast_nullable_to_non_nullable
as int,vitality: null == vitality ? _self.vitality : vitality // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SelectAvatarClassRequestDto].
extension SelectAvatarClassRequestDtoPatterns on SelectAvatarClassRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SelectAvatarClassRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SelectAvatarClassRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SelectAvatarClassRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _SelectAvatarClassRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SelectAvatarClassRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _SelectAvatarClassRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AvatarClass avatarClass,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SelectAvatarClassRequestDto() when $default != null:
return $default(_that.avatarClass,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AvatarClass avatarClass,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality)  $default,) {final _that = this;
switch (_that) {
case _SelectAvatarClassRequestDto():
return $default(_that.avatarClass,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AvatarClass avatarClass,  int armor,  int strength,  int intelligence,  int speed,  int luck,  int vitality)?  $default,) {final _that = this;
switch (_that) {
case _SelectAvatarClassRequestDto() when $default != null:
return $default(_that.avatarClass,_that.armor,_that.strength,_that.intelligence,_that.speed,_that.luck,_that.vitality);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SelectAvatarClassRequestDto implements SelectAvatarClassRequestDto {
  const _SelectAvatarClassRequestDto({required this.avatarClass, required this.armor, required this.strength, required this.intelligence, required this.speed, required this.luck, required this.vitality});
  factory _SelectAvatarClassRequestDto.fromJson(Map<String, dynamic> json) => _$SelectAvatarClassRequestDtoFromJson(json);

@override final  AvatarClass avatarClass;
@override final  int armor;
@override final  int strength;
@override final  int intelligence;
@override final  int speed;
@override final  int luck;
@override final  int vitality;

/// Create a copy of SelectAvatarClassRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SelectAvatarClassRequestDtoCopyWith<_SelectAvatarClassRequestDto> get copyWith => __$SelectAvatarClassRequestDtoCopyWithImpl<_SelectAvatarClassRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SelectAvatarClassRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SelectAvatarClassRequestDto&&(identical(other.avatarClass, avatarClass) || other.avatarClass == avatarClass)&&(identical(other.armor, armor) || other.armor == armor)&&(identical(other.strength, strength) || other.strength == strength)&&(identical(other.intelligence, intelligence) || other.intelligence == intelligence)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.luck, luck) || other.luck == luck)&&(identical(other.vitality, vitality) || other.vitality == vitality));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,avatarClass,armor,strength,intelligence,speed,luck,vitality);

@override
String toString() {
  return 'SelectAvatarClassRequestDto(avatarClass: $avatarClass, armor: $armor, strength: $strength, intelligence: $intelligence, speed: $speed, luck: $luck, vitality: $vitality)';
}


}

/// @nodoc
abstract mixin class _$SelectAvatarClassRequestDtoCopyWith<$Res> implements $SelectAvatarClassRequestDtoCopyWith<$Res> {
  factory _$SelectAvatarClassRequestDtoCopyWith(_SelectAvatarClassRequestDto value, $Res Function(_SelectAvatarClassRequestDto) _then) = __$SelectAvatarClassRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 AvatarClass avatarClass, int armor, int strength, int intelligence, int speed, int luck, int vitality
});




}
/// @nodoc
class __$SelectAvatarClassRequestDtoCopyWithImpl<$Res>
    implements _$SelectAvatarClassRequestDtoCopyWith<$Res> {
  __$SelectAvatarClassRequestDtoCopyWithImpl(this._self, this._then);

  final _SelectAvatarClassRequestDto _self;
  final $Res Function(_SelectAvatarClassRequestDto) _then;

/// Create a copy of SelectAvatarClassRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? avatarClass = null,Object? armor = null,Object? strength = null,Object? intelligence = null,Object? speed = null,Object? luck = null,Object? vitality = null,}) {
  return _then(_SelectAvatarClassRequestDto(
avatarClass: null == avatarClass ? _self.avatarClass : avatarClass // ignore: cast_nullable_to_non_nullable
as AvatarClass,armor: null == armor ? _self.armor : armor // ignore: cast_nullable_to_non_nullable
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
