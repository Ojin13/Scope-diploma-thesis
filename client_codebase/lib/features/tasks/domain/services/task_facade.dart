import 'package:injectable/injectable.dart';
import 'package:scope/features/tasks/domain/usecases/change_parent_task_usecase.dart';
import 'package:scope/features/tasks/domain/usecases/change_task_deadline_usecase.dart';
import 'package:scope/features/tasks/domain/usecases/crud/create_task_usecase.dart';
import 'package:scope/features/tasks/domain/usecases/crud/delete_task_usecase.dart';
import 'package:scope/features/tasks/domain/usecases/crud/get_all_tasks_usecase.dart';
import 'package:scope/features/tasks/domain/usecases/crud/undo_task_deletion_usecase.dart';
import 'package:scope/features/tasks/domain/usecases/crud/update_task_usecase.dart';
import 'package:scope/features/tasks/domain/usecases/get_tasks_for_journal_suggestion_usecase.dart';
import 'package:scope/features/tasks/domain/usecases/get_tasks_in_time_period_usecase.dart';
import 'package:scope/features/tasks/domain/usecases/trigger_task_completion_usecase.dart';

@injectable
class TaskFacade {
  TaskFacade(
    this.createTaskUsecase,
    this.updateTaskUsecase,
    this.deleteTaskUsecase,
    this.getAllTasksUsecase,
    this.completeTaskUseCase,
    this.getTasksInTimePeriodUsecase,
    this.getTasksForJournalSuggestionUsecase,
    this.changeTaskDeadlineUsecase,
    this.changeParentTaskUsecase,
    this.undoTaskDeletionUsecase,
  );
  final CreateTaskUsecase createTaskUsecase;
  final UpdateTaskUsecase updateTaskUsecase;
  final DeleteTaskUsecase deleteTaskUsecase;
  final GetAllTasksUsecase getAllTasksUsecase;
  final TriggerTaskCompletionUsecase completeTaskUseCase;
  final GetTasksInTimePeriodUsecase getTasksInTimePeriodUsecase;
  final GetTasksForJournalSuggestionUsecase getTasksForJournalSuggestionUsecase;
  final ChangeTaskDeadlineUsecase changeTaskDeadlineUsecase;
  final ChangeParentTaskUsecase changeParentTaskUsecase;
  final UndoTaskDeletionUsecase undoTaskDeletionUsecase;
}
