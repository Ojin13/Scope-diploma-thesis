part of 'tasks_bloc.dart';

enum TasksBlocStatus { loading, loaded, error }

@freezed
sealed class TasksBlocState with _$TasksBlocState {
  const factory TasksBlocState({
    required DateTime selectedDate,
    @Default([]) List<Task> allTasks,
    @Default({})
    Map<TimePeriodType, Map<String, List<Task>>> tasksForTimePeriod,
    @Default(TasksBlocStatus.loading) TasksBlocStatus blocStatus,
    @Default(TimePeriodType.day) TimePeriodType selectedTimePeriod,

    // last viewed date per period type, so dropping back to a smaller
    // period restores position when the containing period has not changed.
    @Default({}) Map<TimePeriodType, DateTime> lastViewedDates,
    @Default([]) List<JournalEntry> journalEntries,
    @Default([]) List<Goal> allGoals,
  }) = _TasksBlocState;
}
