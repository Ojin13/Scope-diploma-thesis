// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserDto _$UserDtoFromJson(Map<String, dynamic> json) => _UserDto(
  id: json['id'] as String,
  userName: json['userName'] as String,
  email: json['email'] as String,
  isAnonymous: json['isAnonymous'] as bool,
  isDeleted: json['isDeleted'] as bool,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  goldAmount: (json['goldAmount'] as num?)?.toInt() ?? 0,
  expAmount: (json['expAmount'] as num?)?.toInt() ?? 0,
  silverAmount: (json['silverAmount'] as num?)?.toInt() ?? 0,
  armor: (json['armor'] as num?)?.toInt() ?? 0,
  strength: (json['strength'] as num?)?.toInt() ?? 0,
  intelligence: (json['intelligence'] as num?)?.toInt() ?? 0,
  speed: (json['speed'] as num?)?.toInt() ?? 0,
  luck: (json['luck'] as num?)?.toInt() ?? 0,
  vitality: (json['vitality'] as num?)?.toInt() ?? 0,
  realLifeStrength: (json['realLifeStrength'] as num?)?.toInt() ?? 50,
  realLifeIntelligence: (json['realLifeIntelligence'] as num?)?.toInt() ?? 50,
  realLifeSocial: (json['realLifeSocial'] as num?)?.toInt() ?? 50,
  realLifeVitality: (json['realLifeVitality'] as num?)?.toInt() ?? 50,
  realLifeClarity: (json['realLifeClarity'] as num?)?.toInt() ?? 50,
  realLifeCharisma: (json['realLifeCharisma'] as num?)?.toInt() ?? 50,
  realLifeWillpower: (json['realLifeWillpower'] as num?)?.toInt() ?? 50,
  hasCompletedChecklist: json['hasCompletedChecklist'] as bool? ?? false,
  avatarClass: $enumDecodeNullable(_$AvatarClassEnumMap, json['avatarClass']),
  gender: $enumDecodeNullable(_$OnboardingGenderEnumMap, json['gender']),
  birthYear: (json['birthYear'] as num?)?.toInt(),
  profilePictureFilename: json['profilePictureFilename'] as String?,
);

Map<String, dynamic> _$UserDtoToJson(_UserDto instance) => <String, dynamic>{
  'id': instance.id,
  'userName': instance.userName,
  'email': instance.email,
  'isAnonymous': instance.isAnonymous,
  'isDeleted': instance.isDeleted,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'goldAmount': instance.goldAmount,
  'expAmount': instance.expAmount,
  'silverAmount': instance.silverAmount,
  'armor': instance.armor,
  'strength': instance.strength,
  'intelligence': instance.intelligence,
  'speed': instance.speed,
  'luck': instance.luck,
  'vitality': instance.vitality,
  'realLifeStrength': instance.realLifeStrength,
  'realLifeIntelligence': instance.realLifeIntelligence,
  'realLifeSocial': instance.realLifeSocial,
  'realLifeVitality': instance.realLifeVitality,
  'realLifeClarity': instance.realLifeClarity,
  'realLifeCharisma': instance.realLifeCharisma,
  'realLifeWillpower': instance.realLifeWillpower,
  'hasCompletedChecklist': instance.hasCompletedChecklist,
  'avatarClass': _$AvatarClassEnumMap[instance.avatarClass],
  'gender': _$OnboardingGenderEnumMap[instance.gender],
  'birthYear': instance.birthYear,
  'profilePictureFilename': instance.profilePictureFilename,
};

const _$AvatarClassEnumMap = {
  AvatarClass.knight: 'knight',
  AvatarClass.wizard: 'wizard',
  AvatarClass.archer: 'archer',
  AvatarClass.rogue: 'rogue',
};

const _$OnboardingGenderEnumMap = {
  OnboardingGender.male: 'male',
  OnboardingGender.female: 'female',
  OnboardingGender.other: 'other',
};
