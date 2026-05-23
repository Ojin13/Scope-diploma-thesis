import 'package:freezed_annotation/freezed_annotation.dart';

part 'submit_bug_report_response_dto.freezed.dart';
part 'submit_bug_report_response_dto.g.dart';

@freezed
abstract class SubmitBugReportResponseDto with _$SubmitBugReportResponseDto {
  const factory SubmitBugReportResponseDto({
    required String bugReportId,
  }) = _SubmitBugReportResponseDto;

  factory SubmitBugReportResponseDto.fromJson(Map<String, Object?> json) =>
      _$SubmitBugReportResponseDtoFromJson(json);
}
