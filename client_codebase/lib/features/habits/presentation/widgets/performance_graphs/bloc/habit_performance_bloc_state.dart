part of 'habit_performance_bloc.dart';

enum HabitPerformanceBlocStatus { loading, loaded, error }

enum HabitPerformanceChartType { line, bar }

@freezed
sealed class HabitPerformanceBlocState with _$HabitPerformanceBlocState {
  const factory HabitPerformanceBlocState({
    @Default(HabitPerformanceBlocStatus.loading)
    HabitPerformanceBlocStatus blocStatus,
    @Default(TimePeriodType.week) TimePeriodType selectedPeriodType,
    @Default(HabitPerformanceChartType.line)
    HabitPerformanceChartType chartType,
    String? habitId,
    String? unitName,
    @Default(0) int pageIndexForWeek,
    @Default(0) int pageIndexForMonth,
    @Default(0) int pageIndexForYear,
    @Default(1.0) double sharedMaxYForWeek,
    @Default(1.0) double sharedMaxYForMonth,
    @Default(1.0) double sharedMaxYForYear,
    @Default({})
    Map<TimePeriodType, Map<int, List<HabitPerformanceChartPoint>>>
    pageDataCache,
    @Default(0.0) double totalCompletions,
    @Default(0.0) double averagePerDay,
    @Default('') String periodLabel,
  }) = _HabitPerformanceBlocState;

  const HabitPerformanceBlocState._();

  int get activePageIndex => switch (selectedPeriodType) {
    TimePeriodType.week => pageIndexForWeek,
    TimePeriodType.month => pageIndexForMonth,
    TimePeriodType.year => pageIndexForYear,
    TimePeriodType.day => 0,
  };

  double get activeSharedMaxY => switch (selectedPeriodType) {
    TimePeriodType.week => sharedMaxYForWeek,
    TimePeriodType.month => sharedMaxYForMonth,
    TimePeriodType.year => sharedMaxYForYear,
    TimePeriodType.day => 1.0,
  };

  List<HabitPerformanceChartPoint>? pageData(
    TimePeriodType periodType,
    int pageIndex,
  ) => pageDataCache[periodType]?[pageIndex];
}
