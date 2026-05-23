import 'package:scope/features/monsters/domain/models/premade_dungeon.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/monsters/premade_dungeon_dto.dart';

class PremadeDungeonMapper {
  static Future<PremadeDungeon> toDomain(
    PremadeDungeonsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<PremadeDungeonsTableData> toEntity(
    PremadeDungeon domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static PremadeDungeon fromDto(PremadeDungeonDto dto) {
    return PremadeDungeon(
      id: dto.id,
      name: dto.name,
      description: dto.description,
      backgroundImageIndex: dto.backgroundImageIndex,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }

  static PremadeDungeonDto toDto(PremadeDungeon domain) {
    return PremadeDungeonDto(
      id: domain.id,
      name: domain.name,
      description: domain.description,
      backgroundImageIndex: domain.backgroundImageIndex,
      isDeleted: domain.isDeleted,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
    );
  }
}

extension PremadeDungeonsTableDataX on PremadeDungeonsTableData {
  PremadeDungeon toDomain() {
    return PremadeDungeon(
      id: id,
      name: name,
      description: description,
      backgroundImageIndex: backgroundImageIndex,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension PremadeDungeonX on PremadeDungeon {
  PremadeDungeonsTableData toEntity({bool needsSync = true}) {
    return PremadeDungeonsTableData(
      id: id,
      name: name,
      description: description,
      backgroundImageIndex: backgroundImageIndex,
      isDeleted: isDeleted,
      needsSync: needsSync,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}
