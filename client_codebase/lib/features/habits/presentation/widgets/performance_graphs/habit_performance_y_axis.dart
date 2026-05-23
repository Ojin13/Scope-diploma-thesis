import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:scope/features/habits/presentation/widgets/performance_graphs/habit_performance_chart_base.dart';
import 'package:scope_design/scope_design.dart';

// Renders a fixed Y-axis alongside the scrollable chart pages. Uses a mirror
// LineChart so its plot area vertical layout exactly matches the page charts
// (same bottom-title reservedSize, same min/max). Tick label positions
// therefore align with the data line at all pages of the PageView.
class HabitPerformanceYAxis extends StatelessWidget
    with HabitPerformanceChartMixin {
  const HabitPerformanceYAxis({required this.maxY, super.key});

  final double maxY;
  static const double width = AppSpacing.xl;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: LineChart(
        LineChartData(
          maxX: 1,
          maxY: maxY,
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
          lineTouchData: const LineTouchData(enabled: false),
          titlesData: FlTitlesData(
            rightTitles: const AxisTitles(),
            topTitles: const AxisTitles(),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: calculateHorizontalInterval(maxY),
                reservedSize: width,
                getTitlesWidget: (value, meta) =>
                    buildLeftTitle(value, meta, maxY),
              ),
            ),
            bottomTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: true),
            ),
          ),
        ),
      ),
    );
  }
}
