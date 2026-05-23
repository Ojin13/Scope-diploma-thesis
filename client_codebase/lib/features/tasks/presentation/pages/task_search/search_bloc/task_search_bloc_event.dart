part of 'task_search_bloc.dart';

@freezed
sealed class TaskSearchBlocEvent with _$TaskSearchBlocEvent {
  const factory TaskSearchBlocEvent.watchTasks() = _WatchTasksEvent;

  const factory TaskSearchBlocEvent.updateSearchQuery(String query) =
      _UpdateSearchQueryEvent;

  const factory TaskSearchBlocEvent.updatePriorityFilter(
    TaskPriorityType? priority,
  ) = _UpdatePriorityFilterEvent;

  const factory TaskSearchBlocEvent.updateCompletionFilter(
    TaskCompletionFilter filter,
  ) = _UpdateCompletionFilterEvent;

  const factory TaskSearchBlocEvent.updateDifficultyFilter(int? difficulty) =
      _UpdateDifficultyFilterEvent;

  const factory TaskSearchBlocEvent.changeSortField(TaskSortField sortField) =
      _ChangeSortFieldEvent;

  const factory TaskSearchBlocEvent.updateTimePeriodFilter(
    TimePeriodType? timePeriodType,
  ) = _UpdateTimePeriodFilterEvent;

  const factory TaskSearchBlocEvent.selectTask(String? taskId) =
      _SelectTaskEvent;

  const factory TaskSearchBlocEvent.setCustomFilter(
    TaskFilterPredicate? filter,
  ) = _SetCustomFilterEvent;
}
