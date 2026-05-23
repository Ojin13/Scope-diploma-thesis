import 'package:scope/features/tasks/domain/models/task.dart';

class DeleteTaskDto {
  DeleteTaskDto({required this.task, required this.deleteSubtasks});
  final Task task;
  final bool deleteSubtasks;
}
