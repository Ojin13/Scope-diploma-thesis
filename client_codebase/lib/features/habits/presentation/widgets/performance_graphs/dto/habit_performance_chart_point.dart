import 'package:freezed_annotation/freezed_annotation.dart';

part 'habit_performance_chart_point.freezed.dart';

@freezed
abstract class HabitPerformanceChartPoint with _$HabitPerformanceChartPoint {
  const factory HabitPerformanceChartPoint({
    required int index,
    required double value,
    required String label,
    String? tooltipLabel,
  }) = _HabitPerformanceChartPoint;
}
