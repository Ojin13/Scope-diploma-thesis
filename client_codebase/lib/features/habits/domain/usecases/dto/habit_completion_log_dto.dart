import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';

class HabitCompletionLogDto {
  HabitCompletionLogDto({
    required this.habit,
    required this.habitUnit,
    required this.quantity,
    required this.logTime,
    this.note,
  });
  final Habit habit;
  final HabitUnit habitUnit;
  final double quantity;
  final DateTime logTime;
  final String? note;
}
