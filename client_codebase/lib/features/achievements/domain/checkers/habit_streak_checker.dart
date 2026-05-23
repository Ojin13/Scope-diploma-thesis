import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope/features/habits/domain/services/streak_service.dart';
import 'package:scope_core/scope_core.dart';

class HabitStreakChecker implements AchievementChecker {
  HabitStreakChecker({
    required this.definitionId,
    required this.requiredStreak,
  });

  @override
  final String definitionId;

  final int requiredStreak;

  @override
  AchievementTriggerType get triggerType =>
      AchievementTriggerType.habitDataChanged;

  @override
  bool evaluate(AchievementTrigger trigger) {
    if (trigger is! HabitDataChangedTrigger) {
      return false;
    }

    final streakService = StreakService();

    return trigger.habits.any((habit) {
      if (habit.isDeleted) {
        return false;
      }

      final result = streakService.getCurrentStreak(habit);
      return switch (result) {
        Success(:final value) => value >= requiredStreak,
        Failure() => false,
      };
    });
  }
}
