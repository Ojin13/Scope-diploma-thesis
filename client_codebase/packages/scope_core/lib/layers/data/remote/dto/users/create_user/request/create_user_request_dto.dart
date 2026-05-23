import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/domain/models/onboarding/onboarding_enums.dart';

part 'create_user_request_dto.freezed.dart';
part 'create_user_request_dto.g.dart';

@freezed
abstract class CreateUserRequestDto with _$CreateUserRequestDto {
  const factory CreateUserRequestDto({
    required String id,
    required String email,
    required String userName,
    required bool isAnonymous,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    required String encryptedEncryptionKey,
    required String hmacKey,
    OnboardingGender? gender,
    int? birthYear,
    String? profilePictureFilename,
  }) = _CreateUserRequestDto;

  factory CreateUserRequestDto.fromJson(Map<String, Object?> json) =>
      _$CreateUserRequestDtoFromJson(json);
}
