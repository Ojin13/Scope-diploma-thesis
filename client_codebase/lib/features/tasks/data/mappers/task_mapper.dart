import 'package:scope/features/projects/domain/models/project.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/tasks/task_dto.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/services/current_user_service.dart';

class TaskMapper {
  static Future<Task> toDomain(
    TasksTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain(decryptFunction);
  }

  static Future<TasksTableData> toEntity(
    Task domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(
      needsSync: needsSync,
      encryptFunction: encryptFunction,
    );
  }

  static Future<Task> fromDto(
    TaskDto dto, {
    required Future<String> Function(String) decryptFunction,
  }) async {
    return dto.toDomain(decryptFunction: decryptFunction);
  }

  static Future<TaskDto> toDto(
    Task domain, {
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toDto(encryptFunction: encryptFunction);
  }
}

extension TaskTableDataX on TasksTableData {
  Future<Task> toDomain(
    Future<String> Function(String) decryptFunction,
  ) async {
    return Task(
      id: id,
      name: await decryptFunction(name),
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      description: await decryptFunction(description),
      priority: priority,
      difficulty: difficulty,
      isCompleted: isCompleted,
      isDeleted: isDeleted,
      parentTask: parentTaskId != null ? Task.empty(parentTaskId!) : null,
      subTasks: [],
      timePeriod: TimePeriod.empty(timePeriodId),
      sortOrder: sortOrder,
      // null project means Personal
      project: projectId != null ? Project.empty(projectId!) : null,
      premadeTaskId: premadeTaskId,
    );
  }
}

extension TaskX on Task {
  Future<TasksTableData> toEntity({
    required Future<String> Function(String) encryptFunction,
    bool needsSync = true,
  }) async {
    return TasksTableData(
      id: id,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
      name: await encryptFunction(name),
      isDeleted: isDeleted,
      needsSync: needsSync,
      description: await encryptFunction(description),
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      priority: priority,
      difficulty: difficulty,
      isCompleted: isCompleted,
      parentTaskId: parentTask?.id,
      timePeriodId: timePeriod.id,
      projectId: project?.id,
      sortOrder: sortOrder,
      premadeTaskId: premadeTaskId,
    );
  }

  Future<TaskDto> toDto({
    required Future<String> Function(String) encryptFunction,
  }) async {
    return TaskDto(
      id: id,
      name: await encryptFunction(name),
      isDeleted: isDeleted,
      description: await encryptFunction(description),
      createdAt: createdAt.toUtc(),
      updatedAt: updatedAtUtc.toUtc(),
      difficulty: difficulty,
      isCompleted: isCompleted,
      parentTaskId: parentTask?.id,
      timePeriodId: timePeriod.id,
      priority: priority,
      projectId: project?.id,
      sortOrder: sortOrder,
      premadeTaskId: premadeTaskId,
    );
  }
}

extension TaskDtoX on TaskDto {
  Future<Task> toDomain({
    required Future<String> Function(String) decryptFunction,
  }) async {
    return Task(
      id: id,
      name: await decryptFunction(name),
      description: await decryptFunction(description),
      createdAt: createdAt.toLocal(),
      updatedAtUtc: updatedAt.toUtc(),
      priority: priority,
      difficulty: difficulty,
      isCompleted: isCompleted,
      isDeleted: isDeleted,
      parentTask: parentTaskId != null ? Task.empty(parentTaskId!) : null,
      subTasks: [],
      sortOrder: sortOrder,
      timePeriod: TimePeriod.empty(timePeriodId),
      // null project means Personal
      project: projectId != null ? Project.empty(projectId!) : null,
      premadeTaskId: premadeTaskId,
    );
  }
}
