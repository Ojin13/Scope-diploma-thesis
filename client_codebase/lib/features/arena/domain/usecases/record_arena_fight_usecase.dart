import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/features/arena/domain/models/arena_fight.dart';
import 'package:scope/features/arena/domain/repository/arena_fight_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class RecordArenaFightUseCase {
  RecordArenaFightUseCase(this._arenaFightRepository, this._analyticsService);

  final ArenaFightRepository _arenaFightRepository;
  final AnalyticsService _analyticsService;

  Future<Result<ArenaFight>> call({
    required String opponentId,
    required bool isVictory,
    required int numberOfTurns,
  }) async {
    LoggerService.logDebug(
      'RecordArenaFightUseCase: recording fight opponentId=$opponentId '
      'victory=$isVictory turns=$numberOfTurns',
    );
    try {
      final fight = ArenaFight(
        id: createUuid(),
        opponentId: opponentId,
        isVictory: isVictory,
        numberOfTurns: numberOfTurns,
      );

      final result = await _arenaFightRepository.create(fight);

      unawaited(
        _analyticsService.logEvent(
          AnalyticsEvent.battleCompleted(
            source: EventBattleSource.arena,
            result: isVictory
                ? EventBattleResult.victory
                : EventBattleResult.defeat,
            itemDropped: false,
          ),
        ),
      );

      return result;
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to record arena fight';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
