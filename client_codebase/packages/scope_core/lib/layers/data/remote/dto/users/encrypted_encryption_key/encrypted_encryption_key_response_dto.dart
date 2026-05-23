import 'package:freezed_annotation/freezed_annotation.dart';

part 'encrypted_encryption_key_response_dto.freezed.dart';
part 'encrypted_encryption_key_response_dto.g.dart';

@freezed
abstract class EncryptedEncryptionKeyResponseDto
    with _$EncryptedEncryptionKeyResponseDto {
  const factory EncryptedEncryptionKeyResponseDto({
    required String encryptedEncryptionKey,
  }) = _EncryptedEncryptionKeyResponseDto;

  factory EncryptedEncryptionKeyResponseDto.fromJson(
    Map<String, dynamic> json,
  ) => _$EncryptedEncryptionKeyResponseDtoFromJson(json);
}
