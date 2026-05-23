import 'package:scope/features/goals/domain/models/premade_task.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/goals/premade_task_dto.dart';

class PremadeTaskMapper {
  static Future<PremadeTask> toDomain(
    PremadeTasksTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<PremadeTasksTableData> toEntity(
    PremadeTask domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static PremadeTask fromDto(PremadeTaskDto dto) {
    return PremadeTask(
      id: dto.id,
      name: dto.name,
      description: dto.description,
      premadeGoalId: dto.premadeGoalId,
      parentPremadeTask: dto.parentPremadeTaskId != null
          ? PremadeTask.empty(dto.parentPremadeTaskId!)
          : null,

      sortOrder: dto.sortOrder,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }

  static PremadeTaskDto toDto(PremadeTask domain) {
    return PremadeTaskDto(
      id: domain.id,
      name: domain.name,
      description: domain.description,
      premadeGoalId: domain.premadeGoalId,
      parentPremadeTaskId: domain.parentPremadeTask?.id,

      sortOrder: domain.sortOrder,
      isDeleted: domain.isDeleted,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
    );
  }
}

extension PremadeTasksTableDataX on PremadeTasksTableData {
  Future<PremadeTask> toDomain() async {
    return PremadeTask(
      id: id,
      name: name,
      description: description,
      premadeGoalId: premadeGoalId,
      parentPremadeTask: parentPremadeTaskId != null
          ? PremadeTask.empty(parentPremadeTaskId!)
          : null,

      sortOrder: sortOrder,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension PremadeTaskX on PremadeTask {
  Future<PremadeTasksTableData> toEntity({
    bool needsSync = true,
  }) async {
    return PremadeTasksTableData(
      id: id,
      name: name,
      description: description,
      premadeGoalId: premadeGoalId,
      parentPremadeTaskId: parentPremadeTask?.id,

      sortOrder: sortOrder,
      isDeleted: isDeleted,
      needsSync: needsSync,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}
