// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'validate_key_transfer_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ValidateKeyTransferResponseDto _$ValidateKeyTransferResponseDtoFromJson(
  Map<String, dynamic> json,
) => _ValidateKeyTransferResponseDto(
  valid: json['valid'] as bool,
  reason: $enumDecodeNullable(_$KeyTransferReasonEnumMap, json['reason']),
  expiresAt: json['expiresAt'] == null
      ? null
      : DateTime.parse(json['expiresAt'] as String),
);

Map<String, dynamic> _$ValidateKeyTransferResponseDtoToJson(
  _ValidateKeyTransferResponseDto instance,
) => <String, dynamic>{
  'valid': instance.valid,
  'reason': _$KeyTransferReasonEnumMap[instance.reason],
  'expiresAt': instance.expiresAt?.toIso8601String(),
};

const _$KeyTransferReasonEnumMap = {
  KeyTransferReason.expired: 'expired',
  KeyTransferReason.used: 'used',
  KeyTransferReason.notFound: 'notFound',
};
