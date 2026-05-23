// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_user_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateUserRequestDto _$CreateUserRequestDtoFromJson(
  Map<String, dynamic> json,
) => _CreateUserRequestDto(
  id: json['id'] as String,
  email: json['email'] as String,
  userName: json['userName'] as String,
  isAnonymous: json['isAnonymous'] as bool,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isDeleted: json['isDeleted'] as bool,
  encryptedEncryptionKey: json['encryptedEncryptionKey'] as String,
  hmacKey: json['hmacKey'] as String,
  gender: $enumDecodeNullable(_$OnboardingGenderEnumMap, json['gender']),
  birthYear: (json['birthYear'] as num?)?.toInt(),
  profilePictureFilename: json['profilePictureFilename'] as String?,
);

Map<String, dynamic> _$CreateUserRequestDtoToJson(
  _CreateUserRequestDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'userName': instance.userName,
  'isAnonymous': instance.isAnonymous,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'isDeleted': instance.isDeleted,
  'encryptedEncryptionKey': instance.encryptedEncryptionKey,
  'hmacKey': instance.hmacKey,
  'gender': _$OnboardingGenderEnumMap[instance.gender],
  'birthYear': instance.birthYear,
  'profilePictureFilename': instance.profilePictureFilename,
};

const _$OnboardingGenderEnumMap = {
  OnboardingGender.male: 'male',
  OnboardingGender.female: 'female',
  OnboardingGender.other: 'other',
};
