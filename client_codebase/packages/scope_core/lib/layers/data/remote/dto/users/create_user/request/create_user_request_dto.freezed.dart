// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_user_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateUserRequestDto {

 String get id; String get email; String get userName; bool get isAnonymous; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; String get encryptedEncryptionKey; String get hmacKey; OnboardingGender? get gender; int? get birthYear; String? get profilePictureFilename;
/// Create a copy of CreateUserRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateUserRequestDtoCopyWith<CreateUserRequestDto> get copyWith => _$CreateUserRequestDtoCopyWithImpl<CreateUserRequestDto>(this as CreateUserRequestDto, _$identity);

  /// Serializes this CreateUserRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateUserRequestDto&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.isAnonymous, isAnonymous) || other.isAnonymous == isAnonymous)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.encryptedEncryptionKey, encryptedEncryptionKey) || other.encryptedEncryptionKey == encryptedEncryptionKey)&&(identical(other.hmacKey, hmacKey) || other.hmacKey == hmacKey)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthYear, birthYear) || other.birthYear == birthYear)&&(identical(other.profilePictureFilename, profilePictureFilename) || other.profilePictureFilename == profilePictureFilename));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,userName,isAnonymous,createdAt,updatedAt,isDeleted,encryptedEncryptionKey,hmacKey,gender,birthYear,profilePictureFilename);

@override
String toString() {
  return 'CreateUserRequestDto(id: $id, email: $email, userName: $userName, isAnonymous: $isAnonymous, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, encryptedEncryptionKey: $encryptedEncryptionKey, hmacKey: $hmacKey, gender: $gender, birthYear: $birthYear, profilePictureFilename: $profilePictureFilename)';
}


}

/// @nodoc
abstract mixin class $CreateUserRequestDtoCopyWith<$Res>  {
  factory $CreateUserRequestDtoCopyWith(CreateUserRequestDto value, $Res Function(CreateUserRequestDto) _then) = _$CreateUserRequestDtoCopyWithImpl;
@useResult
$Res call({
 String id, String email, String userName, bool isAnonymous, DateTime createdAt, DateTime updatedAt, bool isDeleted, String encryptedEncryptionKey, String hmacKey, OnboardingGender? gender, int? birthYear, String? profilePictureFilename
});




}
/// @nodoc
class _$CreateUserRequestDtoCopyWithImpl<$Res>
    implements $CreateUserRequestDtoCopyWith<$Res> {
  _$CreateUserRequestDtoCopyWithImpl(this._self, this._then);

  final CreateUserRequestDto _self;
  final $Res Function(CreateUserRequestDto) _then;

/// Create a copy of CreateUserRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? email = null,Object? userName = null,Object? isAnonymous = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? encryptedEncryptionKey = null,Object? hmacKey = null,Object? gender = freezed,Object? birthYear = freezed,Object? profilePictureFilename = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,isAnonymous: null == isAnonymous ? _self.isAnonymous : isAnonymous // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,encryptedEncryptionKey: null == encryptedEncryptionKey ? _self.encryptedEncryptionKey : encryptedEncryptionKey // ignore: cast_nullable_to_non_nullable
as String,hmacKey: null == hmacKey ? _self.hmacKey : hmacKey // ignore: cast_nullable_to_non_nullable
as String,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as OnboardingGender?,birthYear: freezed == birthYear ? _self.birthYear : birthYear // ignore: cast_nullable_to_non_nullable
as int?,profilePictureFilename: freezed == profilePictureFilename ? _self.profilePictureFilename : profilePictureFilename // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateUserRequestDto].
extension CreateUserRequestDtoPatterns on CreateUserRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateUserRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateUserRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateUserRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _CreateUserRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateUserRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _CreateUserRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String email,  String userName,  bool isAnonymous,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String encryptedEncryptionKey,  String hmacKey,  OnboardingGender? gender,  int? birthYear,  String? profilePictureFilename)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateUserRequestDto() when $default != null:
return $default(_that.id,_that.email,_that.userName,_that.isAnonymous,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.encryptedEncryptionKey,_that.hmacKey,_that.gender,_that.birthYear,_that.profilePictureFilename);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String email,  String userName,  bool isAnonymous,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String encryptedEncryptionKey,  String hmacKey,  OnboardingGender? gender,  int? birthYear,  String? profilePictureFilename)  $default,) {final _that = this;
switch (_that) {
case _CreateUserRequestDto():
return $default(_that.id,_that.email,_that.userName,_that.isAnonymous,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.encryptedEncryptionKey,_that.hmacKey,_that.gender,_that.birthYear,_that.profilePictureFilename);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String email,  String userName,  bool isAnonymous,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String encryptedEncryptionKey,  String hmacKey,  OnboardingGender? gender,  int? birthYear,  String? profilePictureFilename)?  $default,) {final _that = this;
switch (_that) {
case _CreateUserRequestDto() when $default != null:
return $default(_that.id,_that.email,_that.userName,_that.isAnonymous,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.encryptedEncryptionKey,_that.hmacKey,_that.gender,_that.birthYear,_that.profilePictureFilename);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateUserRequestDto implements CreateUserRequestDto {
  const _CreateUserRequestDto({required this.id, required this.email, required this.userName, required this.isAnonymous, required this.createdAt, required this.updatedAt, required this.isDeleted, required this.encryptedEncryptionKey, required this.hmacKey, this.gender, this.birthYear, this.profilePictureFilename});
  factory _CreateUserRequestDto.fromJson(Map<String, dynamic> json) => _$CreateUserRequestDtoFromJson(json);

@override final  String id;
@override final  String email;
@override final  String userName;
@override final  bool isAnonymous;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override final  String encryptedEncryptionKey;
@override final  String hmacKey;
@override final  OnboardingGender? gender;
@override final  int? birthYear;
@override final  String? profilePictureFilename;

/// Create a copy of CreateUserRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateUserRequestDtoCopyWith<_CreateUserRequestDto> get copyWith => __$CreateUserRequestDtoCopyWithImpl<_CreateUserRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateUserRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateUserRequestDto&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.isAnonymous, isAnonymous) || other.isAnonymous == isAnonymous)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.encryptedEncryptionKey, encryptedEncryptionKey) || other.encryptedEncryptionKey == encryptedEncryptionKey)&&(identical(other.hmacKey, hmacKey) || other.hmacKey == hmacKey)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthYear, birthYear) || other.birthYear == birthYear)&&(identical(other.profilePictureFilename, profilePictureFilename) || other.profilePictureFilename == profilePictureFilename));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,userName,isAnonymous,createdAt,updatedAt,isDeleted,encryptedEncryptionKey,hmacKey,gender,birthYear,profilePictureFilename);

@override
String toString() {
  return 'CreateUserRequestDto(id: $id, email: $email, userName: $userName, isAnonymous: $isAnonymous, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, encryptedEncryptionKey: $encryptedEncryptionKey, hmacKey: $hmacKey, gender: $gender, birthYear: $birthYear, profilePictureFilename: $profilePictureFilename)';
}


}

/// @nodoc
abstract mixin class _$CreateUserRequestDtoCopyWith<$Res> implements $CreateUserRequestDtoCopyWith<$Res> {
  factory _$CreateUserRequestDtoCopyWith(_CreateUserRequestDto value, $Res Function(_CreateUserRequestDto) _then) = __$CreateUserRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String email, String userName, bool isAnonymous, DateTime createdAt, DateTime updatedAt, bool isDeleted, String encryptedEncryptionKey, String hmacKey, OnboardingGender? gender, int? birthYear, String? profilePictureFilename
});




}
/// @nodoc
class __$CreateUserRequestDtoCopyWithImpl<$Res>
    implements _$CreateUserRequestDtoCopyWith<$Res> {
  __$CreateUserRequestDtoCopyWithImpl(this._self, this._then);

  final _CreateUserRequestDto _self;
  final $Res Function(_CreateUserRequestDto) _then;

/// Create a copy of CreateUserRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? email = null,Object? userName = null,Object? isAnonymous = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? encryptedEncryptionKey = null,Object? hmacKey = null,Object? gender = freezed,Object? birthYear = freezed,Object? profilePictureFilename = freezed,}) {
  return _then(_CreateUserRequestDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,isAnonymous: null == isAnonymous ? _self.isAnonymous : isAnonymous // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,encryptedEncryptionKey: null == encryptedEncryptionKey ? _self.encryptedEncryptionKey : encryptedEncryptionKey // ignore: cast_nullable_to_non_nullable
as String,hmacKey: null == hmacKey ? _self.hmacKey : hmacKey // ignore: cast_nullable_to_non_nullable
as String,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as OnboardingGender?,birthYear: freezed == birthYear ? _self.birthYear : birthYear // ignore: cast_nullable_to_non_nullable
as int?,profilePictureFilename: freezed == profilePictureFilename ? _self.profilePictureFilename : profilePictureFilename // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
