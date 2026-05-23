import 'package:scope/features/goals/domain/models/goal_habit_connection.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/goals/goal_habit_connector_dto.dart';
import 'package:scope_core/services/current_user_service.dart';

class GoalHabitConnectionMapper {
  static Future<GoalHabitConnection> toDomain(
    GoalHabitConnectorsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<GoalHabitConnectorsTableData> toEntity(
    GoalHabitConnection domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static GoalHabitConnection fromDto(GoalHabitConnectorDto dto) {
    return GoalHabitConnection(
      id: dto.id,
      goalId: dto.goalId,
      habitId: dto.habitId,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }

  static GoalHabitConnectorDto toDto(GoalHabitConnection domain) {
    return GoalHabitConnectorDto(
      id: domain.id,
      goalId: domain.goalId,
      habitId: domain.habitId,
      isDeleted: domain.isDeleted,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
    );
  }
}

extension GoalHabitConnectorsTableDataX on GoalHabitConnectorsTableData {
  GoalHabitConnection toDomain() {
    return GoalHabitConnection(
      id: id,
      goalId: goalId,
      habitId: habitId,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension GoalHabitConnectionX on GoalHabitConnection {
  GoalHabitConnectorsTableData toEntity({bool needsSync = true}) {
    return GoalHabitConnectorsTableData(
      id: id,
      goalId: goalId,
      habitId: habitId,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
      isDeleted: isDeleted,
      needsSync: needsSync,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}
