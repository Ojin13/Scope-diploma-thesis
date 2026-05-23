import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

class TaskModificationDto {
  TaskModificationDto({
    required this.originalTask,
    this.name,
    this.description,
    this.priority,
    this.difficulty,
    this.timePeriodType,
    this.timePeriodValue,
    this.parentTask,
    this.subTasks,
  });
  final Task originalTask;
  final String? name;
  final String? description;
  final TaskPriorityType? priority;
  final int? difficulty;
  final Task? parentTask;
  final List<Task>? subTasks;
  final TimePeriodType? timePeriodType;
  final DateTime? timePeriodValue;
}
