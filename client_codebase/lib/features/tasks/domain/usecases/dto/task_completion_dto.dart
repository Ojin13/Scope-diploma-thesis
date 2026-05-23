import 'package:scope/features/tasks/domain/models/task.dart';

class TaskCompletionDto {
  TaskCompletionDto({
    required this.originalTask,
    required this.isCompleted,
    required this.completeSubtasks,
  });
  final Task originalTask;
  final bool isCompleted;
  final bool completeSubtasks;
}
