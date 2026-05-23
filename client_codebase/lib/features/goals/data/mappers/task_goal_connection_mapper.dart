import 'package:scope/features/goals/domain/models/task_goal_connection.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/goals/task_goal_connector_dto.dart';
import 'package:scope_core/services/current_user_service.dart';

class TaskGoalConnectionMapper {
  static Future<TaskGoalConnection> toDomain(
    TaskGoalConnectorsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<TaskGoalConnectorsTableData> toEntity(
    TaskGoalConnection domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static TaskGoalConnection fromDto(TaskGoalConnectorDto dto) {
    return TaskGoalConnection(
      id: dto.id,
      goalId: dto.goalId,
      taskId: dto.taskId,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }

  static TaskGoalConnectorDto toDto(TaskGoalConnection domain) {
    return TaskGoalConnectorDto(
      id: domain.id,
      goalId: domain.goalId,
      taskId: domain.taskId,
      isDeleted: domain.isDeleted,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
    );
  }
}

extension TaskGoalConnectorsTableDataX on TaskGoalConnectorsTableData {
  TaskGoalConnection toDomain() {
    return TaskGoalConnection(
      id: id,
      goalId: goalId,
      taskId: taskId,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension TaskGoalConnectionX on TaskGoalConnection {
  TaskGoalConnectorsTableData toEntity({bool needsSync = true}) {
    return TaskGoalConnectorsTableData(
      id: id,
      goalId: goalId,
      taskId: taskId,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
      isDeleted: isDeleted,
      needsSync: needsSync,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}
