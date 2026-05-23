part of 'habit_log_list_bloc.dart';

@freezed
sealed class HabitLogListBlocEvent with _$HabitLogListBlocEvent {
  const factory HabitLogListBlocEvent.watchHabit(String habitId) =
      _WatchHabitEvent;
  const factory HabitLogListBlocEvent.deleteLog(String logId) = _DeleteLogEvent;
  const factory HabitLogListBlocEvent.undoLogDeletion(
    String logId, {
    required bool isBadHabit,
  }) = _UndoLogDeletionEvent;
  const factory HabitLogListBlocEvent.changeSortOrder(LogSortOrder sortOrder) =
      _ChangeSortOrderEvent;
  const factory HabitLogListBlocEvent.updateSearchQuery(String query) =
      _UpdateSearchQueryEvent;
  const factory HabitLogListBlocEvent.resetHabit(Habit habit) =
      _ResetHabitEvent;
}
