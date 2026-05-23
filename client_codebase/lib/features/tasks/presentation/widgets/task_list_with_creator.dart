import 'package:flutter/material.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/presentation/widgets/new_task_creator/new_task_creator.dart';
import 'package:scope/features/tasks/presentation/widgets/task_tree.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';

class TaskListWithCreator extends StatefulWidget {
  const TaskListWithCreator({
    required this.timePeriodType,
    required this.date,
    super.key,
    this.tasks,
    this.parentTask,
    this.indentLevel = 0,
    this.skipCrossTimePeriodSubtasks = true,
    this.goalId,
  });

  final TimePeriodType timePeriodType;
  final DateTime date;
  final List<Task>? tasks;
  final Task? parentTask;
  final int indentLevel;
  // hide subtasks whose period differs from this list, they show in their own
  final bool skipCrossTimePeriodSubtasks;
  final String? goalId;

  @override
  State<TaskListWithCreator> createState() => _TaskListWithCreatorState();
}

class _TaskListWithCreatorState extends State<TaskListWithCreator> {
  bool _isAddingTask = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTaskList(),

          if (widget.tasks != null && widget.tasks!.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
          ],

          if (_isAddingTask) ...[
            NewTaskCreator(
              timePeriodType: widget.timePeriodType,
              date: widget.date,
              parentTask: widget.parentTask,
              goalId: widget.goalId,
              onCancel: () => setState(() => _isAddingTask = false),
              onSubmit: () => setState(() => _isAddingTask = false),
            ),
          ] else ...[
            AppButton.text(
              text: widget.parentTask != null
                  ? 'Add new sub-task'
                  : 'Add new task',
              icon: Icons.add_rounded,
              textColor: AppColorType.textLight,
              iconColor: AppColorType.textLight,
              boldText: true,
              smallText: true,
              onPressed: () => setState(() => _isAddingTask = true),
              overlayColor: AppColorType.containerDecoration,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTaskList() {
    if (widget.parentTask != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
        child: TaskTree(
          skipFirstLevel: widget.parentTask != null,
          timePeriodType: widget.timePeriodType,
          task: widget.parentTask!,
          date: widget.date,
          indentLevel: widget.indentLevel,
          skipCrossTimePeriodSubtasks: widget.skipCrossTimePeriodSubtasks,
          isLastInList: true,
        ),
      );
    }

    if (widget.tasks != null && widget.tasks!.isNotEmpty) {
      final rootTasks = widget.tasks!.where(_shouldShowAsRootLevel).toList();
      return Column(
        children: [
          for (var i = 0; i < rootTasks.length; i++)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
              child: TaskTree(
                timePeriodType: widget.timePeriodType,
                task: rootTasks[i],
                date: widget.date,
                indentLevel: widget.indentLevel,
                skipCrossTimePeriodSubtasks: widget.skipCrossTimePeriodSubtasks,
                isLastInList: i == rootTasks.length - 1,
              ),
            ),
        ],
      );
    }

    return const SizedBox.shrink();
  }

  // root-level means no parent, or parent in a different period when
  // cross-period filtering hides it from this list
  bool _shouldShowAsRootLevel(Task task) {
    if (task.parentTask == null) {
      return true;
    }

    if (widget.skipCrossTimePeriodSubtasks) {
      final parentTimePeriodType = task.parentTask!.timePeriod.timePeriodType;
      final taskTimePeriodType = task.timePeriod.timePeriodType;
      final shouldShow = parentTimePeriodType != taskTimePeriodType;

      return shouldShow;
    }

    return false;
  }
}
