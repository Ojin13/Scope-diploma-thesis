import 'package:scope/features/monsters/domain/models/premade_monster.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/monsters/premade_monster_dto.dart';

class PremadeMonsterMapper {
  static Future<PremadeMonster> toDomain(
    PremadeMonstersTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<PremadeMonstersTableData> toEntity(
    PremadeMonster domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static PremadeMonster fromDto(PremadeMonsterDto dto) {
    return PremadeMonster(
      id: dto.id,
      name: dto.name,
      description: dto.description,
      monsterClass: dto.monsterClass,
      armorWeight: dto.armorWeight,
      strengthWeight: dto.strengthWeight,
      intelligenceWeight: dto.intelligenceWeight,
      speedWeight: dto.speedWeight,
      luckWeight: dto.luckWeight,
      vitalityWeight: dto.vitalityWeight,
      imagePath: dto.imagePath,
      iconPath: dto.iconPath,
      element: dto.element,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }

  static PremadeMonsterDto toDto(PremadeMonster domain) {
    return PremadeMonsterDto(
      id: domain.id,
      name: domain.name,
      description: domain.description,
      monsterClass: domain.monsterClass,
      armorWeight: domain.armorWeight,
      strengthWeight: domain.strengthWeight,
      intelligenceWeight: domain.intelligenceWeight,
      speedWeight: domain.speedWeight,
      luckWeight: domain.luckWeight,
      vitalityWeight: domain.vitalityWeight,
      imagePath: domain.imagePath,
      iconPath: domain.iconPath,
      element: domain.element,
      isDeleted: domain.isDeleted,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
    );
  }
}

extension PremadeMonstersTableDataX on PremadeMonstersTableData {
  PremadeMonster toDomain() {
    return PremadeMonster(
      id: id,
      name: name,
      description: description,
      monsterClass: monsterClass,
      armorWeight: armorWeight,
      strengthWeight: strengthWeight,
      intelligenceWeight: intelligenceWeight,
      speedWeight: speedWeight,
      luckWeight: luckWeight,
      vitalityWeight: vitalityWeight,
      imagePath: imagePath,
      iconPath: iconPath,
      element: element,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension PremadeMonsterX on PremadeMonster {
  PremadeMonstersTableData toEntity({bool needsSync = true}) {
    return PremadeMonstersTableData(
      id: id,
      name: name,
      description: description,
      monsterClass: monsterClass,
      armorWeight: armorWeight,
      strengthWeight: strengthWeight,
      intelligenceWeight: intelligenceWeight,
      speedWeight: speedWeight,
      luckWeight: luckWeight,
      vitalityWeight: vitalityWeight,
      imagePath: imagePath,
      iconPath: iconPath,
      element: element,
      isDeleted: isDeleted,
      needsSync: needsSync,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}
