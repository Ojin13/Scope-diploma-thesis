// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'batch_users_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BatchUserDto {

 String get id; String get userName; int get expAmount; AvatarClass? get avatarClass; String? get profilePictureFilename;
/// Create a copy of BatchUserDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BatchUserDtoCopyWith<BatchUserDto> get copyWith => _$BatchUserDtoCopyWithImpl<BatchUserDto>(this as BatchUserDto, _$identity);

  /// Serializes this BatchUserDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BatchUserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.expAmount, expAmount) || other.expAmount == expAmount)&&(identical(other.avatarClass, avatarClass) || other.avatarClass == avatarClass)&&(identical(other.profilePictureFilename, profilePictureFilename) || other.profilePictureFilename == profilePictureFilename));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userName,expAmount,avatarClass,profilePictureFilename);

@override
String toString() {
  return 'BatchUserDto(id: $id, userName: $userName, expAmount: $expAmount, avatarClass: $avatarClass, profilePictureFilename: $profilePictureFilename)';
}


}

/// @nodoc
abstract mixin class $BatchUserDtoCopyWith<$Res>  {
  factory $BatchUserDtoCopyWith(BatchUserDto value, $Res Function(BatchUserDto) _then) = _$BatchUserDtoCopyWithImpl;
@useResult
$Res call({
 String id, String userName, int expAmount, AvatarClass? avatarClass, String? profilePictureFilename
});




}
/// @nodoc
class _$BatchUserDtoCopyWithImpl<$Res>
    implements $BatchUserDtoCopyWith<$Res> {
  _$BatchUserDtoCopyWithImpl(this._self, this._then);

  final BatchUserDto _self;
  final $Res Function(BatchUserDto) _then;

/// Create a copy of BatchUserDto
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


/// Adds pattern-matching-related methods to [BatchUserDto].
extension BatchUserDtoPatterns on BatchUserDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BatchUserDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BatchUserDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BatchUserDto value)  $default,){
final _that = this;
switch (_that) {
case _BatchUserDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BatchUserDto value)?  $default,){
final _that = this;
switch (_that) {
case _BatchUserDto() when $default != null:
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
case _BatchUserDto() when $default != null:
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
case _BatchUserDto():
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
case _BatchUserDto() when $default != null:
return $default(_that.id,_that.userName,_that.expAmount,_that.avatarClass,_that.profilePictureFilename);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BatchUserDto implements BatchUserDto {
  const _BatchUserDto({required this.id, required this.userName, this.expAmount = 0, this.avatarClass, this.profilePictureFilename});
  factory _BatchUserDto.fromJson(Map<String, dynamic> json) => _$BatchUserDtoFromJson(json);

@override final  String id;
@override final  String userName;
@override@JsonKey() final  int expAmount;
@override final  AvatarClass? avatarClass;
@override final  String? profilePictureFilename;

/// Create a copy of BatchUserDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BatchUserDtoCopyWith<_BatchUserDto> get copyWith => __$BatchUserDtoCopyWithImpl<_BatchUserDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BatchUserDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BatchUserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.expAmount, expAmount) || other.expAmount == expAmount)&&(identical(other.avatarClass, avatarClass) || other.avatarClass == avatarClass)&&(identical(other.profilePictureFilename, profilePictureFilename) || other.profilePictureFilename == profilePictureFilename));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userName,expAmount,avatarClass,profilePictureFilename);

@override
String toString() {
  return 'BatchUserDto(id: $id, userName: $userName, expAmount: $expAmount, avatarClass: $avatarClass, profilePictureFilename: $profilePictureFilename)';
}


}

/// @nodoc
abstract mixin class _$BatchUserDtoCopyWith<$Res> implements $BatchUserDtoCopyWith<$Res> {
  factory _$BatchUserDtoCopyWith(_BatchUserDto value, $Res Function(_BatchUserDto) _then) = __$BatchUserDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String userName, int expAmount, AvatarClass? avatarClass, String? profilePictureFilename
});




}
/// @nodoc
class __$BatchUserDtoCopyWithImpl<$Res>
    implements _$BatchUserDtoCopyWith<$Res> {
  __$BatchUserDtoCopyWithImpl(this._self, this._then);

  final _BatchUserDto _self;
  final $Res Function(_BatchUserDto) _then;

/// Create a copy of BatchUserDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userName = null,Object? expAmount = null,Object? avatarClass = freezed,Object? profilePictureFilename = freezed,}) {
  return _then(_BatchUserDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,expAmount: null == expAmount ? _self.expAmount : expAmount // ignore: cast_nullable_to_non_nullable
as int,avatarClass: freezed == avatarClass ? _self.avatarClass : avatarClass // ignore: cast_nullable_to_non_nullable
as AvatarClass?,profilePictureFilename: freezed == profilePictureFilename ? _self.profilePictureFilename : profilePictureFilename // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BatchUsersResponseDto {

 List<BatchUserDto> get users;
/// Create a copy of BatchUsersResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BatchUsersResponseDtoCopyWith<BatchUsersResponseDto> get copyWith => _$BatchUsersResponseDtoCopyWithImpl<BatchUsersResponseDto>(this as BatchUsersResponseDto, _$identity);

  /// Serializes this BatchUsersResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BatchUsersResponseDto&&const DeepCollectionEquality().equals(other.users, users));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(users));

@override
String toString() {
  return 'BatchUsersResponseDto(users: $users)';
}


}

/// @nodoc
abstract mixin class $BatchUsersResponseDtoCopyWith<$Res>  {
  factory $BatchUsersResponseDtoCopyWith(BatchUsersResponseDto value, $Res Function(BatchUsersResponseDto) _then) = _$BatchUsersResponseDtoCopyWithImpl;
@useResult
$Res call({
 List<BatchUserDto> users
});




}
/// @nodoc
class _$BatchUsersResponseDtoCopyWithImpl<$Res>
    implements $BatchUsersResponseDtoCopyWith<$Res> {
  _$BatchUsersResponseDtoCopyWithImpl(this._self, this._then);

  final BatchUsersResponseDto _self;
  final $Res Function(BatchUsersResponseDto) _then;

/// Create a copy of BatchUsersResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? users = null,}) {
  return _then(_self.copyWith(
users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as List<BatchUserDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [BatchUsersResponseDto].
extension BatchUsersResponseDtoPatterns on BatchUsersResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BatchUsersResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BatchUsersResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BatchUsersResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _BatchUsersResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BatchUsersResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _BatchUsersResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<BatchUserDto> users)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BatchUsersResponseDto() when $default != null:
return $default(_that.users);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<BatchUserDto> users)  $default,) {final _that = this;
switch (_that) {
case _BatchUsersResponseDto():
return $default(_that.users);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<BatchUserDto> users)?  $default,) {final _that = this;
switch (_that) {
case _BatchUsersResponseDto() when $default != null:
return $default(_that.users);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BatchUsersResponseDto implements BatchUsersResponseDto {
  const _BatchUsersResponseDto({required final  List<BatchUserDto> users}): _users = users;
  factory _BatchUsersResponseDto.fromJson(Map<String, dynamic> json) => _$BatchUsersResponseDtoFromJson(json);

 final  List<BatchUserDto> _users;
@override List<BatchUserDto> get users {
  if (_users is EqualUnmodifiableListView) return _users;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_users);
}


/// Create a copy of BatchUsersResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BatchUsersResponseDtoCopyWith<_BatchUsersResponseDto> get copyWith => __$BatchUsersResponseDtoCopyWithImpl<_BatchUsersResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BatchUsersResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BatchUsersResponseDto&&const DeepCollectionEquality().equals(other._users, _users));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_users));

@override
String toString() {
  return 'BatchUsersResponseDto(users: $users)';
}


}

/// @nodoc
abstract mixin class _$BatchUsersResponseDtoCopyWith<$Res> implements $BatchUsersResponseDtoCopyWith<$Res> {
  factory _$BatchUsersResponseDtoCopyWith(_BatchUsersResponseDto value, $Res Function(_BatchUsersResponseDto) _then) = __$BatchUsersResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 List<BatchUserDto> users
});




}
/// @nodoc
class __$BatchUsersResponseDtoCopyWithImpl<$Res>
    implements _$BatchUsersResponseDtoCopyWith<$Res> {
  __$BatchUsersResponseDtoCopyWithImpl(this._self, this._then);

  final _BatchUsersResponseDto _self;
  final $Res Function(_BatchUsersResponseDto) _then;

/// Create a copy of BatchUsersResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? users = null,}) {
  return _then(_BatchUsersResponseDto(
users: null == users ? _self._users : users // ignore: cast_nullable_to_non_nullable
as List<BatchUserDto>,
  ));
}


}

// dart format on
