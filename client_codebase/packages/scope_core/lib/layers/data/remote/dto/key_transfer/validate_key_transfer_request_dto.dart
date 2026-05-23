import 'package:freezed_annotation/freezed_annotation.dart';

part 'validate_key_transfer_request_dto.freezed.dart';
part 'validate_key_transfer_request_dto.g.dart';

@freezed
abstract class ValidateKeyTransferRequestDto
    with _$ValidateKeyTransferRequestDto {
  const factory ValidateKeyTransferRequestDto({
    required String token,
  }) = _ValidateKeyTransferRequestDto;

  factory ValidateKeyTransferRequestDto.fromJson(
    Map<String, Object?> json,
  ) => _$ValidateKeyTransferRequestDtoFromJson(json);
}
