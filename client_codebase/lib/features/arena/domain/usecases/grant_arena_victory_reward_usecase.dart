import 'dart:math';

import 'package:injectable/injectable.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/arena/domain/models/arena_fight.dart';
import 'package:scope/features/arena/domain/repository/arena_fight_repository.dart';
import 'package:scope/features/arena/domain/usecases/buy_arena_entry_usecase.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

// base reward is 25% above ticket cost so a win always nets profit
const double arenaVictoryRewardMultiplier = 1.25;

// +10% per level the opponent is above the player
const double arenaLevelDifferenceBonusRate = 0.10;

const int maxDailyRewardedArenaWins = 6;

@injectable
class GrantArenaVictoryRewardUseCase {
  GrantArenaVictoryRewardUseCase(
    this._userRepository,
    this._arenaFightRepository,
    this._userEventQueuer,
  );

  final UserRepository _userRepository;
  final ArenaFightRepository _arenaFightRepository;
  final UserEventQueuer _userEventQueuer;

  // returns the granted gold, or 0 if the daily cap is reached
  Future<Result<int>> call({
    required int playerLevel,
    required int opponentLevel,
  }) async {
    LoggerService.logDebug(
      'GrantArenaVictoryRewardUseCase: granting victory reward '
      'playerLevel=$playerLevel opponentLevel=$opponentLevel',
    );
    try {
      final todayRewardedWins = await _countTodaysVictories();
      if (todayRewardedWins >= maxDailyRewardedArenaWins) {
        return const Success(0);
      }

      final ticketCost = calculateArenaEntryCost(playerLevel);
      final levelDifference = max(0, opponentLevel - playerLevel);
      final levelDiffBonus =
          1.0 + (levelDifference * arenaLevelDifferenceBonusRate);
      final goldReward =
          (ticketCost * arenaVictoryRewardMultiplier * levelDiffBonus).round();

      await _userRepository.grantGold(goldReward);
      await _userEventQueuer.queueGrantRewardEvent(
        goldAmount: goldReward,
        expAmount: 0,
        reason: RewardReason.arenaVictory,
      );

      LoggerService.logDebug(
        'Arena victory reward: ${goldReward}g '
        '(playerLvl=$playerLevel, opponentLvl=$opponentLevel, '
        'levelDiff=$levelDifference)',
      );

      return Success(goldReward);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to grant arena victory reward';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }

  Future<int> _countTodaysVictories() async {
    final result = await _arenaFightRepository.getSnapshot();
    final today = MockableDate.localNow();
    return switch (result) {
      Success(:final value) =>
        value
            .where(
              (ArenaFight fight) =>
                  fight.isVictory && fight.createdAt.isSameDay(today),
            )
            .length,
      Failure() => 0,
    };
  }
}
