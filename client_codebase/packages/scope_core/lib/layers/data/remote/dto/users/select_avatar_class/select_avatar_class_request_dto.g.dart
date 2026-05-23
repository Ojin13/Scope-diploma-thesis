// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'select_avatar_class_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SelectAvatarClassRequestDto _$SelectAvatarClassRequestDtoFromJson(
  Map<String, dynamic> json,
) => _SelectAvatarClassRequestDto(
  avatarClass: $enumDecode(_$AvatarClassEnumMap, json['avatarClass']),
  armor: (json['armor'] as num).toInt(),
  strength: (json['strength'] as num).toInt(),
  intelligence: (json['intelligence'] as num).toInt(),
  speed: (json['speed'] as num).toInt(),
  luck: (json['luck'] as num).toInt(),
  vitality: (json['vitality'] as num).toInt(),
);

Map<String, dynamic> _$SelectAvatarClassRequestDtoToJson(
  _SelectAvatarClassRequestDto instance,
) => <String, dynamic>{
  'avatarClass': _$AvatarClassEnumMap[instance.avatarClass]!,
  'armor': instance.armor,
  'strength': instance.strength,
  'intelligence': instance.intelligence,
  'speed': instance.speed,
  'luck': instance.luck,
  'vitality': instance.vitality,
};

const _$AvatarClassEnumMap = {
  AvatarClass.knight: 'knight',
  AvatarClass.wizard: 'wizard',
  AvatarClass.archer: 'archer',
  AvatarClass.rogue: 'rogue',
};
