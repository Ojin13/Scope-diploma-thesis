import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/repository/task_goal_connector_repository.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/repository/task_repository.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class UndoTaskDeletionUsecase implements UseCase<void, Task> {
  UndoTaskDeletionUsecase(
    this._taskRepository,
    this._taskGoalConnectorRepository,
    this._unitOfWork,
  );
  final TaskRepository _taskRepository;
  final TaskGoalConnectorRepository _taskGoalConnectorRepository;
  final UnitOfWork _unitOfWork;

  @override
  Future<Result<void>> call(Task task) async {
    LoggerService.logDebug(
      'UndoTaskDeletionUsecase: restoring task taskId=${task.id} '
      'subtaskCount=${task.subTasks.length}',
    );
    try {
      return await _unitOfWork.transaction(() async {
        // Read operationId before restore (restore clears it)
        final opIdResult = await _taskRepository.getOperationId(task.id);
        String? operationId;
        if (opIdResult is Success<String?>) {
          operationId = opIdResult.value;
        }

        final restoreResult = await _taskRepository.restoreWithSubtasks(task);
        if (restoreResult is Failure) {
          throw Exception('Failed to restore task with subtasks');
        }

        // Restore task-goal connectors that were deleted in the same operation
        if (operationId != null) {
          final connectorResult = await _taskGoalConnectorRepository
              .restoreByOperationId(operationId);
          if (connectorResult is Failure) {
            throw Exception('Failed to restore task-goal connections');
          }
        }

        return restoreResult;
      });
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to restore task';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
