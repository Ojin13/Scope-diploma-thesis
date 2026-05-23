import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/data/mappers/task_goal_connection_mapper.dart';
import 'package:scope/features/goals/domain/models/task_goal_connection.dart';
import 'package:scope/features/goals/domain/repository/task_goal_connector_repository.dart';
import 'package:scope_core/layers/data/local/daos/goals/task_goal_connector_dao.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

@LazySingleton(as: TaskGoalConnectorRepository)
class TaskGoalConnectorRepositoryImpl implements TaskGoalConnectorRepository {
  TaskGoalConnectorRepositoryImpl(this._dao);
  final TaskGoalConnectorDao _dao;

  @override
  Result<Stream<List<TaskGoalConnection>>> getStream() {
    try {
      final stream = _dao.getAll().map(
        (entities) => entities.map((e) => e.toDomain()).toList(),
      );
      return Success(stream);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get task-goal connector stream';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> addConnection(String goalId, String taskId) async {
    try {
      final connector = TaskGoalConnectorsTableData(
        id: createUuid(),
        goalId: goalId,
        taskId: taskId,
        userId: CurrentUserService.getCurrentUserOrThrow().uid,
        createdAt: MockableDate.localNow(),
        updatedAtUtc: MockableDate.utcNow(),
        needsSync: true,
        isDeleted: false,
      );
      await _dao.insertEntity(connector, isDeleted: false, needsSync: true);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to add task-goal connection';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> removeConnection(String goalId, String taskId) async {
    try {
      await _dao.deleteByGoalAndTask(goalId, taskId);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to remove task-goal connection';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> removeAllByTaskId(
    String taskId, {
    String? operationId,
  }) async {
    try {
      await _dao.deleteByTaskId(taskId, operationId: operationId);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to remove task-goal connections by task ID';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> removeAllByGoalId(String goalId) async {
    try {
      await _dao.deleteByGoalId(goalId);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to remove task-goal connections by goal ID';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> removeAllByGoalIds(List<String> goalIds) async {
    try {
      await _dao.softDeleteByGoalIds(goalIds);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to remove task-goal connections by goal IDs';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> removeAllByTaskIds(
    List<String> taskIds, {
    String? operationId,
  }) async {
    try {
      await _dao.softDeleteByTaskIds(taskIds, operationId: operationId);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to remove task-goal connections by task IDs';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> restoreByOperationId(String operationId) async {
    try {
      await _dao.restoreByOperationId(operationId);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to restore task-goal connections by operation ID';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
