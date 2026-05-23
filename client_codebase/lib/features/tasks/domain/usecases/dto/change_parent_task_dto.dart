import 'package:scope/features/tasks/domain/models/task.dart';

class ChangeParentTaskDto {
  ChangeParentTaskDto({required this.task, required this.newParentTask});
  final Task task;
  final Task? newParentTask;
}
