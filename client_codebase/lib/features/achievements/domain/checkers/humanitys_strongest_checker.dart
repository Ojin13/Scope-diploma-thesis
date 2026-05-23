import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope/features/battle/domain/models/battle_event.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';

// true one-shot kill from full hp in a 3v3 soldier phase, no prior dot or hits
class HumanitysStrongestChecker implements AchievementChecker {
  @override
  String get definitionId => DefaultDbData.achievementHumanitysStrongestId;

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

    final damagedTargets = <String>{};

    for (final event in trigger.events) {
      if (event is DamageDealt) {
        if (event.isKillShot && !damagedTargets.contains(event.targetId)) {
          return true;
        }
        if (event.damage > 0) {
          damagedTargets.add(event.targetId);
        }
      } else if (event is EffectTriggered &&
          event.damage != null &&
          event.damage! > 0) {
        damagedTargets.add(event.unitId);
      }
    }

    return false;
  }
}
