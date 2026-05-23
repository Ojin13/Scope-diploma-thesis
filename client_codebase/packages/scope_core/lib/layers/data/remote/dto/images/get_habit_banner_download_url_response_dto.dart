import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_habit_banner_download_url_response_dto.freezed.dart';
part 'get_habit_banner_download_url_response_dto.g.dart';

@freezed
abstract class GetHabitBannerDownloadUrlResponseDto
    with _$GetHabitBannerDownloadUrlResponseDto {
  const factory GetHabitBannerDownloadUrlResponseDto({
    required String signedUrl,
    required DateTime expiresAt,
  }) = _GetHabitBannerDownloadUrlResponseDto;

  factory GetHabitBannerDownloadUrlResponseDto.fromJson(
    Map<String, Object?> json,
  ) => _$GetHabitBannerDownloadUrlResponseDtoFromJson(json);
}
