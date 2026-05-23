part of 'habit_completion_history_bloc.dart';

enum HabitCompletionHistoryBlocStatus { loading, loaded, error }

@freezed
sealed class HabitCompletionHistoryBlocState
    with _$HabitCompletionHistoryBlocState {
  const factory HabitCompletionHistoryBlocState({
    required DateTime selectedDateForMonth,
    required DateTime selectedDateForYear,
    @Default(HabitCompletionHistoryBlocStatus.loading)
    HabitCompletionHistoryBlocStatus blocStatus,
    @Default(TimePeriodType.month) TimePeriodType selectedPeriodType,
    @Default('') String periodLabel,
    @Default(true) bool canNavigatePrev,
    @Default(true) bool canNavigateNext,
    String? habitId,
    Habit? habit,
    @Default({}) Map<String, bool> completionMap,
  }) = _HabitCompletionHistoryBlocState;
}
