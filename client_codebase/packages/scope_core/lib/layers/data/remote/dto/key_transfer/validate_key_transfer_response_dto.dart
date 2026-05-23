import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/domain/models/key_transfer/key_transfer_reason.dart';

part 'validate_key_transfer_response_dto.freezed.dart';
part 'validate_key_transfer_response_dto.g.dart';

@freezed
abstract class ValidateKeyTransferResponseDto
    with _$ValidateKeyTransferResponseDto {
  const factory ValidateKeyTransferResponseDto({
    required bool valid,
    // Null when valid is true.
    KeyTransferReason? reason,
    DateTime? expiresAt,
  }) = _ValidateKeyTransferResponseDto;

  factory ValidateKeyTransferResponseDto.fromJson(
    Map<String, Object?> json,
  ) => _$ValidateKeyTransferResponseDtoFromJson(json);
}
