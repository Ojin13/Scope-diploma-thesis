import 'dart:math';

import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/services/battle_setup_service.dart';
import 'package:scope/features/monsters/domain/repository/premade_monster_repository.dart';
import 'package:scope/features/soldiers/domain/repository/soldier_repository.dart';
import 'package:scope/features/soldiers/domain/services/soldier_stats_service.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

class HabitTimerBattleSetup {
  const HabitTimerBattleSetup({
    required this.playerUnit,
    required this.enemyUnit,
  });

  final BattleUnit playerUnit;
  final BattleUnit enemyUnit;
}

// Monster power scalar is rolled per fight to keep things interesting -
// fights start fair and can swing into clearly tougher territory.
const double _habitTimerMonsterMinScalar = 0.9;
const double _habitTimerMonsterMaxScalar = 1.1;

// Monster spawns at the soldier's level plus 0-2 extra levels, picked
// randomly per fight.
const int _habitTimerMonsterMaxLevelBonus = 2;

@injectable
class StartHabitTimerBattleUseCase
    implements UseCase<HabitTimerBattleSetup, String> {
  StartHabitTimerBattleUseCase(
    this._soldierRepository,
    this._premadeMonsterRepository,
    this._battleSetupService,
  );

  final SoldierRepository _soldierRepository;
  final PremadeMonsterRepository _premadeMonsterRepository;
  final BattleSetupService _battleSetupService;

  @override
  Future<Result<HabitTimerBattleSetup>> call(String habitId) async {
    try {
      final soldiersResult = await _soldierRepository.getSnapshot();
      switch (soldiersResult) {
        case Failure(:final message):
          LoggerService.logError('Failed to load soldiers: $message');
          return const Failure('Failed to load soldier');
        case Success(:final value):
          final soldier = value.where((s) => s.habitId == habitId).firstOrNull;
          if (soldier == null) {
            const msg = 'No soldier found for this habit';
            LoggerService.logDebug(msg);
            return const Failure(msg);
          }

          final monstersResult = await _premadeMonsterRepository.getSnapshot();
          switch (monstersResult) {
            case Failure(:final message):
              LoggerService.logError('Failed to load monsters: $message');
              return const Failure('Failed to load monster');
            case Success(value: final monsters):
              if (monsters.isEmpty) {
                return const Failure('No monsters available');
              }

              final rng = Random();
              final monster = monsters[rng.nextInt(monsters.length)];

              // Soldier rows store an empty imagePath; derive the class+level
              // asset path so the boss-phase portrait renders the sprite
              // instead of falling back to a letter.
              final hydratedSoldier = soldier.imagePath.isNotEmpty
                  ? soldier
                  : soldier.copyWith(
                      imagePath: SoldierStatsService.getImagePath(
                        soldier.soldierClass,
                        soldier.level,
                      ),
                    );

              final playerUnit = _battleSetupService.soldierToBattleUnit(
                soldier: hydratedSoldier,
                position: FormationPosition.front,
                habitHpPercent: 1,
              );

              final powerScalar =
                  _habitTimerMonsterMinScalar +
                  rng.nextDouble() *
                      (_habitTimerMonsterMaxScalar -
                          _habitTimerMonsterMinScalar);

              final levelBonus = rng.nextInt(
                _habitTimerMonsterMaxLevelBonus + 1,
              );

              final enemyUnit = _battleSetupService.monsterToBattleUnit(
                monster: monster,
                level: soldier.level + levelBonus,
                position: FormationPosition.front,
                powerScalar: powerScalar,
                random: rng,
              );

              return Success(
                HabitTimerBattleSetup(
                  playerUnit: playerUnit,
                  enemyUnit: enemyUnit,
                ),
              );
          }
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to set up habit timer battle';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
