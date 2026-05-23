import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class GoalCompactProgressBar extends StatelessWidget {
  const GoalCompactProgressBar({required this.goal, super.key});

  final Goal goal;

  @override
  Widget build(BuildContext context) {
    final premadeGoals = context.read<GoalBloc>().state.premadeGoals;
    final totalItems = goal.fullHierarchicalTotalItemCount(premadeGoals);
    if (totalItems <= 0) return const SizedBox.shrink();

    final progressFraction = goal.fullHierarchicalProgressFraction(
      premadeGoals,
    );

    return AppProgressBar(
      value: progressFraction,
      maxValue: 1,
      label: 'Progress',
      labelAbove: true,
      trailingValue: true,
      height: 15,
      trailingValueAsPercentage: true,
      showProgressDividers: false,
      foregroundColor: AppColorType.ternaryDeep,
      backgroundColor: AppColorType.black,
      customLabel: Row(
        children: [
          const AppIcon(
            icon: Icons.emoji_events_rounded,
            size: 15,
            color: AppColorType.textDark,
          ),
          const SizedBox(width: AppSpacing.xs),
          AppText.small(
            'Goal progress',
            boldText: true,
            colorType: AppColorType.textLight,
          ),
        ],
      ),
    );
  }
}
