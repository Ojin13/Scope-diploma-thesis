import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';

class TaskmasterChecker implements AchievementChecker {
  TaskmasterChecker({
    required this.definitionId,
    required this.requiredCompletions,
  });

  @override
  final String definitionId;

  final int requiredCompletions;

  @override
  AchievementTriggerType get triggerType =>
      AchievementTriggerType.taskDataChanged;

  @override
  bool evaluate(AchievementTrigger trigger) {
    if (trigger is! TaskDataChangedTrigger) {
      return false;
    }

    final completedCount = trigger.tasks
        .where((t) => !t.isDeleted && t.isCompleted)
        .length;

    return completedCount >= requiredCompletions;
  }
}
