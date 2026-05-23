import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

class TaskCreationDto {
  TaskCreationDto({
    required this.name,
    required this.description,
    required this.timePeriodType,
    required this.timePeriodValue,
    this.priority,
    this.difficulty,
    this.parentTask,
    this.subTasks,
    this.goalId,
    this.projectId,
  });
  final String name;
  final String description;
  final TaskPriorityType? priority;
  final int? difficulty;
  final Task? parentTask;
  final List<Task>? subTasks;
  final TimePeriodType timePeriodType;
  final DateTime timePeriodValue;
  final String? goalId;

  // null means Personal
  final String? projectId;
}
