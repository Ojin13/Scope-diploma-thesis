import 'package:scope/features/goals/domain/models/goal.dart';

class DeleteGoalDto {
  DeleteGoalDto({required this.goal, this.deleteConnectedTasks = false});
  final Goal goal;
  final bool deleteConnectedTasks;
}
