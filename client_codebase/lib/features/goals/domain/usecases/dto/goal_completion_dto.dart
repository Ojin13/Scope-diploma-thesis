import 'package:scope/features/goals/domain/models/goal.dart';

class GoalCompletionDto {
  GoalCompletionDto({
    required this.goal,
    required this.isCompleted,
  });
  final Goal goal;
  final bool isCompleted;
}
