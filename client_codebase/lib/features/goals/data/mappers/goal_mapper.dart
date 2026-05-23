import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/goals/goal_dto.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/services/current_user_service.dart';

class GoalMapper {
  static Future<Goal> toDomain(
    GoalsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain(decryptFunction);
  }

  static Future<GoalsTableData> toEntity(
    Goal domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(
      needsSync: needsSync,
      encryptFunction: encryptFunction,
    );
  }

  static Future<GoalDto> toDto(
    Goal domain, {
    required Future<String> Function(String) encryptFunction,
  }) async {
    return GoalDto(
      id: domain.id,
      name: await encryptFunction(domain.name),
      description: await encryptFunction(domain.description),
      timePeriodId: domain.timePeriod.id,
      categoryType: domain.categoryType,
      imagePath: domain.imagePath,
      parentGoalId: domain.parentGoal?.id,
      premadeGoalId: domain.premadeGoalId,
      premadeDungeonId: domain.premadeDungeonId,
      isCompleted: domain.isCompleted,
      started: domain.started.toUtc(),
      deadline: domain.deadline?.toUtc(),
      motivation: domain.motivation != null
          ? await encryptFunction(domain.motivation!)
          : null,
      desiredOutcome: domain.desiredOutcome != null
          ? await encryptFunction(domain.desiredOutcome!)
          : null,
      weeklyRetrospectionEnabled: domain.weeklyRetrospectionEnabled,
      monthlyRetrospectionEnabled: domain.monthlyRetrospectionEnabled,
      reflectionReminderMinuteOfDay: domain.reflectionReminderMinuteOfDay,
      isRootParent: domain.isRootParent,
      sortOrder: domain.sortOrder,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
      isDeleted: domain.isDeleted,
      allowUnorderedCompletion: domain.allowUnorderedCompletion,
      isContainer: domain.isContainer,
    );
  }

  static Future<Goal> fromDto(
    GoalDto dto, {
    required Future<String> Function(String) decryptFunction,
  }) async {
    return Goal(
      id: dto.id,
      name: await decryptFunction(dto.name),
      description: await decryptFunction(dto.description),
      timePeriod: TimePeriod.empty(dto.timePeriodId),
      categoryType: dto.categoryType,
      imagePath: dto.imagePath,
      premadeGoalId: dto.premadeGoalId,
      premadeDungeonId: dto.premadeDungeonId,
      parentGoal: dto.parentGoalId != null
          ? Goal.empty(dto.parentGoalId!)
          : null,
      isCompleted: dto.isCompleted,
      started: dto.started.toLocal(),
      deadline: dto.deadline?.toLocal(),
      motivation: dto.motivation != null
          ? await decryptFunction(dto.motivation!)
          : null,
      desiredOutcome: dto.desiredOutcome != null
          ? await decryptFunction(dto.desiredOutcome!)
          : null,
      weeklyRetrospectionEnabled: dto.weeklyRetrospectionEnabled,
      monthlyRetrospectionEnabled: dto.monthlyRetrospectionEnabled,
      reflectionReminderMinuteOfDay: dto.reflectionReminderMinuteOfDay,
      isRootParent: dto.isRootParent,
      sortOrder: dto.sortOrder,
      isDeleted: dto.isDeleted,
      allowUnorderedCompletion: dto.allowUnorderedCompletion,
      isContainer: dto.isContainer,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }
}

extension GoalsTableDataX on GoalsTableData {
  Future<Goal> toDomain(
    Future<String> Function(String) decryptFunction,
  ) async {
    return Goal(
      id: id,
      name: await decryptFunction(name),
      description: await decryptFunction(description),
      timePeriod: TimePeriod.empty(timePeriodId),
      categoryType: categoryType,
      imagePath: imagePath,
      premadeGoalId: premadeGoalId,
      premadeDungeonId: premadeDungeonId,
      parentGoal: parentGoalId != null ? Goal.empty(parentGoalId!) : null,
      isCompleted: isCompleted,
      started: started,
      deadline: deadline,
      motivation: motivation != null
          ? await decryptFunction(motivation!)
          : null,
      desiredOutcome: desiredOutcome != null
          ? await decryptFunction(desiredOutcome!)
          : null,
      weeklyRetrospectionEnabled: weeklyRetrospectionEnabled,
      monthlyRetrospectionEnabled: monthlyRetrospectionEnabled,
      reflectionReminderMinuteOfDay: reflectionReminderMinuteOfDay,
      isRootParent: isRootParent,
      sortOrder: sortOrder,
      isDeleted: isDeleted,
      allowUnorderedCompletion: allowUnorderedCompletion,
      isContainer: isContainer,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension GoalX on Goal {
  Future<GoalsTableData> toEntity({
    required Future<String> Function(String) encryptFunction,
    bool needsSync = true,
  }) async {
    return GoalsTableData(
      id: id,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
      name: await encryptFunction(name),
      description: await encryptFunction(description),
      timePeriodId: timePeriod.id,
      categoryType: categoryType,
      imagePath: imagePath,
      premadeGoalId: premadeGoalId,
      premadeDungeonId: premadeDungeonId,
      parentGoalId: parentGoal?.id,
      isCompleted: isCompleted,
      started: started,
      deadline: deadline,
      motivation: motivation != null
          ? await encryptFunction(motivation!)
          : null,
      desiredOutcome: desiredOutcome != null
          ? await encryptFunction(desiredOutcome!)
          : null,
      weeklyRetrospectionEnabled: weeklyRetrospectionEnabled,
      monthlyRetrospectionEnabled: monthlyRetrospectionEnabled,
      reflectionReminderMinuteOfDay: reflectionReminderMinuteOfDay,
      isRootParent: isRootParent,
      sortOrder: sortOrder,
      allowUnorderedCompletion: allowUnorderedCompletion,
      isContainer: isContainer,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      isDeleted: isDeleted,
      needsSync: needsSync,
    );
  }
}
