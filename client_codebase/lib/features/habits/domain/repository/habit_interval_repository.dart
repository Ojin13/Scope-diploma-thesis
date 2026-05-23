import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope_core/scope_core.dart';

abstract class HabitIntervalRepository extends BaseRepository<HabitInterval> {
  Future<Result<void>> deleteHabitIntervals(String habitId);
}
