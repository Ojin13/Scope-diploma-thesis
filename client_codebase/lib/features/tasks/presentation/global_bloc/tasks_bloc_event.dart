part of 'tasks_bloc.dart';

@freezed
sealed class TasksBlocEvent with _$TasksBlocEvent {
  const factory TasksBlocEvent.watchTasks() = _WatchTasksEvent;
  const factory TasksBlocEvent.watchTasksInTimePeriods() =
      _WatchTasksInTimePeriodsEvent;
  const factory TasksBlocEvent.watchJournalEntries() =
      _WatchJournalEntriesEvent;
  const factory TasksBlocEvent.watchGoals() = _WatchGoalsEvent;

  const factory TasksBlocEvent.triggerTaskCompletion(TaskCompletionDto dto) =
      _TriggerTaskCompletionEvent;

  const factory TasksBlocEvent.createTask(TaskCreationDto dto) =
      _CreateTaskEvent;

  const factory TasksBlocEvent.deleteTask(DeleteTaskDto dto) = _DeleteTaskEvent;

  const factory TasksBlocEvent.updateTask(TaskModificationDto dto) =
      _UpdateTaskEvent;

  const factory TasksBlocEvent.selectDate(DateTime date) = _SelectDateEvent;

  const factory TasksBlocEvent.changeTaskDeadline(ChangeTaskDeadlineDto dto) =
      _ChangeTaskDeadlineEvent;

  const factory TasksBlocEvent.changeParentTask(ChangeParentTaskDto dto) =
      _ChangeParentTaskEvent;

  const factory TasksBlocEvent.undoTaskDeletion(Task task) =
      _UndoTaskDeletionEvent;

  const factory TasksBlocEvent.switchTimePeriodWithSync(
    TimePeriodType newPeriodType,
    TimePeriodType previousPeriodType,
  ) = _SwitchTimePeriodWithSyncEvent;
}
