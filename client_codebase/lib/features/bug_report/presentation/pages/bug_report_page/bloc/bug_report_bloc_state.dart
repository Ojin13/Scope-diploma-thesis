part of 'bug_report_bloc.dart';

enum BugReportStatus { initial, submitting, success, error }

@freezed
sealed class BugReportBlocState with _$BugReportBlocState {
  const factory BugReportBlocState({
    @Default(BugReportStatus.initial) BugReportStatus status,
    @Default([]) List<PickedImageResult> screenshots,
    String? reportId,
  }) = _BugReportBlocState;
}
