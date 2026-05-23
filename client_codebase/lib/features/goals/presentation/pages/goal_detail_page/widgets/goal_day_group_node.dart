import 'package:flutter/material.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/presentation/widgets/task_list_with_creator.dart';
import 'package:scope/features/tasks/presentation/widgets/task_tree.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';

class GoalDayGroupNode extends StatelessWidget {
  const GoalDayGroupNode({
    required this.day,
    required this.tasks,
    super.key,
    this.goalId,
  });

  final DateTime day;
  final List<Task> tasks;

  // when set, shows an inline task creator linked to this goal
  final String? goalId;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Divider(),

              AppText.medium(
                '${day.getDayName()}, ${day.toReadableDate()}',
                boldText: true,
                colorType: AppColorType.textPrimary,
              ),
            ],
          ),
        ),
        AppContainer(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: Column(
            children: [
              if (goalId != null)
                TaskListWithCreator(
                  timePeriodType: TimePeriodType.day,
                  date: day,
                  tasks: tasks,
                  goalId: goalId,
                  skipCrossTimePeriodSubtasks: false,
                )
              else
                for (var i = 0; i < tasks.length; i++)
                  TaskTree(
                    timePeriodType: tasks[i].timePeriod.timePeriodType,
                    task: tasks[i],
                    date: tasks[i].timePeriod.timeValue,
                    skipCrossTimePeriodSubtasks: false,
                    isLastInList: i == tasks.length - 1,
                  ),
            ],
          ),
        ),
      ],
    );
  }
}
