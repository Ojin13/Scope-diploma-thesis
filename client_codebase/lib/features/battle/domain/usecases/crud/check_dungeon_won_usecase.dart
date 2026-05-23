import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/domain/repository/dungeon_fight_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

// Returns a reactive stream that emits true when a victorious (non-deleted) fight record
// exists for the given dungeonId.
@injectable
class CheckDungeonWonUseCase {
  CheckDungeonWonUseCase(this._dungeonFightRepository);

  final DungeonFightRepository _dungeonFightRepository;

  Result<Stream<bool>> call(String dungeonId) {
    try {
      final streamResult = _dungeonFightRepository.getStream();

      switch (streamResult) {
        case Success(:final value):
          return Success(
            value.map(
              (fights) => fights.any(
                (f) => f.dungeonId == dungeonId && f.isVictory && !f.isDeleted,
              ),
            ),
          );
        case Failure(:final message):
          LoggerService.logError(
            'Failed to check dungeon won status: $message',
          );
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to check dungeon won status';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
