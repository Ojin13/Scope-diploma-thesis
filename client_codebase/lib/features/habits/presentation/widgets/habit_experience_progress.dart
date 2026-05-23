import 'package:flutter/material.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/services/experience_service.dart';
import 'package:scope_design/scope_design.dart';

class HabitExperienceProgress extends StatelessWidget {
  const HabitExperienceProgress({required this.habit, super.key});
  final Habit habit;

  @override
  Widget build(BuildContext context) {
    final currentLevel = habit.getHabitLevel();
    final totalExp = habit.getTotalExperience();
    final currentLevelExp = ExperienceService.calculateExpForLevel(
      currentLevel,
    );

    final nextLevelExp = ExperienceService.calculateExpForLevel(
      currentLevel + 1,
    );

    return AppProgressBar(
      value: (totalExp - currentLevelExp).toDouble(),
      maxValue: (nextLevelExp - currentLevelExp).toDouble(),
      height: 10,
      labelAbove: true,
      customLabel: Row(
        children: [
          AppText.medium(
            habit.isBadHabit ? 'Demon Experience' : 'Experience',
            colorType: AppColorType.textLight,
          ),

          const SizedBox(width: AppSpacing.xxs),

          AppTooltip(
            message: habit.isBadHabit
                ? 'By completing bad habit, the demon behind that habit gets stronger (higher level) and therefore will be harder to get rid of. Avoid leveling up your demons.'
                : 'By completing good habits, you level up and gain skill points you can allocate to the habit companion to make them much stronger.',
            iconColor: AppColorType.textLight,
          ),
        ],
      ),
      trailingValue: true,
      foregroundColor: AppColorType.progressYellow,
      numberOfDividers: 0,
    );
  }
}
