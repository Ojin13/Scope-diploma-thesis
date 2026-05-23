import 'package:flutter/material.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class ConnectedGoalsSection extends StatelessWidget {
  const ConnectedGoalsSection({
    required this.goals,
    required this.timePeriodType,
    super.key,
  });

  final List<Goal> goals;
  final TimePeriodType timePeriodType;

  @override
  Widget build(BuildContext context) {
    // daily goals are containers, not user-facing
    if (timePeriodType == TimePeriodType.day) {
      return const SizedBox.shrink();
    }

    final visibleGoals = goals
        .where(
          (g) => !g.isContainer && g.displayName.isNotEmpty,
        )
        .toList();

    if (visibleGoals.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText.small(
            'Goals for this ${getTimePeriodName(timePeriodType)}',
            boldText: true,
            colorType: AppColorType.textLight,
          ),
          const SizedBox(height: AppSpacing.sm),
          ...visibleGoals.map(
            (goal) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: _ConnectedGoalCard(goal: goal),
            ),
          ),
        ],
      ),
    );
  }
}

class _ConnectedGoalCard extends StatelessWidget {
  const _ConnectedGoalCard({required this.goal});

  final Goal goal;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      onTap: () =>
          GoalDetailRoute(goalId: goal.navigableGoal.id).push<void>(context),
      backgroundColor: AppColorType.inputColor,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 10,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Row(
              children: [
                AppIcon(
                  icon: Icons.flag_outlined,
                  size: AppSpacing.md,
                  color: goal.isCompleted
                      ? AppColorType.progressGreen
                      : AppColorType.secondary,
                ),
                const SizedBox(width: AppSpacing.sm),
                Flexible(
                  child: AppText.medium(
                    goal.displayName,
                    colorType: AppColorType.textLight,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          const AppIcon(
            icon: Icons.chevron_right_rounded,
            size: AppSpacing.mdx,
            color: AppColorType.textDark,
          ),
        ],
      ),
    );
  }
}
