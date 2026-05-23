import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:scope/features/habits/presentation/widgets/performance_graphs/dto/habit_performance_chart_point.dart';
import 'package:scope/features/habits/presentation/widgets/performance_graphs/habit_performance_chart_base.dart';
import 'package:scope_core/extensions/double_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/text/app_text_styles.dart';

class HabitPerformanceBarChart extends StatelessWidget
    with HabitPerformanceChartMixin {
  const HabitPerformanceBarChart({
    required this.dataPoints,
    required this.periodType,
    required this.habitUnitName,
    required this.maxY,
    super.key,
  });
  final List<HabitPerformanceChartPoint> dataPoints;
  final TimePeriodType periodType;
  final String habitUnitName;
  final double maxY;

  @override
  Widget build(BuildContext context) {
    final colors = extractColors(context);
    final gradientColors = [colors.primaryColor, colors.primaryDeepColor];

    return BarChart(
      _buildChartData(
        dataPoints: dataPoints,
        maxY: maxY,
        context: context,
        gradientColors: gradientColors,
        colors: colors,
      ),
    );
  }

  BarChartData _buildChartData({
    required List<HabitPerformanceChartPoint> dataPoints,
    required double maxY,
    required List<Color> gradientColors,
    required BuildContext context,
    required ({
      Color primaryColor,
      Color primaryDeepColor,
      Color gridLineColor,
      Color borderColor,
      Color textColor,
    })
    colors,
  }) {
    final barWidth = _barWidthFor(periodType);

    return BarChartData(
      alignment: BarChartAlignment.spaceAround,
      minY: 0,
      maxY: maxY,
      backgroundColor: Theme.of(
        context,
      ).extension<AppColors>()?.getColor(AppColorType.backgroundColor),
      gridData: FlGridData(
        drawVerticalLine: false,
        horizontalInterval: calculateHorizontalInterval(maxY),
        getDrawingHorizontalLine: (value) =>
            FlLine(color: colors.gridLineColor, strokeWidth: 1),
      ),
      borderData: FlBorderData(
        show: true,
        border: Border(
          top: BorderSide(color: colors.gridLineColor),
          bottom: BorderSide(color: colors.gridLineColor),
        ),
      ),
      titlesData: FlTitlesData(
        rightTitles: const AxisTitles(),
        topTitles: const AxisTitles(),
        leftTitles: const AxisTitles(),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: getBottomTitleInterval(periodType, dataPoints),
            getTitlesWidget: (value, meta) =>
                buildBottomTitle(value, meta, dataPoints),
          ),
        ),
      ),
      barTouchData: BarTouchData(
        touchTooltipData: BarTouchTooltipData(
          fitInsideHorizontally: true,
          fitInsideVertically: true,
          maxContentWidth: 500,
          tooltipPadding: const EdgeInsets.all(AppSpacing.sm),
          tooltipBorder: const BorderSide(color: Colors.transparent),
          tooltipBorderRadius: BorderRadius.circular(AppRadius.smallRadius),
          getTooltipColor: (_) => Theme.of(
            context,
          ).extension<AppColors>()!.getColor(AppColorType.textPrimary),
          getTooltipItem: (group, groupIndex, rod, rodIndex) {
            final dataPoint = dataPoints[group.x];
            final bgColor = Theme.of(
              context,
            ).extension<AppColors>()?.getColor(AppColorType.backgroundColor);
            return BarTooltipItem(
              '',
              AppTextStyles.body,
              children: [
                TextSpan(
                  text: '${dataPoint.tooltipLabel ?? dataPoint.label}\n',
                  style: AppTextStyles.body.copyWith(
                    color: bgColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  text:
                      'Value: ${dataPoint.value.toDisplayString()} $habitUnitName',
                  style: AppTextStyles.body.copyWith(color: bgColor),
                ),
              ],
            );
          },
        ),
      ),
      barGroups: [
        for (final point in dataPoints)
          BarChartGroupData(
            x: point.index,
            barRods: [
              BarChartRodData(
                toY: point.value,
                width: barWidth,
                borderRadius: BorderRadius.circular(AppRadius.smallRadius / 2),
                gradient: LinearGradient(
                  colors: gradientColors,
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ],
          ),
      ],
    );
  }

  double _barWidthFor(TimePeriodType periodType) => switch (periodType) {
    TimePeriodType.week => 18,
    TimePeriodType.month => 6,
    TimePeriodType.year => 14,
    TimePeriodType.day => 12,
  };
}
