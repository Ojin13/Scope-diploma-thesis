import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_unit_dto.dart';
import 'package:scope_core/services/current_user_service.dart';

class HabitUnitMapper {
  static Future<HabitUnit> toDomain(
    HabitUnitsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain(decryptFunction);
  }

  static Future<HabitUnitsTableData> toEntity(
    HabitUnit domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(
      needsSync: needsSync,
      encryptFunction: encryptFunction,
    );
  }

  static Future<HabitUnitDto> toDto(
    HabitUnit domain, {
    required Future<String> Function(String) encryptFunction,
  }) async {
    final shouldSkipEncryption =
        domain.isGlobal || domain.isTemplate || domain.isClonedFromPremade;

    return HabitUnitDto(
      id: domain.id,
      name: shouldSkipEncryption
          ? domain.name
          : await encryptFunction(domain.name),
      unitType: domain.unitType,
      isGlobal: domain.isGlobal,
      isArchived: domain.isArchived,
      isTemplate: domain.isTemplate,
      isClonedFromPremade: domain.isClonedFromPremade,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
      isDeleted: domain.isDeleted,
    );
  }

  static Future<HabitUnit> fromDto(
    HabitUnitDto dto, {
    required Future<String> Function(String) decryptFunction,
  }) async {
    final shouldSkipDecryption =
        dto.isGlobal || dto.isTemplate || dto.isClonedFromPremade;

    return HabitUnit(
      id: dto.id,
      name: shouldSkipDecryption ? dto.name : await decryptFunction(dto.name),
      unitType: dto.unitType,
      isGlobal: dto.isGlobal,
      isArchived: dto.isArchived,
      isTemplate: dto.isTemplate,
      isClonedFromPremade: dto.isClonedFromPremade,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }
}

extension HabitUnitsTableDataX on HabitUnitsTableData {
  Future<HabitUnit> toDomain(
    Future<String> Function(String) decryptFunction,
  ) async {
    final shouldSkipDecryption = isGlobal || isTemplate || isClonedFromPremade;

    return HabitUnit(
      id: id,
      name: shouldSkipDecryption ? name : await decryptFunction(name),
      unitType: unitType,
      isGlobal: isGlobal,
      isArchived: isArchived,
      isTemplate: isTemplate,
      isClonedFromPremade: isClonedFromPremade,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension HabitUnitX on HabitUnit {
  Future<HabitUnitsTableData> toEntity({
    required Future<String> Function(String) encryptFunction,
    bool needsSync = true,
  }) async {
    final shouldSkipEncryption = isGlobal || isTemplate || isClonedFromPremade;

    final hasNoUserOwnership = isGlobal || isTemplate;

    final userId = hasNoUserOwnership
        ? null
        : CurrentUserService.getCurrentUserOrThrow().uid;

    return HabitUnitsTableData(
      id: id,
      name: shouldSkipEncryption ? name : await encryptFunction(name),
      unitType: unitType,
      isGlobal: isGlobal,
      isArchived: isArchived,
      isTemplate: isTemplate,
      userId: userId,
      isClonedFromPremade: isClonedFromPremade,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      isDeleted: isDeleted,
      needsSync: needsSync,
    );
  }
}
