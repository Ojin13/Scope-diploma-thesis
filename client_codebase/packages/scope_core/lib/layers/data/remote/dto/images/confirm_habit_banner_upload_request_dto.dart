import 'package:freezed_annotation/freezed_annotation.dart';

part 'confirm_habit_banner_upload_request_dto.freezed.dart';
part 'confirm_habit_banner_upload_request_dto.g.dart';

@freezed
abstract class ConfirmHabitBannerUploadRequestDto
    with _$ConfirmHabitBannerUploadRequestDto {
  const factory ConfirmHabitBannerUploadRequestDto({
    required String premadeHabitId,
    required String filename,
  }) = _ConfirmHabitBannerUploadRequestDto;

  factory ConfirmHabitBannerUploadRequestDto.fromJson(
    Map<String, Object?> json,
  ) => _$ConfirmHabitBannerUploadRequestDtoFromJson(json);
}
