import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope_core/scope_core.dart';

abstract class HabitCompletionLogRepository
    extends BaseRepository<HabitCompletionLog> {
  Future<Result<HabitCompletionLog>> logHabitCompletion({
    required Habit habit,
    required double quantity,
    required HabitUnit habitUnit,
    required DateTime timestamp,
    required int gainedExperience,
    int? gainedStrength,
    int? gainedIntelligence,
    int? gainedSocial,
    int? gainedVitality,
    int? gainedClarity,
    int? gainedCharisma,
    int? gainedWillpower,
    String? note,
    int logPrice = 0,
  });

  Future<Result<void>> deleteHabitCompletionLogs(String habitId);

  Future<Result<void>> reassignInterval({
    required String fromIntervalId,
    required String toIntervalId,
  });
}
