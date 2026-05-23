import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';

class QuestAddictChecker implements AchievementChecker {
  QuestAddictChecker({
    required this.definitionId,
    required this.requiredCompletions,
  });

  @override
  final String definitionId;

  final int requiredCompletions;

  @override
  AchievementTriggerType get triggerType =>
      AchievementTriggerType.questDataChanged;

  @override
  bool evaluate(AchievementTrigger trigger) {
    if (trigger is! QuestDataChangedTrigger) {
      return false;
    }

    final completionCount = trigger.quests
        .where((q) => !q.isDeleted && q.isVictory)
        .length;

    return completionCount >= requiredCompletions;
  }
}
