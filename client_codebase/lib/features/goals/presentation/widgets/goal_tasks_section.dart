import 'package:flutter/material.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/tasks/presentation/widgets/task_list_with_creator.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/progress/app_progress_bar.dart';
import 'package:scope_design/widgets/sections/app_section_header.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class GoalTasksSection extends StatelessWidget {
  const GoalTasksSection({required this.goal, super.key});

  final Goal goal;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppSectionHeader(
          title: 'Linked Tasks',
          icon: Icons.task_alt_rounded,
          trailingAction: _buildProgressIndicator(),
        ),
        const SizedBox(height: AppSpacing.sm),
        if (goal.hasLinkedTasks) ...[
          _buildProgressBar(),
          const SizedBox(height: AppSpacing.md),
        ],
        TaskListWithCreator(
          timePeriodType: goal.timePeriod.timePeriodType,
          date: goal.timePeriod.timeValue,
          tasks: goal.connectedTasks,
          goalId: goal.id,
          skipCrossTimePeriodSubtasks: false,
        ),
      ],
    );
  }

  Widget _buildProgressIndicator() {
    if (!goal.hasLinkedTasks) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(left: AppSpacing.sm),
      child: AppText.small(
        '${goal.completedTaskCount}/${goal.totalTaskCount} completed',
        colorType: AppColorType.textLight,
      ),
    );
  }

  Widget _buildProgressBar() {
    return AppProgressBar(
      value: goal.completedTaskCount.toDouble(),
      maxValue: goal.totalTaskCount.toDouble(),
      height: 8,
      showLabel: false,
      showProgressDividers: false,
      useHpLikeColors: true,
    );
  }
}
