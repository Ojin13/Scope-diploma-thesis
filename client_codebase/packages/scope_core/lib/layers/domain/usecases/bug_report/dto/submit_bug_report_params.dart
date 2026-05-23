import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/domain/usecases/bug_report/dto/bug_report_screenshot.dart';

part 'submit_bug_report_params.freezed.dart';

@freezed
sealed class SubmitBugReportParams with _$SubmitBugReportParams {
  const factory SubmitBugReportParams({
    required String contactEmail,
    required String description,
    required String appVersion,
    required String platform,
    required String osVersion,
    required String deviceModel,
    @Default([]) List<BugReportScreenshot> screenshots,
  }) = _SubmitBugReportParams;
}
