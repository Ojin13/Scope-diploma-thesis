import 'package:freezed_annotation/freezed_annotation.dart';

part 'habit_status.freezed.dart';

enum HabitCompletionStatus {
  completed,
  missed,
  inProgress,
  badHabitReset,
  badHabitFree,
}

@freezed
abstract class HabitStatus with _$HabitStatus {
  factory HabitStatus({
    required String habitId,
    required DateTime date,
    required HabitCompletionStatus status,
    required double currentCompletionsInInterval,
    required int currentStreak,
  }) = _HabitStatus;
}
