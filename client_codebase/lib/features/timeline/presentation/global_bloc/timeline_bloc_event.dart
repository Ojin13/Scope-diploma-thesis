part of 'timeline_bloc.dart';

@freezed
sealed class TimelineBlocEvent with _$TimelineBlocEvent {
  const factory TimelineBlocEvent.setCurrentDate(DateTime date) =
      _SetCurrentDateEvent;

  const factory TimelineBlocEvent.setCurrentFocusDate(DateTime date) =
      _SetCurrentFocusDateEvent;
  const factory TimelineBlocEvent.setTimelineMode(TimelineMode mode) =
      _SetTimelineModeEvent;

  const factory TimelineBlocEvent.watchTimelineData() = _WatchTimelineDataEvent;
}
