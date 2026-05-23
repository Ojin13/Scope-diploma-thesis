import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_profile_picture_response_dto.freezed.dart';
part 'upload_profile_picture_response_dto.g.dart';

@freezed
abstract class UploadProfilePictureResponseDto
    with _$UploadProfilePictureResponseDto {
  const factory UploadProfilePictureResponseDto({
    // Use HTTP PUT with the Content-Type header.
    required String signedUrl,
    required String filename,
    required DateTime expiresAt,
    required int maxFileSizeBytes,
  }) = _UploadProfilePictureResponseDto;

  factory UploadProfilePictureResponseDto.fromJson(Map<String, Object?> json) =>
      _$UploadProfilePictureResponseDtoFromJson(json);
}
