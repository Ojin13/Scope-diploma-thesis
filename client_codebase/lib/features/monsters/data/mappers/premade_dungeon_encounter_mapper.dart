import 'package:scope/features/monsters/domain/models/premade_dungeon_encounter.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/monsters/premade_dungeon_encounter_dto.dart';

class PremadeDungeonEncounterMapper {
  static Future<PremadeDungeonEncounter> toDomain(
    PremadeDungeonEncountersTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<PremadeDungeonEncountersTableData> toEntity(
    PremadeDungeonEncounter domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static PremadeDungeonEncounter fromDto(
    PremadeDungeonEncounterDto dto,
  ) {
    return PremadeDungeonEncounter(
      id: dto.id,
      premadeDungeonId: dto.premadeDungeonId,
      sortOrder: dto.sortOrder,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }

  static PremadeDungeonEncounterDto toDto(
    PremadeDungeonEncounter domain,
  ) {
    return PremadeDungeonEncounterDto(
      id: domain.id,
      premadeDungeonId: domain.premadeDungeonId,
      sortOrder: domain.sortOrder,
      isDeleted: domain.isDeleted,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
    );
  }
}

extension PremadeDungeonEncountersTableDataX
    on PremadeDungeonEncountersTableData {
  PremadeDungeonEncounter toDomain() {
    return PremadeDungeonEncounter(
      id: id,
      premadeDungeonId: premadeDungeonId,
      sortOrder: sortOrder,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension PremadeDungeonEncounterX on PremadeDungeonEncounter {
  PremadeDungeonEncountersTableData toEntity({bool needsSync = true}) {
    return PremadeDungeonEncountersTableData(
      id: id,
      premadeDungeonId: premadeDungeonId,
      sortOrder: sortOrder,
      isDeleted: isDeleted,
      needsSync: needsSync,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}
