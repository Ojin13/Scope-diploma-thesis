import 'package:scope/features/monsters/domain/models/premade_dungeon_monster.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/monsters/premade_dungeon_monster_dto.dart';

class PremadeDungeonMonsterMapper {
  static Future<PremadeDungeonMonster> toDomain(
    PremadeDungeonMonstersTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<PremadeDungeonMonstersTableData> toEntity(
    PremadeDungeonMonster domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static PremadeDungeonMonster fromDto(
    PremadeDungeonMonsterDto dto,
  ) {
    return PremadeDungeonMonster(
      id: dto.id,
      premadeDungeonEncounterId: dto.premadeDungeonEncounterId,
      premadeMonsterId: dto.premadeMonsterId,
      level: dto.level,
      position: dto.position,
      powerScalar: dto.powerScalar,
      isBoss: dto.isBoss,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }

  static PremadeDungeonMonsterDto toDto(
    PremadeDungeonMonster domain,
  ) {
    return PremadeDungeonMonsterDto(
      id: domain.id,
      premadeDungeonEncounterId: domain.premadeDungeonEncounterId,
      premadeMonsterId: domain.premadeMonsterId,
      level: domain.level,
      position: domain.position,
      powerScalar: domain.powerScalar,
      isBoss: domain.isBoss,
      isDeleted: domain.isDeleted,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
    );
  }
}

extension PremadeDungeonMonstersTableDataX on PremadeDungeonMonstersTableData {
  PremadeDungeonMonster toDomain() {
    return PremadeDungeonMonster(
      id: id,
      premadeDungeonEncounterId: premadeDungeonEncounterId,
      premadeMonsterId: premadeMonsterId,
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

extension PremadeDungeonMonsterX on PremadeDungeonMonster {
  PremadeDungeonMonstersTableData toEntity({bool needsSync = true}) {
    return PremadeDungeonMonstersTableData(
      id: id,
      premadeDungeonEncounterId: premadeDungeonEncounterId,
      premadeMonsterId: premadeMonsterId,
      level: level,
      position: position,
      powerScalar: powerScalar,
      isBoss: isBoss,
      isDeleted: isDeleted,
      needsSync: needsSync,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}
