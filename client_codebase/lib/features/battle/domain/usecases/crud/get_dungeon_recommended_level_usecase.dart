import 'dart:math';

import 'package:injectable/injectable.dart';
import 'package:scope/features/monsters/domain/repository/premade_dungeon_encounter_repository.dart';
import 'package:scope/features/monsters/domain/repository/premade_dungeon_monster_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@injectable
class GetDungeonRecommendedLevelUseCase {
  GetDungeonRecommendedLevelUseCase(
    this._dungeonEncounterRepository,
    this._dungeonMonsterRepository,
  );

  final PremadeDungeonEncounterRepository _dungeonEncounterRepository;
  final PremadeDungeonMonsterRepository _dungeonMonsterRepository;

  Future<int?> call(String dungeonId) async {
    try {
      final encountersResult = await _dungeonEncounterRepository.getByDungeonId(
        dungeonId,
      );

      switch (encountersResult) {
        case Failure(:final message):
          LoggerService.logError(
            'Failed to get dungeon encounters for dungeon $dungeonId: $message',
          );
          return null;
        case Success(:final value):
          if (value.isEmpty) return null;

          var maxLevel = 0;
          for (final encounter in value) {
            final monstersResult = await _dungeonMonsterRepository
                .getByEncounterId(encounter.id);

            switch (monstersResult) {
              case Failure(:final message):
                LoggerService.logError(
                  'Failed to get dungeon monsters for encounter '
                  '${encounter.id}: $message',
                );
                continue;
              case Success(:final value):
                for (final monster in value) {
                  if (monster.isBoss) continue;
                  maxLevel = max(maxLevel, monster.level);
                }
            }
          }

          return maxLevel > 0 ? maxLevel : null;
      }
    } on Exception catch (error, stackTrace) {
      LoggerService.logError(
        'Failed to compute recommended level for dungeon $dungeonId',
        error,
        stackTrace,
      );
      return null;
    }
  }
}
