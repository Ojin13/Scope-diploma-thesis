import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';

// anchor is optional. when null, the use case resolves it from the parent
// start plus the template offset (auto-unlock path).
class CreateNextSubGoalDto {
  const CreateNextSubGoalDto({
    required this.parentGoal,
    required this.premadeSubGoal,
    this.anchor,
  });

  final Goal parentGoal;
  final PremadeGoal premadeSubGoal;
  final DateTime? anchor;
}
