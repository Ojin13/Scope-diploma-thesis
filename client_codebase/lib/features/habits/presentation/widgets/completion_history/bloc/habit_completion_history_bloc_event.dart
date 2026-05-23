part of 'habit_completion_history_bloc.dart';

@freezed
sealed class HabitCompletionHistoryBlocEvent
    with _$HabitCompletionHistoryBlocEvent {
  const factory HabitCompletionHistoryBlocEvent.initialize(String habitId) =
      _InitializeEvent;
  const factory HabitCompletionHistoryBlocEvent.changePeriodType(
    TimePeriodType periodType,
  ) = _ChangePeriodTypeEvent;
  const factory HabitCompletionHistoryBlocEvent.navigateToPrevious() =
      _NavigateToPreviousEvent;
  const factory HabitCompletionHistoryBlocEvent.navigateToNext() =
      _NavigateToNextEvent;
}
