import 'package:scope/features/monsters/domain/models/premade_dungeon_required_habit.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/monsters/premade_dungeon_required_habit_dto.dart';

class PremadeDungeonRequiredHabitMapper {
  static Future<PremadeDungeonRequiredHabit> toDomain(
    PremadeDungeonRequiredHabitsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<PremadeDungeonRequiredHabitsTableData> toEntity(
    PremadeDungeonRequiredHabit domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static PremadeDungeonRequiredHabit fromDto(
    PremadeDungeonRequiredHabitDto dto,
  ) {
    return PremadeDungeonRequiredHabit(
      id: dto.id,
      premadeDungeonId: dto.premadeDungeonId,
      premadeHabitId: dto.premadeHabitId,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }
}

extension PremadeDungeonRequiredHabitsTableDataX
    on PremadeDungeonRequiredHabitsTableData {
  PremadeDungeonRequiredHabit toDomain() {
    return PremadeDungeonRequiredHabit(
      id: id,
      premadeDungeonId: premadeDungeonId,
      premadeHabitId: premadeHabitId,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension PremadeDungeonRequiredHabitX on PremadeDungeonRequiredHabit {
  PremadeDungeonRequiredHabitsTableData toEntity({bool needsSync = true}) {
    return PremadeDungeonRequiredHabitsTableData(
      id: id,
      premadeDungeonId: premadeDungeonId,
      premadeHabitId: premadeHabitId,
      isDeleted: isDeleted,
      needsSync: needsSync,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}
