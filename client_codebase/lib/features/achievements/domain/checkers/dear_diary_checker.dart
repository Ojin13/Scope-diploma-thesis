import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';

class DearDiaryChecker implements AchievementChecker {
  DearDiaryChecker({
    required this.definitionId,
    required this.requiredEntries,
  });

  @override
  final String definitionId;

  final int requiredEntries;

  @override
  AchievementTriggerType get triggerType =>
      AchievementTriggerType.journalDataChanged;

  @override
  bool evaluate(AchievementTrigger trigger) {
    if (trigger is! JournalDataChangedTrigger) {
      return false;
    }

    final entryCount = trigger.entries
        .where((entry) => !entry.isDeleted)
        .length;

    return entryCount >= requiredEntries;
  }
}
