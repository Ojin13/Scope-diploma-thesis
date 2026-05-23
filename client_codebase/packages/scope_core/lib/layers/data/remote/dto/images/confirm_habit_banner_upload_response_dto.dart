import 'package:freezed_annotation/freezed_annotation.dart';

part 'confirm_habit_banner_upload_response_dto.freezed.dart';
part 'confirm_habit_banner_upload_response_dto.g.dart';

@freezed
abstract class ConfirmHabitBannerUploadResponseDto
    with _$ConfirmHabitBannerUploadResponseDto {
  const factory ConfirmHabitBannerUploadResponseDto({
    required bool success,
    required String filename,
  }) = _ConfirmHabitBannerUploadResponseDto;

  factory ConfirmHabitBannerUploadResponseDto.fromJson(
    Map<String, Object?> json,
  ) => _$ConfirmHabitBannerUploadResponseDtoFromJson(json);
}
