// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_key_transfer_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateKeyTransferResponseDto _$CreateKeyTransferResponseDtoFromJson(
  Map<String, dynamic> json,
) => _CreateKeyTransferResponseDto(
  token: json['token'] as String,
  expiresAt: DateTime.parse(json['expiresAt'] as String),
);

Map<String, dynamic> _$CreateKeyTransferResponseDtoToJson(
  _CreateKeyTransferResponseDto instance,
) => <String, dynamic>{
  'token': instance.token,
  'expiresAt': instance.expiresAt.toIso8601String(),
};
