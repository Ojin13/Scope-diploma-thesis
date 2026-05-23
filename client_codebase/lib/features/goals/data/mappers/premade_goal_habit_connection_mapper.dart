import 'package:scope/features/goals/domain/models/premade_goal_habit_connection.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/goals/premade_goal_habit_connector_dto.dart';

class PremadeGoalHabitConnectionMapper {
  static Future<PremadeGoalHabitConnection> toDomain(
    PremadeGoalHabitConnectorsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<PremadeGoalHabitConnectorsTableData> toEntity(
    PremadeGoalHabitConnection domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static PremadeGoalHabitConnection fromDto(
    PremadeGoalHabitConnectorDto dto,
  ) {
    return PremadeGoalHabitConnection(
      id: dto.id,
      premadeGoalId: dto.premadeGoalId,
      premadeHabitId: dto.premadeHabitId,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }
}

extension PremadeGoalHabitConnectorsTableDataX
    on PremadeGoalHabitConnectorsTableData {
  PremadeGoalHabitConnection toDomain() {
    return PremadeGoalHabitConnection(
      id: id,
      premadeGoalId: premadeGoalId,
      premadeHabitId: premadeHabitId,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension PremadeGoalHabitConnectionX on PremadeGoalHabitConnection {
  PremadeGoalHabitConnectorsTableData toEntity({bool needsSync = true}) {
    return PremadeGoalHabitConnectorsTableData(
      id: id,
      premadeGoalId: premadeGoalId,
      premadeHabitId: premadeHabitId,
      isDeleted: isDeleted,
      needsSync: needsSync,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}
