import 'package:flutter/material.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/services/habit_icon_service.dart';
import 'package:scope/features/habits/presentation/extensions/habit_category_type_extensions.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class PremadeGoalHabitsPreview extends StatelessWidget {
  const PremadeGoalHabitsPreview({required this.premadeGoal, super.key});

  final PremadeGoal premadeGoal;

  @override
  Widget build(BuildContext context) {
    // dedupe habits across the tree
    final seenHabitIds = <String>{};
    final rootGoalHabits = premadeGoal.connectedHabits.where((habit) {
      return seenHabitIds.add(habit.id);
    }).toList();

    final subGoalEntries = <Widget>[];
    for (final subGoal in premadeGoal.subGoals) {
      final uniqueHabits = subGoal.connectedHabits.where((habit) {
        return seenHabitIds.add(habit.id);
      }).toList();
      if (uniqueHabits.isEmpty) continue;
      subGoalEntries
        ..add(_buildSubGoalHeader(subGoal))
        ..addAll(uniqueHabits.map(_buildHabitItem));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.body('Linked habits', boldText: true, bigBody: true),
        const SizedBox(height: AppSpacing.sm),
        if (rootGoalHabits.isNotEmpty) ...[
          ...rootGoalHabits.map(_buildHabitItem),
        ],
        ...subGoalEntries,
      ],
    );
  }

  Widget _buildSubGoalHeader(PremadeGoal subGoal) {
    return Padding(
      padding: const EdgeInsets.only(
        top: AppSpacing.sm,
        bottom: AppSpacing.xs,
      ),
      child: Row(
        children: [
          const AppIcon(
            icon: Icons.subdirectory_arrow_right_rounded,
            size: 16,
            color: AppColorType.textLight,
          ),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: AppText.medium(
              subGoal.name,
              boldText: true,
              colorType: AppColorType.textLight,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHabitItem(PremadeHabit habit) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: AppContainer(
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: Row(
          children: [
            AppIcon(
              icon: HabitIconService.getIconData(habit.habitIcon),
              size: 32,
              color: AppColorType.ternary,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.body(
                    habit.name,
                    boldText: true,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (habit.description.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.xxs),
                    AppText.small(
                      habit.description,
                      colorType: AppColorType.textLight,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            AppContainer(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.smx,
                vertical: AppSpacing.xxs,
              ),
              backgroundColor: AppColorType.secondaryTransparent,
              child: AppText.small(
                habit.categoryType.displayName,
                colorType: AppColorType.secondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
