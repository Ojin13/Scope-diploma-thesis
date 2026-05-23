import 'package:scope/features/goals/domain/models/premade_goal.dart';

extension PremadeGoalSearchX on List<PremadeGoal> {
  PremadeGoal? findById(String id) {
    for (final pg in this) {
      final found = pg._findById(id);
      if (found != null) return found;
    }
    return null;
  }
}

extension _PremadeGoalTreeSearch on PremadeGoal {
  PremadeGoal? _findById(String targetId) {
    if (id == targetId) return this;
    for (final sub in subGoals) {
      final found = sub._findById(targetId);
      if (found != null) return found;
    }
    return null;
  }
}
