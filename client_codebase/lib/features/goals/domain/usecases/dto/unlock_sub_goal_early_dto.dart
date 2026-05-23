import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';

class UnlockSubGoalEarlyDto {
  UnlockSubGoalEarlyDto({
    required this.parentGoal,
    required this.premadeSubGoal,
    required this.goldCost,
    required this.plannedStart,
  });

  final Goal parentGoal;
  final PremadeGoal premadeSubGoal;
  final int goldCost;
  // anchor that keeps the original time period
  final DateTime plannedStart;
}
