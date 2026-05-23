import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

// tasks must match their goal's period. daily tasks in weekly goals is
// the one exception since daily goals don't exist.
@injectable
class GoalPeriodValidationService {
  bool canLinkTaskToGoal(
    TimePeriodType taskPeriodType,
    TimePeriodType goalPeriodType,
  ) {
    if (taskPeriodType == goalPeriodType) {
      return true;
    }

    // daily tasks can sit directly in weekly goals
    if (taskPeriodType == TimePeriodType.day &&
        goalPeriodType == TimePeriodType.week) {
      return true;
    }

    return false;
  }

  // child must be equal or finer. day=0, week=1, month=2, year=3.
  bool canNestSubGoal(
    TimePeriodType childPeriodType,
    TimePeriodType parentPeriodType,
  ) {
    final childIndex = TimePeriodType.values.indexOf(childPeriodType);
    final parentIndex = TimePeriodType.values.indexOf(parentPeriodType);

    return childIndex <= parentIndex;
  }

  // empty list when direct linking works, null when impossible
  List<TimePeriodType>? requiredIntermediateSubGoals(
    TimePeriodType taskPeriodType,
    TimePeriodType goalPeriodType,
  ) {
    if (canLinkTaskToGoal(taskPeriodType, goalPeriodType)) {
      return [];
    }

    final taskIndex = TimePeriodType.values.indexOf(taskPeriodType);
    final goalIndex = TimePeriodType.values.indexOf(goalPeriodType);

    if (taskIndex > goalIndex) {
      return null;
    }

    // daily tasks sit in weekly containers, everything else sits at its own level
    final directHoldIndex = taskPeriodType == TimePeriodType.day
        ? TimePeriodType.values.indexOf(TimePeriodType.week)
        : taskIndex;

    final intermediates = <TimePeriodType>[];

    for (var i = goalIndex - 1; i >= directHoldIndex; i--) {
      intermediates.add(TimePeriodType.values[i]);
    }

    return intermediates;
  }
}
