// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'arena_opponent_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ArenaOpponentProfile {

 String get id; String get userName; int get expAmount; AvatarClass? get avatarClass; String? get profilePictureFilename;
/// Create a copy of ArenaOpponentProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArenaOpponentProfileCopyWith<ArenaOpponentProfile> get copyWith => _$ArenaOpponentProfileCopyWithImpl<ArenaOpponentProfile>(this as ArenaOpponentProfile, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArenaOpponentProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.expAmount, expAmount) || other.expAmount == expAmount)&&(identical(other.avatarClass, avatarClass) || other.avatarClass == avatarClass)&&(identical(other.profilePictureFilename, profilePictureFilename) || other.profilePictureFilename == profilePictureFilename));
}


@override
int get hashCode => Object.hash(runtimeType,id,userName,expAmount,avatarClass,profilePictureFilename);

@override
String toString() {
  return 'ArenaOpponentProfile(id: $id, userName: $userName, expAmount: $expAmount, avatarClass: $avatarClass, profilePictureFilename: $profilePictureFilename)';
}


}

/// @nodoc
abstract mixin class $ArenaOpponentProfileCopyWith<$Res>  {
  factory $ArenaOpponentProfileCopyWith(ArenaOpponentProfile value, $Res Function(ArenaOpponentProfile) _then) = _$ArenaOpponentProfileCopyWithImpl;
@useResult
$Res call({
 String id, String userName, int expAmount, AvatarClass? avatarClass, String? profilePictureFilename
});




}
/// @nodoc
class _$ArenaOpponentProfileCopyWithImpl<$Res>
    implements $ArenaOpponentProfileCopyWith<$Res> {
  _$ArenaOpponentProfileCopyWithImpl(this._self, this._then);

  final ArenaOpponentProfile _self;
  final $Res Function(ArenaOpponentProfile) _then;

/// Create a copy of ArenaOpponentProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userName = null,Object? expAmount = null,Object? avatarClass = freezed,Object? profilePictureFilename = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,expAmount: null == expAmount ? _self.expAmount : expAmount // ignore: cast_nullable_to_non_nullable
as int,avatarClass: freezed == avatarClass ? _self.avatarClass : avatarClass // ignore: cast_nullable_to_non_nullable
as AvatarClass?,profilePictureFilename: freezed == profilePictureFilename ? _self.profilePictureFilename : profilePictureFilename // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ArenaOpponentProfile].
extension ArenaOpponentProfilePatterns on ArenaOpponentProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArenaOpponentProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArenaOpponentProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArenaOpponentProfile value)  $default,){
final _that = this;
switch (_that) {
case _ArenaOpponentProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArenaOpponentProfile value)?  $default,){
final _that = this;
switch (_that) {
case _ArenaOpponentProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userName,  int expAmount,  AvatarClass? avatarClass,  String? profilePictureFilename)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArenaOpponentProfile() when $default != null:
return $default(_that.id,_that.userName,_that.expAmount,_that.avatarClass,_that.profilePictureFilename);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userName,  int expAmount,  AvatarClass? avatarClass,  String? profilePictureFilename)  $default,) {final _that = this;
switch (_that) {
case _ArenaOpponentProfile():
return $default(_that.id,_that.userName,_that.expAmount,_that.avatarClass,_that.profilePictureFilename);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userName,  int expAmount,  AvatarClass? avatarClass,  String? profilePictureFilename)?  $default,) {final _that = this;
switch (_that) {
case _ArenaOpponentProfile() when $default != null:
return $default(_that.id,_that.userName,_that.expAmount,_that.avatarClass,_that.profilePictureFilename);case _:
  return null;

}
}

}

/// @nodoc


class _ArenaOpponentProfile implements ArenaOpponentProfile {
  const _ArenaOpponentProfile({required this.id, required this.userName, this.expAmount = 0, this.avatarClass, this.profilePictureFilename});
  

@override final  String id;
@override final  String userName;
@override@JsonKey() final  int expAmount;
@override final  AvatarClass? avatarClass;
@override final  String? profilePictureFilename;

/// Create a copy of ArenaOpponentProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArenaOpponentProfileCopyWith<_ArenaOpponentProfile> get copyWith => __$ArenaOpponentProfileCopyWithImpl<_ArenaOpponentProfile>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArenaOpponentProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.expAmount, expAmount) || other.expAmount == expAmount)&&(identical(other.avatarClass, avatarClass) || other.avatarClass == avatarClass)&&(identical(other.profilePictureFilename, profilePictureFilename) || other.profilePictureFilename == profilePictureFilename));
}


@override
int get hashCode => Object.hash(runtimeType,id,userName,expAmount,avatarClass,profilePictureFilename);

@override
String toString() {
  return 'ArenaOpponentProfile(id: $id, userName: $userName, expAmount: $expAmount, avatarClass: $avatarClass, profilePictureFilename: $profilePictureFilename)';
}


}

/// @nodoc
abstract mixin class _$ArenaOpponentProfileCopyWith<$Res> implements $ArenaOpponentProfileCopyWith<$Res> {
  factory _$ArenaOpponentProfileCopyWith(_ArenaOpponentProfile value, $Res Function(_ArenaOpponentProfile) _then) = __$ArenaOpponentProfileCopyWithImpl;
@override @useResult
$Res call({
 String id, String userName, int expAmount, AvatarClass? avatarClass, String? profilePictureFilename
});




}
/// @nodoc
class __$ArenaOpponentProfileCopyWithImpl<$Res>
    implements _$ArenaOpponentProfileCopyWith<$Res> {
  __$ArenaOpponentProfileCopyWithImpl(this._self, this._then);

  final _ArenaOpponentProfile _self;
  final $Res Function(_ArenaOpponentProfile) _then;

/// Create a copy of ArenaOpponentProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userName = null,Object? expAmount = null,Object? avatarClass = freezed,Object? profilePictureFilename = freezed,}) {
  return _then(_ArenaOpponentProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,expAmount: null == expAmount ? _self.expAmount : expAmount // ignore: cast_nullable_to_non_nullable
as int,avatarClass: freezed == avatarClass ? _self.avatarClass : avatarClass // ignore: cast_nullable_to_non_nullable
as AvatarClass?,profilePictureFilename: freezed == profilePictureFilename ? _self.profilePictureFilename : profilePictureFilename // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
