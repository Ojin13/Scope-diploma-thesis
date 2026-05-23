import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_bug_report_image_request_dto.freezed.dart';
part 'upload_bug_report_image_request_dto.g.dart';

@freezed
abstract class UploadBugReportImageRequestDto
    with _$UploadBugReportImageRequestDto {
  const factory UploadBugReportImageRequestDto({
    required String bugReportId,
    // MIME type of the image, e.g. image/jpeg or image/png.
    required String contentType,
  }) = _UploadBugReportImageRequestDto;

  factory UploadBugReportImageRequestDto.fromJson(
    Map<String, Object?> json,
  ) => _$UploadBugReportImageRequestDtoFromJson(json);
}
