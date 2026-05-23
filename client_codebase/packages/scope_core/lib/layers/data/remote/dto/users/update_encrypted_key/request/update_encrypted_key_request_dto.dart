import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_encrypted_key_request_dto.freezed.dart';
part 'update_encrypted_key_request_dto.g.dart';

@freezed
abstract class UpdateEncryptedKeyRequestDto
    with _$UpdateEncryptedKeyRequestDto {
  const factory UpdateEncryptedKeyRequestDto({
    required String encryptedEncryptionKey,
  }) = _UpdateEncryptedKeyRequestDto;

  factory UpdateEncryptedKeyRequestDto.fromJson(Map<String, Object?> json) =>
      _$UpdateEncryptedKeyRequestDtoFromJson(json);
}
