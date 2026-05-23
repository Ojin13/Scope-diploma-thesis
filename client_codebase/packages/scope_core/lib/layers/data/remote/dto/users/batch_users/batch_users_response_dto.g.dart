// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'batch_users_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BatchUserDto _$BatchUserDtoFromJson(Map<String, dynamic> json) =>
    _BatchUserDto(
      id: json['id'] as String,
      userName: json['userName'] as String,
      expAmount: (json['expAmount'] as num?)?.toInt() ?? 0,
      avatarClass: $enumDecodeNullable(
        _$AvatarClassEnumMap,
        json['avatarClass'],
      ),
      profilePictureFilename: json['profilePictureFilename'] as String?,
    );

Map<String, dynamic> _$BatchUserDtoToJson(_BatchUserDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userName': instance.userName,
      'expAmount': instance.expAmount,
      'avatarClass': _$AvatarClassEnumMap[instance.avatarClass],
      'profilePictureFilename': instance.profilePictureFilename,
    };

const _$AvatarClassEnumMap = {
  AvatarClass.knight: 'knight',
  AvatarClass.wizard: 'wizard',
  AvatarClass.archer: 'archer',
  AvatarClass.rogue: 'rogue',
};

_BatchUsersResponseDto _$BatchUsersResponseDtoFromJson(
  Map<String, dynamic> json,
) => _BatchUsersResponseDto(
  users: (json['users'] as List<dynamic>)
      .map((e) => BatchUserDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$BatchUsersResponseDtoToJson(
  _BatchUsersResponseDto instance,
) => <String, dynamic>{'users': instance.users};
