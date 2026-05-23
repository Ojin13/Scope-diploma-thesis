import 'package:flutter/material.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';

// top padding scales with period type so coarser periods get more space
class GoalPeriodDivider extends StatelessWidget {
  const GoalPeriodDivider({required this.periodType, super.key});

  final TimePeriodType periodType;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: _topPadding(periodType)),
      child: const Divider(),
    );
  }

  static double _topPadding(TimePeriodType type) {
    return switch (type) {
      TimePeriodType.year => AppSpacing.md,
      TimePeriodType.month => AppSpacing.sm,
      TimePeriodType.week => AppSpacing.xs,
      TimePeriodType.day => 0,
    };
  }
}
