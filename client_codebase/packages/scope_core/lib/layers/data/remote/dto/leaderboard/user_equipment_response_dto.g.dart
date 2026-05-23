// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_equipment_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserEquipmentResponseDto _$UserEquipmentResponseDtoFromJson(
  Map<String, dynamic> json,
) => _UserEquipmentResponseDto(
  id: json['id'] as String,
  userName: json['userName'] as String,
  expAmount: (json['expAmount'] as num).toInt(),
  avatarClass: $enumDecodeNullable(_$AvatarClassEnumMap, json['avatarClass']),
  profilePictureFilename: json['profilePictureFilename'] as String?,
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
  equippedItems:
      (json['equippedItems'] as List<dynamic>?)
          ?.map((e) => UserEquippedItemDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$UserEquipmentResponseDtoToJson(
  _UserEquipmentResponseDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'userName': instance.userName,
  'expAmount': instance.expAmount,
  'avatarClass': _$AvatarClassEnumMap[instance.avatarClass],
  'profilePictureFilename': instance.profilePictureFilename,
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
  'equippedItems': instance.equippedItems,
};

const _$AvatarClassEnumMap = {
  AvatarClass.knight: 'knight',
  AvatarClass.wizard: 'wizard',
  AvatarClass.archer: 'archer',
  AvatarClass.rogue: 'rogue',
};
