import 'package:scope/features/arena/domain/models/arena_fight.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/arena/arena_fight_dto.dart';
import 'package:scope_core/services/current_user_service.dart';

class ArenaFightMapper {
  static Future<ArenaFight> toDomain(
    ArenaFightsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<ArenaFightsTableData> toEntity(
    ArenaFight domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static ArenaFightDto toDto(ArenaFight domain) {
    return ArenaFightDto(
      id: domain.id,
      opponentId: domain.opponentId,
      isVictory: domain.isVictory,
      numberOfTurns: domain.numberOfTurns,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
      isDeleted: domain.isDeleted,
    );
  }

  static ArenaFight fromDto(ArenaFightDto dto) {
    return ArenaFight(
      id: dto.id,
      opponentId: dto.opponentId,
      isVictory: dto.isVictory,
      numberOfTurns: dto.numberOfTurns,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }
}

extension ArenaFightsTableDataX on ArenaFightsTableData {
  ArenaFight toDomain() {
    return ArenaFight(
      id: id,
      opponentId: opponentId,
      isVictory: isVictory,
      numberOfTurns: numberOfTurns,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension ArenaFightX on ArenaFight {
  ArenaFightsTableData toEntity({bool needsSync = true}) {
    return ArenaFightsTableData(
      id: id,
      opponentId: opponentId,
      isVictory: isVictory,
      numberOfTurns: numberOfTurns,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      isDeleted: isDeleted,
      needsSync: needsSync,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
    );
  }
}
