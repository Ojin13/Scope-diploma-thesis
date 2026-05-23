import 'package:flutter/material.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_day_group_node.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/presentation/widgets/task_list_with_creator.dart';
import 'package:scope/features/tasks/presentation/widgets/task_tree.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/utils/time_span_generator.dart';
import 'package:scope_design/scope_design.dart';

class GoalDropdownTasksSection extends StatelessWidget {
  const GoalDropdownTasksSection({required this.goal, super.key});

  final Goal goal;

  bool get _isPremade => goal.premadeGoalId != null;
  bool get _isWeekGoal => goal.timePeriod.timePeriodType == TimePeriodType.week;

  @override
  Widget build(BuildContext context) {
    final activeTasks = goal.connectedTasks.where((t) => !t.isDeleted).toList();

    if (_isWeekGoal) {
      final (:direct, :byDay) = activeTasks.groupByDay();
      return _buildWeekGoal(direct, byDay);
    }

    if (!_isPremade) {
      return _section(
        TaskListWithCreator(
          timePeriodType: goal.timePeriod.timePeriodType,
          date: goal.timePeriod.timeValue,
          tasks: activeTasks,
          goalId: goal.id,
          skipCrossTimePeriodSubtasks: false,
        ),
      );
    }

    if (activeTasks.isEmpty) return const SizedBox.shrink();

    return _section(_FlatTaskList(tasks: activeTasks));
  }

  Widget _buildWeekGoal(
    List<Task> weekLevelTasks,
    Map<DateTime, List<Task>> dayGroupedTasks,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!_isPremade)
          _section(
            TaskListWithCreator(
              timePeriodType: TimePeriodType.week,
              date: goal.timePeriod.timeValue,
              tasks: weekLevelTasks,
              goalId: goal.id,
              skipCrossTimePeriodSubtasks: false,
            ),
          )
        else if (weekLevelTasks.isNotEmpty)
          _section(_FlatTaskList(tasks: weekLevelTasks)),
        if (!goal.isContainer && !_isPremade)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.sm),
            child: _buildAllDaysForCustomGoal(dayGroupedTasks),
          ),
      ],
    );
  }

  // custom goals stay flush so the task creator can use full width
  Widget _section(Widget child) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: AppContainer(
        padding: EdgeInsets.symmetric(
          vertical: AppSpacing.sm,
          horizontal: _isPremade ? AppSpacing.sm : 0,
        ),
        child: child,
      ),
    );
  }

  // renders all 7 days even when empty so each has an inline creator
  Widget _buildAllDaysForCustomGoal(
    Map<DateTime, List<Task>> dayGroupedTasks,
  ) {
    final weekStart = goal.timePeriod.timeValue;
    final weekEnd = weekStart.add(const Duration(days: 6));
    final allDays = TimeSpanGenerator.generateDaysInRange(weekStart, weekEnd);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final day in allDays)
          GoalDayGroupNode(
            day: day,
            tasks: dayGroupedTasks[day] ?? [],
            goalId: goal.id,
          ),
      ],
    );
  }
}

class _FlatTaskList extends StatelessWidget {
  const _FlatTaskList({required this.tasks});

  final List<Task> tasks;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < tasks.length; i++)
          TaskTree(
            timePeriodType: tasks[i].timePeriod.timePeriodType,
            task: tasks[i],
            date: tasks[i].timePeriod.timeValue,
            skipCrossTimePeriodSubtasks: false,
            isLastInList: i == tasks.length - 1,
          ),
      ],
    );
  }
}
