import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_period_divider.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_period_slot.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/utils/time_span_generator.dart';

// year goals render 12 months, month goals render Monday weeks
class GoalChildPeriodsSection extends StatelessWidget {
  const GoalChildPeriodsSection({
    required this.parentGoal,
    super.key,
  });

  final Goal parentGoal;

  @override
  Widget build(BuildContext context) {
    final childPeriodType = _getChildPeriodType();
    if (childPeriodType == null) {
      return const SizedBox.shrink();
    }

    final periods = _generateChildPeriods(childPeriodType);
    final periodSubGoals = parentGoal.subGoals
        .where((g) => g.timePeriod.timePeriodType == childPeriodType)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final period in periods) ...[
          GoalPeriodDivider(periodType: childPeriodType),
          GoalPeriodSlot(
            key: ValueKey('period-${period.toIso8601String()}'),
            periodStart: period,
            periodType: childPeriodType,
            parentGoal: parentGoal,
            existingSubGoal: _findMatchingSubGoal(periodSubGoals, period),
            siblingSubGoals: periodSubGoals,
          ),
        ],
      ],
    );
  }

  TimePeriodType? _getChildPeriodType() => childPeriodTypeFor(parentGoal);

  List<DateTime> _generateChildPeriods(TimePeriodType childType) =>
      generatePeriodsFor(parentGoal);

  Goal? _findMatchingSubGoal(List<Goal> subGoals, DateTime periodStart) =>
      matchSubGoalForPeriod(subGoals, periodStart);

  static TimePeriodType? childPeriodTypeFor(Goal parentGoal) {
    if (parentGoal.isRootParent) {
      // multi-period roots use their own type for child slots
      return parentGoal.timePeriod.timePeriodType;
    }
    return parentGoal.timePeriod.timePeriodType.childPeriodType;
  }

  static List<DateTime> generatePeriodsFor(Goal parentGoal) {
    final childType = childPeriodTypeFor(parentGoal);
    if (childType == null) return const [];

    if (parentGoal.isRootParent) {
      final start = parentGoal.started;
      final end = parentGoal.deadline ?? parentGoal.started;
      return switch (childType) {
        TimePeriodType.year => TimeSpanGenerator.generateYearsInRange(
          start,
          end,
        ),
        TimePeriodType.month => TimeSpanGenerator.generateMonthsInRange(
          start,
          end,
        ),
        TimePeriodType.week => TimeSpanGenerator.generateWeeksInRange(
          start,
          end,
        ),
        TimePeriodType.day => TimeSpanGenerator.generateDaysInRange(
          start,
          end,
        ),
      };
    }

    final parentStart = parentGoal.timePeriod.timeValue;
    return switch (childType) {
      TimePeriodType.month => TimeSpanGenerator.generateMonthsInYear(
        parentStart,
      ),
      TimePeriodType.week => TimeSpanGenerator.generateMondaysInMonth(
        parentStart,
      ),
      _ => const [],
    };
  }

  static Goal? matchSubGoalForPeriod(
    List<Goal> subGoals,
    DateTime periodStart,
  ) {
    return subGoals.firstWhereOrNull(
      (g) =>
          g.timePeriod.timeValue.year == periodStart.year &&
          g.timePeriod.timeValue.month == periodStart.month &&
          g.timePeriod.timeValue.day == periodStart.day,
    );
  }
}
