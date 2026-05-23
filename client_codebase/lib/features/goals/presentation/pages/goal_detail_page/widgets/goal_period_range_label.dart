import 'package:flutter/material.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';

class GoalPeriodRangeLabel extends StatelessWidget {
  const GoalPeriodRangeLabel({required this.goal, super.key});

  final Goal goal;

  @override
  Widget build(BuildContext context) {
    return AppText.small(
      _buildLabel(),
      colorType: AppColorType.textLight,
      boldText: true,
    );
  }

  String _buildLabel() {
    final periodType = goal.timePeriod.timePeriodType;
    final start = goal.started;
    final end = goal.effectiveDeadline;

    final startLabel = _format(start, periodType);
    final startStartOfPeriod = start.getStartOfTimePeriod(periodType);
    final endStartOfPeriod = end.getStartOfTimePeriod(periodType);

    if (endStartOfPeriod.isAtSameMomentAs(startStartOfPeriod)) {
      return startLabel;
    }
    return '$startLabel - ${_format(end, periodType)}';
  }

  // month case always includes the year so cross-year ranges stay unambiguous
  String _format(DateTime date, TimePeriodType periodType) {
    return switch (periodType) {
      TimePeriodType.month => '${date.getMonthName()} ${date.year}',
      TimePeriodType.day ||
      TimePeriodType.week ||
      TimePeriodType.year => date.timePeriodTitle(periodType),
    };
  }
}
