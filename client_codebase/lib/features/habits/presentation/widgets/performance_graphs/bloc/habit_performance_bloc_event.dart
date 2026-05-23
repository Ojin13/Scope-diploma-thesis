part of 'habit_performance_bloc.dart';

@freezed
sealed class HabitPerformanceBlocEvent with _$HabitPerformanceBlocEvent {
  const factory HabitPerformanceBlocEvent.initialize(String habitId) =
      _InitializeEvent;
  const factory HabitPerformanceBlocEvent.changePeriodType(
    TimePeriodType periodType,
  ) = _ChangePeriodTypeEvent;
  const factory HabitPerformanceBlocEvent.changeChartType(
    HabitPerformanceChartType chartType,
  ) = _ChangeChartTypeEvent;
  const factory HabitPerformanceBlocEvent.pageChanged({
    required TimePeriodType periodType,
    required int pageIndex,
  }) = _PageChangedEvent;
  const factory HabitPerformanceBlocEvent.ensurePageLoaded({
    required TimePeriodType periodType,
    required int pageIndex,
  }) = _EnsurePageLoadedEvent;
}
