import 'package:freezed_annotation/freezed_annotation.dart';

part 'submit_bug_report_request_dto.freezed.dart';
part 'submit_bug_report_request_dto.g.dart';

@freezed
abstract class SubmitBugReportRequestDto with _$SubmitBugReportRequestDto {
  const factory SubmitBugReportRequestDto({
    required String bugReportId,
    required String contactEmail,
    required String description,
    required String logContent,
    required String appVersion,
    required String platform,
    required String osVersion,
    required String deviceModel,
    @Default([]) List<String> screenshotFilenames,
  }) = _SubmitBugReportRequestDto;

  factory SubmitBugReportRequestDto.fromJson(Map<String, Object?> json) =>
      _$SubmitBugReportRequestDtoFromJson(json);
}
