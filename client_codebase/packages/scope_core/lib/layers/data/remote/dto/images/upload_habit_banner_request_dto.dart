import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_habit_banner_request_dto.freezed.dart';
part 'upload_habit_banner_request_dto.g.dart';

@freezed
abstract class UploadHabitBannerRequestDto with _$UploadHabitBannerRequestDto {
  const factory UploadHabitBannerRequestDto({
    required String habitId,
    // MIME type of the image, e.g. image/jpeg or image/png.
    required String contentType,
  }) = _UploadHabitBannerRequestDto;

  factory UploadHabitBannerRequestDto.fromJson(Map<String, Object?> json) =>
      _$UploadHabitBannerRequestDtoFromJson(json);
}
