// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reset_account_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ResetAccountResponseDto _$ResetAccountResponseDtoFromJson(
  Map<String, dynamic> json,
) => _ResetAccountResponseDto(
  success: json['success'] as bool,
  resetAtUtc: json['resetAtUtc'] == null
      ? null
      : DateTime.parse(json['resetAtUtc'] as String),
);

Map<String, dynamic> _$ResetAccountResponseDtoToJson(
  _ResetAccountResponseDto instance,
) => <String, dynamic>{
  'success': instance.success,
  'resetAtUtc': instance.resetAtUtc?.toIso8601String(),
};
