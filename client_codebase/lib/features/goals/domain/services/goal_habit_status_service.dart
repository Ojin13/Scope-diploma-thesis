import 'package:collection/collection.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';

enum GoalHabitStatus { activeForGoal, alreadyHaveHabit, notActivated }

class GoalHabitStatusService {
  static GoalHabitStatus determineStatus({
    required PremadeHabit premadeHabit,
    required List<Habit> userHabits,
    required Set<String> connectedHabitIds,
  }) {
    final userHabit = userHabits.firstWhereOrNull(
      (h) => h.premadeHabitId == premadeHabit.id && !h.isDeleted,
    );

    if (userHabit != null && connectedHabitIds.contains(userHabit.id)) {
      return GoalHabitStatus.activeForGoal;
    }
    if (userHabit != null) {
      return GoalHabitStatus.alreadyHaveHabit;
    }
    return GoalHabitStatus.notActivated;
  }
}
