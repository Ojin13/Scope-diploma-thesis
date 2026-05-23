import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_key_transfer_response_dto.freezed.dart';
part 'create_key_transfer_response_dto.g.dart';

@freezed
abstract class CreateKeyTransferResponseDto
    with _$CreateKeyTransferResponseDto {
  const factory CreateKeyTransferResponseDto({
    required String token,
    required DateTime expiresAt,
  }) = _CreateKeyTransferResponseDto;

  factory CreateKeyTransferResponseDto.fromJson(
    Map<String, Object?> json,
  ) => _$CreateKeyTransferResponseDtoFromJson(json);
}
