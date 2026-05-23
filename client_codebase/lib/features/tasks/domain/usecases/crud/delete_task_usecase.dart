import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/repository/task_goal_connector_repository.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/repository/task_repository.dart';
import 'package:scope/features/tasks/domain/usecases/dto/delete_task_dto.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class DeleteTaskUsecase implements UseCase<void, DeleteTaskDto> {
  DeleteTaskUsecase(
    this._taskRepository,
    this._taskGoalConnectorRepository,
    this._unitOfWork,
    this._analyticsService,
  );
  final TaskRepository _taskRepository;
  final TaskGoalConnectorRepository _taskGoalConnectorRepository;
  final UnitOfWork _unitOfWork;
  final AnalyticsService _analyticsService;

  @override
  Future<Result<void>> call(DeleteTaskDto dto) async {
    LoggerService.logDebug(
      'DeleteTaskUsecase: deleting task taskId=${dto.task.id} '
      'deleteSubtasks=${dto.deleteSubtasks} '
      'subtaskCount=${dto.task.subTasks.length}',
    );
    try {
      return await _unitOfWork.transaction(() async {
        final operationId = createUuid();

        if (dto.deleteSubtasks) {
          // Delete task and all its subtasks
          final result = await _taskRepository.deleteWithSubtasks(
            dto.task,
            operationId: operationId,
          );
          if (result is Failure) {
            // Trigger a rollback by throwing an exception
            throw Exception('Failed to delete task and its subtasks');
          }

          // Delete task-goal connector for the main task
          final connectorResult = await _taskGoalConnectorRepository
              .removeAllByTaskId(dto.task.id, operationId: operationId);
          if (connectorResult is Failure) {
            throw Exception('Failed to remove task-goal connections');
          }

          // Delete task-goal connectors for all descendants (recursive)
          final descendantIds = dto.task.getAllDescendantIds();
          for (final descendantId in descendantIds) {
            final subConnectorResult = await _taskGoalConnectorRepository
                .removeAllByTaskId(descendantId, operationId: operationId);
            if (subConnectorResult is Failure) {
              throw Exception('Failed to remove subtask-goal connections');
            }
          }

          // Log analytics event
          unawaited(
            _analyticsService.logEvent(
              const AnalyticsEvent.taskDeleted(),
            ),
          );

          return result;
        } else {
          // Unlink subtasks first, then delete the task
          final unlinkResult = await _taskRepository.unlinkSubtasks(dto.task);
          if (unlinkResult is Failure) {
            // Trigger a rollback by throwing an exception
            throw Exception('Failed to unlink subtasks');
          }

          // Delete the task itself
          final deleteResult = await _taskRepository.delete(
            dto.task.id,
            operationId: operationId,
          );
          if (deleteResult is Failure) {
            // Trigger a rollback by throwing an exception
            throw Exception('Failed to delete task');
          }

          // Delete task-goal connector
          final connectorResult = await _taskGoalConnectorRepository
              .removeAllByTaskId(dto.task.id, operationId: operationId);
          if (connectorResult is Failure) {
            throw Exception('Failed to remove task-goal connections');
          }

          // Log analytics event
          unawaited(
            _analyticsService.logEvent(
              const AnalyticsEvent.taskDeleted(),
            ),
          );

          return const Success(null);
        }
      });
    } on Exception catch (e, stackTrace) {
      final msg = dto.deleteSubtasks
          ? 'Failed to delete task and its subtasks'
          : 'Failed to delete task';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return Failure(msg);
    }
  }
}
