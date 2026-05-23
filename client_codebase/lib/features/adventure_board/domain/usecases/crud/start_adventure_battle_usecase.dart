import 'dart:async';
import 'dart:math';

import 'package:injectable/injectable.dart';
import 'package:scope/features/adventure_board/domain/repository/adventure_quest_monster_repository.dart';
import 'package:scope/features/adventure_board/domain/repository/adventure_quest_repository.dart';
import 'package:scope/features/adventure_board/domain/usecases/dto/start_adventure_battle_dto.dart';
import 'package:scope/features/battle/domain/models/battle_session.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/services/battle_loading_service.dart';
import 'package:scope/features/battle/domain/services/battle_real_life_stats_service.dart';
import 'package:scope/features/battle/domain/services/battle_setup_service.dart';
import 'package:scope/features/battle/domain/usecases/dto/squad_load_result.dart';
import 'package:scope/features/monsters/domain/models/premade_monster.dart';
import 'package:scope/features/monsters/domain/repository/premade_monster_repository.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class StartAdventureBattleUseCase
    implements UseCase<BattleSession, StartAdventureBattleDto> {
  StartAdventureBattleUseCase(
    this._adventureQuestRepository,
    this._battleSetupService,
    this._battleLoadingService,
    this._adventureQuestMonsterRepository,
    this._premadeMonsterRepository,
    this._battleRealLifeStatsService,
    this._analyticsService,
  );

  final AdventureQuestRepository _adventureQuestRepository;
  final BattleSetupService _battleSetupService;
  final BattleLoadingService _battleLoadingService;
  final AdventureQuestMonsterRepository _adventureQuestMonsterRepository;
  final PremadeMonsterRepository _premadeMonsterRepository;
  final BattleRealLifeStatsService _battleRealLifeStatsService;
  final AnalyticsService _analyticsService;

  @override
  Future<Result<BattleSession>> call(StartAdventureBattleDto dto) async {
    LoggerService.logDebug(
      'StartAdventureBattleUseCase: starting battle questId=${dto.questId} '
      'playerSoldierCount=${dto.soldierIds.length}',
    );
    try {
      final questResult = await _adventureQuestRepository.getById(dto.questId);
      switch (questResult) {
        case Failure(:final message):
          LoggerService.logError(
            'Failed to load quest ${dto.questId}: $message',
          );
          return const Failure('Failed to load quest');
        case Success(:final value):
          final quest = value;

          final currentUser = await _battleLoadingService.loadCurrentUser();
          if (currentUser == null) {
            return const Failure('Failed to load current user');
          }

          final avatarLevel =
              quest.avatarLevelAtActivation ??
              AvatarStatsService.calculateLevel(currentUser);

          RealLifeStats? realLifeStats;
          var playerUnits = <BattleUnit>[];

          if (quest.hasSoldierPhase && dto.soldierIds.isNotEmpty) {
            final soldierLoadResult = await _battleLoadingService
                .loadPlayerSoldiers(dto.soldierIds);
            if (soldierLoadResult == null) {
              return const Failure('Failed to load soldiers');
            }
            playerUnits = soldierLoadResult.battleUnits;

            // real life stats drive zone modifiers in the boss phase
            realLifeStats = _battleRealLifeStatsService
                .computeFromCompletionLogs(
                  registrationDate: currentUser.createdAt,
                  completionLogs: soldierLoadResult.completionLogs,
                );
          } else {
            // boss-only quests still need real life stats from habits
            realLifeStats =
                await _battleRealLifeStatsService.computeFromRepositories(
                  registrationDate: currentUser.createdAt,
                ) ??
                RealLifeStats.empty();
          }

          final rng = Random();

          final soldierLevels = playerUnits.map((u) => u.level ?? 1).toList();
          final squadData = await _loadSquadMonsters(
            questId: quest.id,
            avatarLevel: avatarLevel,
            soldierLevels: soldierLevels,
            rng: rng,
          );
          if (squadData == null) {
            return const Failure('Failed to load enemy monsters');
          }

          LoggerService.logDebug(
            'StartAdventureBattleUseCase: loaded enemies questId=${quest.id} '
            'enemyUnitCount=${squadData.enemyUnits.length} '
            'hasBoss=${squadData.bossMonster != null} '
            'hasSoldierPhase=${quest.hasSoldierPhase}',
          );

          // boss level jitters by -1/0/+1, floored at 1
          final bossLevel = max(1, avatarLevel + rng.nextInt(3) - 1);

          final engine = _battleSetupService.createEngine(
            playerUnits: playerUnits,
            enemyUnits: squadData.enemyUnits,
          );

          unawaited(
            _analyticsService.logEvent(
              AnalyticsEvent.battleStarted(
                source: EventBattleSource.quest,
                squadSize: playerUnits.length,
                avatarLevel: avatarLevel,
              ),
            ),
          );

          return Success(
            BattleSession(
              engine: engine,
              playerUnits: playerUnits,
              currentUser: currentUser,
              bossMonster: squadData.bossMonster,
              bossLevel: bossLevel,
              bossPowerScalar: squadData.bossPowerScalar,
              realLifeStats: realLifeStats,
              hasSoldierPhase: quest.hasSoldierPhase,
              questImagePath: quest.journeyImagePath,
              adventureQuest: quest,
            ),
          );
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to start adventure battle';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  // soft average of soldier levels with a 60% of top-soldier floor,
  // stops a single high level carry from trivializing the fight.
  // balance ratio is applied later inside EncounterBudgetService.
  int _effectiveMonsterLevel(List<int> soldierLevels, int avatarLevel) {
    if (soldierLevels.isEmpty) return max(1, avatarLevel ~/ 2);

    final avg = soldierLevels.reduce((a, b) => a + b) / soldierLevels.length;
    final minLevel = soldierLevels.reduce(min);
    final maxLevel = soldierLevels.reduce(max);
    final softAvg = (0.7 * avg + 0.3 * minLevel).round();
    final floor = (0.6 * maxLevel).round();
    return max(1, max(softAvg, floor));
  }

  Future<SquadLoadResult?> _loadSquadMonsters({
    required String questId,
    required int avatarLevel,
    required List<int> soldierLevels,
    required Random rng,
  }) async {
    final questMonstersResult = await _adventureQuestMonsterRepository
        .getSnapshot();
    switch (questMonstersResult) {
      case Failure(:final message):
        LoggerService.logError(
          'Failed to load adventure quest monsters: $message',
        );
        return null;
      case Success(value: final allQuestMonsters):
        final questMonsters =
            allQuestMonsters
                .where((m) => m.adventureQuestId == questId)
                .toList()
              ..sort((a, b) => a.position.compareTo(b.position));

        final enemyUnits = <BattleUnit>[];
        PremadeMonster? bossMonster;
        var bossPowerScalar = 1.0;

        for (final member in questMonsters) {
          final monsterResult = await _premadeMonsterRepository.getById(
            member.premadeMonsterId,
          );
          switch (monsterResult) {
            case Failure(:final message):
              LoggerService.logError(
                'Failed to load monster ${member.premadeMonsterId}: $message',
              );
              return null;
            case Success(value: final monster):
              if (member.isBoss) {
                bossMonster = monster;
                bossPowerScalar = member.powerScalar;
              } else {
                final baseLevel = _effectiveMonsterLevel(
                  soldierLevels,
                  avatarLevel,
                );
                final monsterLevel = max(
                  1,
                  baseLevel + rng.nextInt(3) - 1,
                );

                enemyUnits.add(
                  _battleSetupService.monsterToBattleUnit(
                    monster: monster,
                    level: monsterLevel,
                    powerScalar: member.powerScalar,
                    isBoss: member.isBoss,
                    position:
                        FormationPosition.values[member.position.clamp(
                          0,
                          FormationPosition.values.length - 1,
                        )],
                  ),
                );
              }
          }
        }

        return SquadLoadResult(
          enemyUnits: enemyUnits,
          bossMonster: bossMonster,
          bossPowerScalar: bossPowerScalar,
        );
    }
  }
}
