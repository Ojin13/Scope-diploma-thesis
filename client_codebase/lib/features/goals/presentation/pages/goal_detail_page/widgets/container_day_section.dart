import 'package:flutter/material.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/presentation/widgets/goal_guided_journals_section.dart';
import 'package:scope/features/goals/presentation/widgets/goal_infocards_section.dart';
import 'package:scope/features/goals/presentation/widgets/goal_linked_habits_section.dart';
import 'package:scope/features/tasks/presentation/widgets/task_tree.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class ContainerDaySection extends StatelessWidget {
  const ContainerDaySection({
    required this.containerGoal,
    required this.siblingSubGoals,
    super.key,
  });

  final Goal containerGoal;
  final List<Goal> siblingSubGoals;

  bool get _isLocked => !containerGoal.isAccessible(siblingSubGoals);

  @override
  Widget build(BuildContext context) {
    final day = containerGoal.timePeriod.timeValue;
    final tasks = containerGoal.connectedTasks
        .where((t) => !t.isDeleted)
        .toList();
    final infocards = containerGoal.connectedInfocards
        .where((ic) => !ic.isDeleted)
        .toList();

    return Opacity(
      opacity: _isLocked ? 0.5 : 1.0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDayHeader(context, day),
          if (!_isLocked) ...[
            if (tasks.isNotEmpty)
              for (var i = 0; i < tasks.length; i++)
                TaskTree(
                  timePeriodType: tasks[i].timePeriod.timePeriodType,
                  task: tasks[i],
                  date: tasks[i].timePeriod.timeValue,
                  skipCrossTimePeriodSubtasks: false,
                  isLastInList: i == tasks.length - 1,
                ),
            if (containerGoal.premadeGoalId != null)
              GoalLinkedHabitsSection(goal: containerGoal),
            if (infocards.isNotEmpty) GoalInfocardsSection(goal: containerGoal),
            if (containerGoal.connectedGuidedJournals.isNotEmpty)
              GoalGuidedJournalsSection(goal: containerGoal),
          ],
        ],
      ),
    );
  }

  Widget _buildDayHeader(BuildContext context, DateTime day) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(),
          Row(
            children: [
              if (_isLocked) ...[
                const AppIcon(
                  icon: Icons.lock_outline_rounded,
                  size: 14,
                  color: AppColorType.textDark,
                ),
                const SizedBox(width: AppSpacing.xs),
              ] else if (containerGoal.isCompleted) ...[
                const AppIcon(
                  icon: Icons.check_circle_outline_rounded,
                  size: 14,
                  color: AppColorType.primary,
                ),
                const SizedBox(width: AppSpacing.xs),
              ],
              Expanded(
                child: AppText.medium(
                  '${day.getDayName()}, ${day.toReadableDate()}',
                  boldText: true,
                  colorType: _isLocked
                      ? AppColorType.textDark
                      : AppColorType.textLight,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
