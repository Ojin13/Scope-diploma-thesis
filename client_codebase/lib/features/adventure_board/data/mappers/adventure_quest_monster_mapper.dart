import 'package:scope/features/adventure_board/domain/models/adventure_quest_monster.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/adventure_board/adventure_quest_monster_dto.dart';
import 'package:scope_core/services/current_user_service.dart';

class AdventureQuestMonsterMapper {
  static Future<AdventureQuestMonster> toDomain(
    AdventureQuestMonstersTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<AdventureQuestMonstersTableData> toEntity(
    AdventureQuestMonster domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static AdventureQuestMonsterDto toDto(AdventureQuestMonster domain) {
    return AdventureQuestMonsterDto(
      id: domain.id,
      adventureQuestId: domain.adventureQuestId,
      premadeMonsterId: domain.premadeMonsterId,
      level: domain.level,
      position: domain.position,
      powerScalar: domain.powerScalar,
      isBoss: domain.isBoss,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
      isDeleted: domain.isDeleted,
    );
  }

  static AdventureQuestMonster fromDto(AdventureQuestMonsterDto dto) {
    return AdventureQuestMonster(
      id: dto.id,
      adventureQuestId: dto.adventureQuestId,
      premadeMonsterId: dto.premadeMonsterId,
      userId: dto.userId ?? CurrentUserService.getCurrentUserOrThrow().uid,
      level: dto.level,
      position: dto.position,
      powerScalar: dto.powerScalar,
      isBoss: dto.isBoss,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }
}

extension AdventureQuestMonstersTableDataX on AdventureQuestMonstersTableData {
  AdventureQuestMonster toDomain() {
    return AdventureQuestMonster(
      id: id,
      adventureQuestId: adventureQuestId,
      premadeMonsterId: premadeMonsterId,
      userId: userId,
      level: level,
      position: position,
      powerScalar: powerScalar,
      isBoss: isBoss,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension AdventureQuestMonsterX on AdventureQuestMonster {
  AdventureQuestMonstersTableData toEntity({bool needsSync = true}) {
    return AdventureQuestMonstersTableData(
      id: id,
      adventureQuestId: adventureQuestId,
      premadeMonsterId: premadeMonsterId,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
      level: level,
      position: position,
      powerScalar: powerScalar,
      isBoss: isBoss,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      isDeleted: isDeleted,
      needsSync: needsSync,
    );
  }
}
