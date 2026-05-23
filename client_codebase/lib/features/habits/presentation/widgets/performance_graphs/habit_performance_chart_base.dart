import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:scope/features/habits/presentation/widgets/performance_graphs/dto/habit_performance_chart_point.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';

mixin HabitPerformanceChartMixin {
  ({
    Color primaryColor,
    Color primaryDeepColor,
    Color gridLineColor,
    Color borderColor,
    Color textColor,
  })
  extractColors(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    return (
      primaryColor: colors.primary,
      primaryDeepColor: colors.primaryDeep,
      gridLineColor: colors.containerDark,
      borderColor: colors.containerDecoration,
      textColor: colors.textPrimary,
    );
  }

  double calculateMaxY(List<HabitPerformanceChartPoint> dataPoints) {
    if (dataPoints.isEmpty) {
      return 1;
    }
    final maxValue = dataPoints
        .map((p) => p.value)
        .reduce((a, b) => a > b ? a : b);

    return maxValue > 0 ? maxValue : 1.0;
  }

  Widget buildBottomTitle(
    double value,
    TitleMeta meta,
    List<HabitPerformanceChartPoint> dataPoints,
  ) {
    final index = value.toInt();
    if (index < 0 || index >= dataPoints.length) {
      return const SizedBox.shrink();
    }
    final point = dataPoints[index];
    return SideTitleWidget(
      meta: meta,
      fitInside: SideTitleFitInsideData.fromTitleMeta(meta),
      child: AppText.small(point.label, colorType: AppColorType.textPrimary),
    );
  }

  Widget buildLeftTitle(double value, TitleMeta meta, double maxY) {
    String text;
    if (value == 0) {
      text = '0';
    } else if (value >= 1000) {
      text = '${(value / 1000).toStringAsFixed(0)}K';
    } else {
      text = value.toStringAsFixed(0);
    }

    final isTopLabel = value == maxY;
    final isBottomLabel = value == 0;

    return Padding(
      padding: isTopLabel
          ? const EdgeInsets.only(top: AppSpacing.md)
          : isBottomLabel
          ? const EdgeInsets.only(bottom: AppSpacing.sm)
          : EdgeInsets.zero,
      child: AppText.small(text),
    );
  }

  // only renders 0 and maxY
  double calculateHorizontalInterval(double maxY) => maxY <= 0 ? 1 : maxY;

  double getBottomTitleInterval(
    TimePeriodType periodType,
    List<HabitPerformanceChartPoint> dataPoints,
  ) {
    switch (periodType) {
      case TimePeriodType.week:
      case TimePeriodType.month:
      case TimePeriodType.year:
      case TimePeriodType.day:
        return 1;
    }
  }
}
