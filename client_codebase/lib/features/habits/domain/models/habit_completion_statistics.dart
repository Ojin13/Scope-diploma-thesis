import 'package:scope/features/habits/domain/models/habit_unit.dart';

class HabitCompletionStatistics {
  HabitCompletionStatistics({
    required this.habitId,
    required this.habitName,
    required this.totalValue,
    required this.unit,
    required this.completionCount,
  });
  final String habitId;
  final String habitName;
  final double totalValue;
  final HabitUnit unit;
  final int completionCount;
}
