import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope/features/battle/domain/models/battle_event.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';

class NukeChecker implements AchievementChecker {
  @override
  String get definitionId => DefaultDbData.achievementNukeId;

  @override
  AchievementTriggerType get triggerType =>
      AchievementTriggerType.battleCompleted;

  @override
  bool evaluate(AchievementTrigger trigger) {
    if (trigger is! BattleCompletedTrigger) {
      return false;
    }
    if (!trigger.isVictory || trigger.hasBossPhase) {
      return false;
    }

    // consecutive damage events from one attacker count as a single action
    String? currentAttacker;
    var killsInAction = 0;
    var hitsInAction = 0;

    for (final event in trigger.events) {
      if (event is DamageDealt) {
        if (event.attackerId != currentAttacker) {
          currentAttacker = event.attackerId;
          killsInAction = 0;
          hitsInAction = 0;
        }
        hitsInAction++;
        if (event.isKillShot) {
          killsInAction++;
        }

        if (killsInAction >= 3 && killsInAction == hitsInAction) {
          return true;
        }
      } else {
        // any other event breaks the action chain
        currentAttacker = null;
        killsInAction = 0;
        hitsInAction = 0;
      }
    }

    return false;
  }
}
