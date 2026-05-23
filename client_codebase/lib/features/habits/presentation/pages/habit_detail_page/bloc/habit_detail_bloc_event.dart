part of 'habit_detail_bloc.dart';

@freezed
sealed class HabitDetailBlocEvent with _$HabitDetailBlocEvent {
  const factory HabitDetailBlocEvent.watchHabit(String habitId) =
      _WatchHabitEvent;
  const factory HabitDetailBlocEvent.setSelectedDate(
    DateTime newDate,
    String habitId,
  ) = _SetSelectedDateEvent;

  const factory HabitDetailBlocEvent.navigateToNextActiveDay(String habitId) =
      _NavigateToNextActiveDayEvent;

  const factory HabitDetailBlocEvent.navigateToPreviousActiveDay(
    String habitId,
  ) = _NavigateToPreviousActiveDayEvent;

  const factory HabitDetailBlocEvent.calculateTotalCompletions(String habitId) =
      _CalculateTotalCompletionsEvent;

  const factory HabitDetailBlocEvent.calculateCurrentStreak(
    HabitWithStatus habitWithStatus,
  ) = _CalculateCurrentStreakEvent;

  const factory HabitDetailBlocEvent.calculateLongestStreak(
    HabitWithStatus habitWithStatus,
  ) = _CalculateLongestStreakEvent;
}
