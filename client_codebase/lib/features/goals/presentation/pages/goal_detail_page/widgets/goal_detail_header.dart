import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_compact_progress_bar.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_dropdown_tasks_section.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_header_editor.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_period_range_label.dart';
import 'package:scope/features/goals/presentation/widgets/goal_guided_journals_section.dart';
import 'package:scope/features/goals/presentation/widgets/goal_infocards_section.dart';
import 'package:scope/features/goals/presentation/widgets/goal_linked_habits_section.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';

class GoalDetailHeader extends StatelessWidget {
  const GoalDetailHeader({
    required this.goal,
    required this.hasChildPeriodList,
    super.key,
  });

  final Goal goal;
  final bool hasChildPeriodList;

  bool get _isPremade => goal.premadeGoalId != null;

  @override
  Widget build(BuildContext context) {
    final premadeGoals = context.read<GoalBloc>().state.premadeGoals;
    final totalItems = goal.fullHierarchicalTotalItemCount(premadeGoals);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _BannerImage(goal: goal),
        const SizedBox(height: AppSpacing.sm),
        GoalPeriodRangeLabel(goal: goal),
        const SizedBox(height: AppSpacing.xxs),
        GoalHeaderEditor(goal: goal),
        const SizedBox(height: AppSpacing.sm),
        if (_isPremade && totalItems > 0) ...[
          GoalCompactProgressBar(goal: goal),
          const SizedBox(height: AppSpacing.smx),
        ],
        if (_isPremade) ...[
          const SizedBox(height: AppSpacing.md),
          GoalLinkedHabitsSection(goal: goal),
        ],
        // shared section so task rendering rules live in one place
        GoalDropdownTasksSection(goal: goal),
        if (goal.connectedInfocards.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          GoalInfocardsSection(goal: goal),
        ],
        if ((!goal.isContainer ||
                goal.timePeriod.timePeriodType == TimePeriodType.day) &&
            !goal.isRootParent &&
            goal.shouldShowGuidedJournals) ...[
          const SizedBox(height: AppSpacing.lg),
          GoalGuidedJournalsSection(goal: goal),
        ],
        if (hasChildPeriodList) const SizedBox(height: AppSpacing.sm),
      ],
    );
  }
}

class _BannerImage extends StatelessWidget {
  const _BannerImage({required this.goal});
  final Goal goal;

  @override
  Widget build(BuildContext context) {
    // premade goals already render the image as the page hero
    if (goal.imagePath == null || goal.premadeGoalId != null) {
      return const SizedBox.shrink();
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.baseRadius),
      child: Image.asset(
        goal.imagePath!,
        width: double.infinity,
        height: 150,
        fit: BoxFit.cover,
      ),
    );
  }
}
