import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope_core/scope_core.dart';

abstract class HabitRepository extends BaseRepository<Habit> {
  Result<Stream<List<Habit>>> getHydratedStream();

  Future<Result<Habit?>> getPublishedByPremadeHabitId(String premadeHabitId);

  Future<Result<Habit?>> getByPremadeHabitId(String premadeHabitId);
}
