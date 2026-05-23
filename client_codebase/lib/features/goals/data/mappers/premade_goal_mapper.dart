import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/goals/premade_goal_dto.dart';

class PremadeGoalMapper {
  static Future<PremadeGoal> toDomain(
    PremadeGoalsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<PremadeGoalsTableData> toEntity(
    PremadeGoal domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static PremadeGoal fromDto(PremadeGoalDto dto) {
    return PremadeGoal(
      id: dto.id,
      name: dto.name,
      description: dto.description,
      difficulty: dto.difficulty,
      timePeriodType: dto.timePeriodType,
      categoryType: dto.categoryType,
      allowUnorderedCompletion: dto.allowUnorderedCompletion,
      numberOfUsers: dto.numberOfUsers,
      bannerFilename: dto.bannerFilename,
      imagePath: dto.imagePath,
      parentPremadeGoal: dto.parentPremadeGoalId != null
          ? PremadeGoal.empty(dto.parentPremadeGoalId!)
          : null,
      isContainer: dto.isContainer,
      timePeriodOffset: dto.timePeriodOffset,

      sortOrder: dto.sortOrder,
      premadeDungeonId: dto.premadeDungeonId,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }

  static PremadeGoalDto toDto(PremadeGoal domain) {
    return PremadeGoalDto(
      id: domain.id,
      name: domain.name,
      description: domain.description,
      difficulty: domain.difficulty,
      timePeriodType: domain.timePeriodType,
      categoryType: domain.categoryType,
      allowUnorderedCompletion: domain.allowUnorderedCompletion,
      numberOfUsers: domain.numberOfUsers,
      bannerFilename: domain.bannerFilename,
      imagePath: domain.imagePath,
      parentPremadeGoalId: domain.parentPremadeGoal?.id,
      isContainer: domain.isContainer,
      timePeriodOffset: domain.timePeriodOffset,

      sortOrder: domain.sortOrder,
      premadeDungeonId: domain.premadeDungeonId,
      isDeleted: domain.isDeleted,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
    );
  }
}

extension PremadeGoalsTableDataX on PremadeGoalsTableData {
  Future<PremadeGoal> toDomain() async {
    return PremadeGoal(
      id: id,
      name: name,
      description: description,
      difficulty: difficulty,
      timePeriodType: timePeriodType,
      categoryType: categoryType,
      allowUnorderedCompletion: allowUnorderedCompletion,
      numberOfUsers: numberOfUsers,
      bannerFilename: bannerFilename,
      imagePath: imagePath,
      parentPremadeGoal: parentPremadeGoalId != null
          ? PremadeGoal.empty(parentPremadeGoalId!)
          : null,
      isContainer: isContainer,
      timePeriodOffset: timePeriodOffset,

      sortOrder: sortOrder,
      premadeDungeonId: premadeDungeonId,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension PremadeGoalX on PremadeGoal {
  Future<PremadeGoalsTableData> toEntity({
    bool needsSync = true,
  }) async {
    return PremadeGoalsTableData(
      id: id,
      name: name,
      description: description,
      difficulty: difficulty,
      timePeriodType: timePeriodType,
      categoryType: categoryType,
      allowUnorderedCompletion: allowUnorderedCompletion,
      numberOfUsers: numberOfUsers,
      bannerFilename: bannerFilename,
      imagePath: imagePath,
      parentPremadeGoalId: parentPremadeGoal?.id,
      isContainer: isContainer,
      timePeriodOffset: timePeriodOffset,

      sortOrder: sortOrder,
      premadeDungeonId: premadeDungeonId,
      isDeleted: isDeleted,
      needsSync: needsSync,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}
