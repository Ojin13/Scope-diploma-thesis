import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_bug_report_image_response_dto.freezed.dart';
part 'upload_bug_report_image_response_dto.g.dart';

@freezed
abstract class UploadBugReportImageResponseDto
    with _$UploadBugReportImageResponseDto {
  const factory UploadBugReportImageResponseDto({
    // Use HTTP PUT with the Content-Type header.
    required String signedUrl,
    required String filename,
    required int maxFileSizeBytes,
  }) = _UploadBugReportImageResponseDto;

  factory UploadBugReportImageResponseDto.fromJson(
    Map<String, Object?> json,
  ) => _$UploadBugReportImageResponseDtoFromJson(json);
}
