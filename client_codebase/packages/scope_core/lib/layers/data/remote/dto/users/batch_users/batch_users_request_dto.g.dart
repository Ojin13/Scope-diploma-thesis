// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'batch_users_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BatchUsersRequestDto _$BatchUsersRequestDtoFromJson(
  Map<String, dynamic> json,
) => _BatchUsersRequestDto(
  userIds: (json['userIds'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$BatchUsersRequestDtoToJson(
  _BatchUsersRequestDto instance,
) => <String, dynamic>{'userIds': instance.userIds};
