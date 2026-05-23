import 'package:scope/features/tasks/domain/models/task.dart';

class ChangeTaskDeadlineDto {
  const ChangeTaskDeadlineDto({
    required this.task,
    required this.newTimePeriodValue,
  });
  final Task task;
  final DateTime newTimePeriodValue;
}
