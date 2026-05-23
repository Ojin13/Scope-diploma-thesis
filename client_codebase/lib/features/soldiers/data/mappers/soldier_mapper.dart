import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/soldiers/soldier_dto.dart';
import 'package:scope_core/services/current_user_service.dart';

class SoldierMapper {
  static Future<Soldier> toDomain(
    SoldiersTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<SoldiersTableData> toEntity(
    Soldier domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static SoldierDto toDto(Soldier domain) {
    return SoldierDto(
      id: domain.id,
      habitId: domain.habitId,
      name: domain.name,
      soldierClass: domain.soldierClass,
      armor: domain.armor,
      strength: domain.strength,
      intelligence: domain.intelligence,
      speed: domain.speed,
      luck: domain.luck,
      vitality: domain.vitality,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
      isDeleted: domain.isDeleted,
    );
  }

  static Soldier fromDto(SoldierDto dto) {
    return Soldier(
      id: dto.id,
      habitId: dto.habitId,
      name: dto.name,
      soldierClass: dto.soldierClass,
      armor: dto.armor,
      strength: dto.strength,
      intelligence: dto.intelligence,
      speed: dto.speed,
      luck: dto.luck,
      vitality: dto.vitality,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
      isDeleted: dto.isDeleted,
    );
  }
}

extension SoldiersTableDataX on SoldiersTableData {
  Soldier toDomain() {
    return Soldier(
      id: id,
      habitId: habitId,
      name: name,
      soldierClass: soldierClass,
      armor: armor,
      strength: strength,
      intelligence: intelligence,
      speed: speed,
      luck: luck,
      vitality: vitality,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension SoldierX on Soldier {
  SoldiersTableData toEntity({bool needsSync = true}) {
    return SoldiersTableData(
      id: id,
      habitId: habitId,
      name: name,
      soldierClass: soldierClass,
      armor: armor,
      strength: strength,
      intelligence: intelligence,
      speed: speed,
      luck: luck,
      vitality: vitality,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      isDeleted: isDeleted,
      needsSync: needsSync,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
    );
  }
}
