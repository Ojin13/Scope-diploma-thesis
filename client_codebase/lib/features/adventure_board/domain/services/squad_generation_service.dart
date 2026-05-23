import 'dart:math';

import 'package:injectable/injectable.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest_monster.dart';
import 'package:scope/features/adventure_board/domain/repository/adventure_quest_monster_repository.dart';
import 'package:scope/features/monsters/domain/models/premade_monster.dart';
import 'package:scope/features/monsters/domain/repository/premade_monster_repository.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quest_tier.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class SquadGenerationService {
  SquadGenerationService(
    this._premadeMonsterRepository,
    this._adventureQuestMonsterRepository,
  );

  final PremadeMonsterRepository _premadeMonsterRepository;
  final AdventureQuestMonsterRepository _adventureQuestMonsterRepository;

  // avatar class to the monster class that hard counters it
  static const _counterClasses = <AvatarClass, MonsterClassType>{
    AvatarClass.knight: MonsterClassType.magicalBeast,
    AvatarClass.wizard: MonsterClassType.flying,
  };

  // counter class is half as likely to be chosen as any other class
  static const double _counterClassWeight = 0.5;

  Future<Result<void>> generateMonstersForQuest({
    required String questId,
    required int avatarLevel,
    required AdventureQuestTier tier,
    required int maxSoldiers,
    AvatarClass? avatarClass,
    Random? random,
  }) async {
    final rng = random ?? Random();
    try {
      final userId = CurrentUserService.getCurrentUserOrThrow().uid;

      final snapshotResult = await _premadeMonsterRepository.getSnapshot();
      switch (snapshotResult) {
        case Failure(:final message):
          LoggerService.logError(
            'Failed to fetch premade monsters for squad generation',
            message,
          );
          return Failure(message);
        case Success(:final value):
          final eligible = value.where((m) => !m.isDeleted).toList();

          if (eligible.isEmpty) {
            const msg = 'No eligible monsters found for squad generation';
            LoggerService.logWarning(msg);
            return const Failure(msg);
          }

          final monsters = switch (tier) {
            AdventureQuestTier.bossFightOnly => _buildBossOnlySquad(
              eligible: eligible,
              questId: questId,
              userId: userId,
              avatarLevel: avatarLevel,
              avatarClass: avatarClass,
              rng: rng,
            ),
            AdventureQuestTier.multiPhase => _buildMultiPhaseSquad(
              eligible: eligible,
              questId: questId,
              userId: userId,
              avatarLevel: avatarLevel,
              maxSoldiers: maxSoldiers,
              avatarClass: avatarClass,
              rng: rng,
            ),
          };

          for (final monster in monsters) {
            final createResult = await _adventureQuestMonsterRepository.create(
              monster,
            );
            switch (createResult) {
              case Success():
                break;
              case Failure(:final message):
                LoggerService.logError(
                  'Failed to persist quest monster '
                  '(quest: $questId, premade: ${monster.premadeMonsterId})',
                  message,
                );
                return Failure(message);
            }
          }

          LoggerService.logDebug(
            'Generated ${monsters.length} monsters for quest $questId '
            '(tier: ${tier.name}, level: $avatarLevel)',
          );
          return const Success(null);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to generate monsters for quest';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  List<AdventureQuestMonster> _buildBossOnlySquad({
    required List<PremadeMonster> eligible,
    required String questId,
    required String userId,
    required int avatarLevel,
    required Random rng,
    AvatarClass? avatarClass,
  }) {
    final boss = _pickBoss(
      eligible: eligible,
      rng: rng,
      avatarClass: avatarClass,
    );
    return [
      _createMonster(
        premadeMonster: boss,
        questId: questId,
        userId: userId,
        // boss phase is 1v1 against the avatar, so full avatar level
        level: avatarLevel,
        position: 0,
        isBoss: true,
        powerScalar: 1,
      ),
    ];
  }

  List<AdventureQuestMonster> _buildMultiPhaseSquad({
    required List<PremadeMonster> eligible,
    required String questId,
    required String userId,
    required int avatarLevel,
    required int maxSoldiers,
    required Random rng,
    AvatarClass? avatarClass,
  }) {
    final picked = <PremadeMonster>[];

    // one regular per soldier slot so player is never outnumbered by their cap
    final regulars = _pickRegularsWithVariety(
      eligible: eligible,
      count: maxSoldiers,
      rng: rng,
    );
    picked.addAll(regulars);

    final remaining = eligible.where((m) => !picked.contains(m)).toList();
    final bossPool = remaining.isNotEmpty ? remaining : eligible;
    final boss = _pickBoss(
      eligible: bossPool,
      rng: rng,
      avatarClass: avatarClass,
    );
    picked.add(boss);

    final monsters = <AdventureQuestMonster>[];

    // stored level is a display hint only, real level is recomputed at battle start
    final soldierBaseLevel = max(1, avatarLevel ~/ 2);

    for (var i = 0; i < regulars.length; i++) {
      final level = (soldierBaseLevel + rng.nextInt(3) - 1).clamp(1, 999);
      monsters.add(
        _createMonster(
          premadeMonster: regulars[i],
          questId: questId,
          userId: userId,
          level: level,
          position: i,
          isBoss: false,
          powerScalar: 1,
        ),
      );
    }

    // boss is 1v1 against the avatar, full avatar level
    monsters.add(
      _createMonster(
        premadeMonster: boss,
        questId: questId,
        userId: userId,
        level: avatarLevel,
        position: 3,
        isBoss: true,
        powerScalar: 1,
      ),
    );

    return monsters;
  }

  // tries to include at least 2 distinct monster classes for variety
  List<PremadeMonster> _pickRegularsWithVariety({
    required List<PremadeMonster> eligible,
    required int count,
    required Random rng,
  }) {
    if (eligible.length <= count) {
      return List.of(eligible);
    }

    final picked = <PremadeMonster>[];
    final remaining = List.of(eligible);

    final first = remaining.removeAt(rng.nextInt(remaining.length));
    picked.add(first);

    // prefer a different class for the second pick
    final differentClass = remaining
        .where((m) => m.monsterClass != first.monsterClass)
        .toList();
    if (differentClass.isNotEmpty) {
      final second = differentClass[rng.nextInt(differentClass.length)];
      remaining.remove(second);
      picked.add(second);
    } else {
      final second = remaining.removeAt(rng.nextInt(remaining.length));
      picked.add(second);
    }

    while (picked.length < count && remaining.isNotEmpty) {
      final next = remaining.removeAt(rng.nextInt(remaining.length));
      picked.add(next);
    }

    return picked;
  }

  // shamans are excluded, their support profile trivializes 1v1 boss fights.
  // the hard counter class gets halved weight so worst matchups stay rare.
  PremadeMonster _pickBoss({
    required List<PremadeMonster> eligible,
    required Random rng,
    AvatarClass? avatarClass,
  }) {
    final bossEligible = eligible
        .where((m) => m.monsterClass != MonsterClassType.shaman)
        .toList();
    final pool = bossEligible.isNotEmpty ? bossEligible : eligible;

    final counterClass = avatarClass != null
        ? _counterClasses[avatarClass]
        : null;

    if (counterClass == null) {
      return pool[rng.nextInt(pool.length)];
    }

    final weights = <double>[
      for (final m in pool)
        m.monsterClass == counterClass ? _counterClassWeight : 1.0,
    ];
    final totalWeight = weights.reduce((a, b) => a + b);
    var roll = rng.nextDouble() * totalWeight;
    for (var i = 0; i < pool.length; i++) {
      roll -= weights[i];
      if (roll <= 0) {
        return pool[i];
      }
    }
    return pool.last;
  }

  AdventureQuestMonster _createMonster({
    required PremadeMonster premadeMonster,
    required String questId,
    required String userId,
    required int level,
    required int position,
    required bool isBoss,
    required double powerScalar,
  }) {
    return AdventureQuestMonster(
      id: createUuid(),
      adventureQuestId: questId,
      premadeMonsterId: premadeMonster.id,
      userId: userId,
      level: level,
      position: position,
      isBoss: isBoss,
      powerScalar: powerScalar,
    );
  }
}
