import 'package:scope/features/achievements/domain/models/user_achievement.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/achievements/user_achievement_dto.dart';
import 'package:scope_core/services/current_user_service.dart';

class UserAchievementMapper {
  static Future<UserAchievement> toDomain(
    UserAchievementsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<UserAchievementsTableData> toEntity(
    UserAchievement domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static UserAchievementDto toDto(UserAchievement domain) {
    return UserAchievementDto(
      id: domain.id,
      achievementDefinitionId: domain.achievementDefinitionId,
      achievedAt: domain.achievedAt.toUtc(),
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
      isDeleted: domain.isDeleted,
    );
  }

  static UserAchievement fromDto(UserAchievementDto dto) {
    return UserAchievement(
      id: dto.id,
      achievementDefinitionId: dto.achievementDefinitionId,
      achievedAt: dto.achievedAt.toLocal(),
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
      isDeleted: dto.isDeleted,
    );
  }
}

extension UserAchievementsTableDataX on UserAchievementsTableData {
  UserAchievement toDomain() {
    return UserAchievement(
      id: id,
      achievementDefinitionId: achievementDefinitionId,
      achievedAt: achievedAt,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension UserAchievementToEntityX on UserAchievement {
  UserAchievementsTableData toEntity({bool needsSync = true}) {
    return UserAchievementsTableData(
      id: id,
      achievementDefinitionId: achievementDefinitionId,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
      achievedAt: achievedAt,
      isDeleted: isDeleted,
      needsSync: needsSync,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}
