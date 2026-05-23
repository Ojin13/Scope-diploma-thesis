import 'package:flutter/material.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/presentation/widgets/sub_goal_tile.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';
import 'package:scope_design/widgets/progress/app_progress_bar.dart';
import 'package:scope_design/widgets/sections/app_section_header.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class SubGoalsSection extends StatelessWidget {
  const SubGoalsSection({required this.parentGoal, super.key});

  final Goal parentGoal;

  @override
  Widget build(BuildContext context) {
    final subGoals = parentGoal.subGoals;
    final completedCount = parentGoal.completedSubGoalCount;
    final totalCount = subGoals.length;
    final progress = parentGoal.subGoalProgressFraction;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: AppSectionHeader(
                title: 'Sub-Goals',
                icon: Icons.checklist_rounded,
              ),
            ),
            if (totalCount > 0) ...[
              AppText.small(
                '$completedCount / $totalCount',
                colorType: AppColorType.textLight,
              ),
            ],
          ],
        ),
        if (totalCount > 0) ...[
          const SizedBox(height: AppSpacing.sm),
          AppProgressBar(
            value: completedCount.toDouble(),
            maxValue: totalCount.toDouble(),
            foregroundColor: progress >= 1.0
                ? AppColorType.primary
                : AppColorType.secondary,
            showLabel: false,
            height: 8,
            showProgressDividers: false,
          ),
        ],
        const SizedBox(height: AppSpacing.md),
        if (subGoals.isEmpty) ...[
          _buildEmptyState(context),
        ] else ...[
          _buildSubGoalsList(context, subGoals),
          const SizedBox(height: AppSpacing.md),
          _buildAddButton(context),
        ],
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Column(
      children: [
        AppText.body(
          'Break down your goal into smaller steps.',
          colorType: AppColorType.textLight,
        ),
        const SizedBox(height: AppSpacing.md),
        _buildAddButton(context),
      ],
    );
  }

  Widget _buildSubGoalsList(BuildContext context, List<Goal> subGoals) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: subGoals.length,
      itemBuilder: (context, index) {
        final subGoal = subGoals[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: SubGoalTile(subGoal: subGoal, siblingSubGoals: subGoals),
        );
      },
    );
  }

  Widget _buildAddButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: AppButton.text(
        text: 'Add Sub-Goal',
        icon: Icons.add_rounded,
        onPressed: () {
          const GoalCreationWizardRoute().push<void>(context);
        },
      ),
    );
  }
}
