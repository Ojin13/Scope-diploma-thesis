import 'dart:async';
import 'dart:math';

import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/domain/constants/battle_background_images.dart';
import 'package:scope/features/battle/domain/models/battle_session.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/services/battle_loading_service.dart';
import 'package:scope/features/battle/domain/services/battle_real_life_stats_service.dart';
import 'package:scope/features/battle/domain/services/battle_setup_service.dart';
import 'package:scope/features/battle/domain/usecases/dto/squad_load_result.dart';
import 'package:scope/features/battle/domain/usecases/dto/start_battle_dto.dart';
import 'package:scope/features/monsters/domain/models/premade_monster.dart';
import 'package:scope/features/monsters/domain/repository/premade_dungeon_encounter_repository.dart';
import 'package:scope/features/monsters/domain/repository/premade_dungeon_monster_repository.dart';
import 'package:scope/features/monsters/domain/repository/premade_dungeon_repository.dart';
import 'package:scope/features/monsters/domain/repository/premade_monster_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

export 'package:scope/features/battle/domain/models/battle_session.dart';

// Loads data from repositories, converts entities to BattleUnits, and creates a ready-to-use
// BattleSession. Entry point: from the goal detail page, passing dungeon ID and squad index.
// (Technical Design Section 16, Question 4)
@injectable
class StartBattleUseCase implements UseCase<BattleSession, StartBattleDto> {
  StartBattleUseCase(
    this._battleSetupService,
    this._battleLoadingService,
    this._premadeDungeonEncounterRepository,
    this._premadeDungeonMonsterRepository,
    this._premadeMonsterRepository,
    this._premadeDungeonRepository,
    this._battleRealLifeStatsService,
    this._analyticsService,
  );

  final BattleSetupService _battleSetupService;
  final BattleLoadingService _battleLoadingService;
  final PremadeDungeonEncounterRepository _premadeDungeonEncounterRepository;
  final PremadeDungeonMonsterRepository _premadeDungeonMonsterRepository;
  final PremadeMonsterRepository _premadeMonsterRepository;
  final PremadeDungeonRepository _premadeDungeonRepository;
  final BattleRealLifeStatsService _battleRealLifeStatsService;
  final AnalyticsService _analyticsService;

  @override
  Future<Result<BattleSession>> call(StartBattleDto dto) async {
    LoggerService.logDebug(
      'StartBattleUseCase: starting battle dungeonId=${dto.dungeonId} '
      'squadIndex=${dto.squadIndex} soldierCount=${dto.soldierIds.length}',
    );
    try {
      final currentUser = await _battleLoadingService.loadCurrentUser();
      if (currentUser == null) {
        return const Failure('Failed to load current user');
      }

      final soldierLoadResult = await _battleLoadingService.loadPlayerSoldiers(
        dto.soldierIds,
      );
      if (soldierLoadResult == null) {
        return const Failure('Failed to load soldiers');
      }

      final realLifeStats = _battleRealLifeStatsService
          .computeFromCompletionLogs(
            registrationDate: currentUser.createdAt,
            completionLogs: soldierLoadResult.completionLogs,
          );

      final avatarLevel = AvatarStatsService.calculateLevel(currentUser);

      final squadData = await _loadSquadMonsters(
        dungeonId: dto.dungeonId,
        squadIndex: dto.squadIndex,
        avatarLevel: avatarLevel,
      );
      if (squadData == null) {
        return const Failure('Failed to load enemy monsters');
      }

      String? backgroundPath;
      final dungeonResult = await _premadeDungeonRepository.getById(
        dto.dungeonId,
      );
      if (dungeonResult is Success) {
        backgroundPath = getBattleBackgroundPath(
          dungeonResult.getValue()!.backgroundImageIndex,
        );
      }

      final engine = _battleSetupService.createEngine(
        playerUnits: soldierLoadResult.battleUnits,
        enemyUnits: squadData.enemyUnits,
      );

      unawaited(
        _analyticsService.logEvent(
          AnalyticsEvent.battleStarted(
            source: EventBattleSource.dungeon,
            squadSize: soldierLoadResult.battleUnits.length,
            avatarLevel: avatarLevel,
          ),
        ),
      );

      return Success(
        BattleSession(
          engine: engine,
          playerUnits: soldierLoadResult.battleUnits,
          currentUser: currentUser,
          bossMonster: squadData.bossMonster,
          bossLevel: squadData.bossLevel,
          bossPowerScalar: squadData.bossPowerScalar,
          realLifeStats: realLifeStats,
          questImagePath: backgroundPath,
        ),
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to start battle';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  Future<SquadLoadResult?> _loadSquadMonsters({
    required String dungeonId,
    required int squadIndex,
    required int avatarLevel,
  }) async {
    final encountersResult = await _premadeDungeonEncounterRepository
        .getByDungeonId(dungeonId);
    switch (encountersResult) {
      case Failure(:final message):
        LoggerService.logError(
          'Failed to load dungeon encounters: $message',
        );
        return null;
      case Success(value: final encounters):
        if (squadIndex >= encounters.length) {
          LoggerService.logError(
            'Squad index $squadIndex out of range '
            '(dungeon $dungeonId has ${encounters.length} encounters)',
          );
          return null;
        }

        final targetEncounter = encounters[squadIndex];

        final dungeonMonstersResult = await _premadeDungeonMonsterRepository
            .getByEncounterId(targetEncounter.id);
        switch (dungeonMonstersResult) {
          case Failure(:final message):
            LoggerService.logError(
              'Failed to load dungeon monsters: $message',
            );
            return null;
          case Success(value: final dungeonMonsters):
            final enemyUnits = <BattleUnit>[];
            PremadeMonster? bossMonster;
            int? bossLevel;
            var bossPowerScalar = 1.0;

            for (final dungeonMonster in dungeonMonsters) {
              final monsterResult = await _premadeMonsterRepository.getById(
                dungeonMonster.premadeMonsterId,
              );
              switch (monsterResult) {
                case Failure(:final message):
                  LoggerService.logError(
                    'Failed to load monster '
                    '${dungeonMonster.premadeMonsterId}: $message',
                  );
                  return null;
                case Success(value: final monster):
                  if (dungeonMonster.isBoss) {
                    bossMonster = monster;
                    final rng = Random();
                    bossLevel = dungeonMonster.level == 0
                        ? max(1, avatarLevel + rng.nextInt(3) - 1)
                        : dungeonMonster.level;
                    bossPowerScalar = dungeonMonster.powerScalar;
                  } else {
                    enemyUnits.add(
                      _battleSetupService.monsterToBattleUnit(
                        monster: monster,
                        level: dungeonMonster.level,
                        powerScalar: dungeonMonster.powerScalar,
                        isBoss: dungeonMonster.isBoss,
                        position:
                            FormationPosition.values[dungeonMonster.position
                                .clamp(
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
              bossLevel: bossLevel,
              bossPowerScalar: bossPowerScalar,
            );
        }
    }
  }
}
