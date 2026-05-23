part of 'bug_report_bloc.dart';

@freezed
sealed class BugReportBlocEvent with _$BugReportBlocEvent {
  const factory BugReportBlocEvent.addScreenshot({
    required Uint8List imageData,
    required String contentType,
  }) = _AddScreenshot;

  const factory BugReportBlocEvent.removeScreenshot({
    required int index,
  }) = _RemoveScreenshot;

  const factory BugReportBlocEvent.submitBugReport({
    required BugReportSubmitDto dto,
  }) = _SubmitBugReport;
}
