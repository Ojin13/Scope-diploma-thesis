import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_habit_banner_response_dto.freezed.dart';
part 'upload_habit_banner_response_dto.g.dart';

@freezed
abstract class UploadHabitBannerResponseDto
    with _$UploadHabitBannerResponseDto {
  const factory UploadHabitBannerResponseDto({
    // Use HTTP PUT with the Content-Type header.
    required String signedUrl,
    required String filename,
    required DateTime expiresAt,
    required int maxFileSizeBytes,
  }) = _UploadHabitBannerResponseDto;

  factory UploadHabitBannerResponseDto.fromJson(Map<String, Object?> json) =>
      _$UploadHabitBannerResponseDtoFromJson(json);
}
