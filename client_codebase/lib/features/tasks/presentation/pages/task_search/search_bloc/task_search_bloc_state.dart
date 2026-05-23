part of 'task_search_bloc.dart';

enum TaskSearchBlocStatus { loading, loaded, error }

@freezed
sealed class TaskSearchBlocState with _$TaskSearchBlocState {
  const factory TaskSearchBlocState({
    @Default(TaskSearchBlocStatus.loading) TaskSearchBlocStatus blocStatus,
    @Default([]) List<Task> allTasks,
    @Default([]) List<Task> filteredTasks,
    @Default('') String searchQuery,
    TaskPriorityType? priorityFilter,
    @Default(TaskCompletionFilter.all) TaskCompletionFilter completionFilter,
    int? difficultyFilter,
    @Default(TaskSortField.deadline) TaskSortField sortField,
    TimePeriodType? timePeriodFilter,
    String? selectedTaskId,
    // extra predicate, useful for hiding descendants when picking a parent
    @Default(null) TaskFilterPredicate? customFilter,
  }) = _TaskSearchBlocState;
}
