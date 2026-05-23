import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/domain/models/dungeon_fight.dart';
import 'package:scope/features/battle/domain/repository/dungeon_fight_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';
import 'package:scope_core/utils/uuid_util.dart';

// Records or updates the single fight record for a dungeon. Each dungeon has at most one
// fight record. On first attempt, creates a new record. On subsequent attempts, updates the
// existing record's victory status.
@injectable
class RecordDungeonFightUseCase {
  RecordDungeonFightUseCase(this._dungeonFightRepository);

  final DungeonFightRepository _dungeonFightRepository;

  Future<Result<DungeonFight>> call({
    required String dungeonId,
    required bool isVictory,
  }) async {
    LoggerService.logDebug(
      'RecordDungeonFightUseCase: recording fight dungeonId=$dungeonId '
      'isVictory=$isVictory',
    );
    try {
      final existingResult = await _dungeonFightRepository.getByDungeonId(
        dungeonId,
      );

      switch (existingResult) {
        case Success(:final value) when value != null:
          final updated = value.copyWith(
            isVictory: isVictory || value.isVictory,
            numberOfAttempts: value.numberOfAttempts + 1,
          );
          return _dungeonFightRepository.update(updated);
        case Success():
          final fight = DungeonFight(
            id: createUuid(),
            dungeonId: dungeonId,
            isVictory: isVictory,
            numberOfAttempts: 1,
          );
          return _dungeonFightRepository.create(fight);
        case Failure(:final message):
          LoggerService.logError(
            'Failed to check existing dungeon fight: $message',
          );
          final fight = DungeonFight(
            id: createUuid(),
            dungeonId: dungeonId,
            isVictory: isVictory,
            numberOfAttempts: 1,
          );
          return _dungeonFightRepository.create(fight);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to record dungeon fight';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
