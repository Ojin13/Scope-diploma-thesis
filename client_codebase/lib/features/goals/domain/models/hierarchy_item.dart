import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal_search.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

// either a created Goal or a locked placeholder from a premade template
sealed class HierarchyItem {
  const HierarchyItem();

  String get name;
  int get sortOrder;
  TimePeriodType get timePeriodType;
}

class ActiveGoal extends HierarchyItem {
  const ActiveGoal(this.goal);

  final Goal goal;

  @override
  String get name => goal.name;

  @override
  int get sortOrder => goal.sortOrder;

  @override
  TimePeriodType get timePeriodType => goal.timePeriod.timePeriodType;
}

class LockedPlaceholder extends HierarchyItem {
  const LockedPlaceholder(this.premadeGoal);

  final PremadeGoal premadeGoal;

  @override
  String get name => premadeGoal.name;

  @override
  int get sortOrder => premadeGoal.sortOrder;

  @override
  TimePeriodType get timePeriodType => premadeGoal.timePeriodType;

  int get totalTaskCount => premadeGoal.totalTaskCount;

  int get totalInfocardCount => premadeGoal.totalInfocardCount;

  int get totalGuidedJournalCount => premadeGoal.totalGuidedJournalCount;
}

List<HierarchyItem> buildHierarchyItems({
  required Goal parentGoal,
  required List<PremadeGoal> allPremadeGoals,
}) {
  final premadeGoalId = parentGoal.premadeGoalId;
  if (premadeGoalId == null) return [];

  final premadeParent = allPremadeGoals.findById(premadeGoalId);
  if (premadeParent == null) return [];

  final realChildren = parentGoal.subGoals;

  return premadeParent.subGoals.map((premadeChild) {
    final realGoal = realChildren
        .where((g) => g.premadeGoalId == premadeChild.id)
        .firstOrNull;

    if (realGoal != null) {
      return ActiveGoal(realGoal);
    }
    return LockedPlaceholder(premadeChild);
  }).toList()..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
}
