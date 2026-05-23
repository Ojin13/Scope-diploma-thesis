// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leaderboard_entry_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LeaderboardEntryDto _$LeaderboardEntryDtoFromJson(Map<String, dynamic> json) =>
    _LeaderboardEntryDto(
      id: json['id'] as String,
      userName: json['userName'] as String,
      rank: (json['rank'] as num).toInt(),
      expAmount: (json['expAmount'] as num).toInt(),
      level: (json['level'] as num).toInt(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      avatarClass: $enumDecodeNullable(
        _$AvatarClassEnumMap,
        json['avatarClass'],
      ),
      profilePictureFilename: json['profilePictureFilename'] as String?,
      armor: (json['armor'] as num?)?.toInt() ?? 0,
      strength: (json['strength'] as num?)?.toInt() ?? 0,
      intelligence: (json['intelligence'] as num?)?.toInt() ?? 0,
      speed: (json['speed'] as num?)?.toInt() ?? 0,
      luck: (json['luck'] as num?)?.toInt() ?? 0,
      vitality: (json['vitality'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$LeaderboardEntryDtoToJson(
  _LeaderboardEntryDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'userName': instance.userName,
  'rank': instance.rank,
  'expAmount': instance.expAmount,
  'level': instance.level,
  'createdAt': instance.createdAt.toIso8601String(),
  'avatarClass': _$AvatarClassEnumMap[instance.avatarClass],
  'profilePictureFilename': instance.profilePictureFilename,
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
