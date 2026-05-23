import 'package:scope/features/battle/domain/models/dungeon_fight.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/battle/dungeon_fight_dto.dart';
import 'package:scope_core/services/current_user_service.dart';

class DungeonFightMapper {
  static Future<DungeonFight> toDomain(
    DungeonFightsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<DungeonFightsTableData> toEntity(
    DungeonFight domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static DungeonFight fromDto(DungeonFightDto dto) {
    return DungeonFight(
      id: dto.id,
      dungeonId: dto.dungeonId,
      isVictory: dto.isVictory,
      numberOfAttempts: dto.numberOfAttempts,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }

  static DungeonFightDto toDto(DungeonFight domain) {
    return DungeonFightDto(
      id: domain.id,
      dungeonId: domain.dungeonId,
      isVictory: domain.isVictory,
      numberOfAttempts: domain.numberOfAttempts,
      isDeleted: domain.isDeleted,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
    );
  }
}

extension DungeonFightsTableDataX on DungeonFightsTableData {
  DungeonFight toDomain() {
    return DungeonFight(
      id: id,
      dungeonId: dungeonId,
      isVictory: isVictory,
      numberOfAttempts: numberOfAttempts,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension DungeonFightX on DungeonFight {
  DungeonFightsTableData toEntity({bool needsSync = true}) {
    return DungeonFightsTableData(
      id: id,
      dungeonId: dungeonId,
      isVictory: isVictory,
      numberOfAttempts: numberOfAttempts,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      isDeleted: isDeleted,
      needsSync: needsSync,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
    );
  }
}
