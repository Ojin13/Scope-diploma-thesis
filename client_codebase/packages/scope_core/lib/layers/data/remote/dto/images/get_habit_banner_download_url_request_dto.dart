import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_habit_banner_download_url_request_dto.freezed.dart';
part 'get_habit_banner_download_url_request_dto.g.dart';

// Server builds the full GCS path from habitId plus filename.
@freezed
abstract class GetHabitBannerDownloadUrlRequestDto
    with _$GetHabitBannerDownloadUrlRequestDto {
  const factory GetHabitBannerDownloadUrlRequestDto({
    required String habitId,
    required String filename,
  }) = _GetHabitBannerDownloadUrlRequestDto;

  factory GetHabitBannerDownloadUrlRequestDto.fromJson(
    Map<String, Object?> json,
  ) => _$GetHabitBannerDownloadUrlRequestDtoFromJson(json);
}
