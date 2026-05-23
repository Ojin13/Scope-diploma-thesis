import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope_core/scope_core.dart';

abstract class PremadeHabitRepository extends BaseRepository<PremadeHabit> {
  Result<Stream<List<PremadeHabit>>> getHydratedStream();

  Future<Result<PremadeHabit>> changeUsageCount(String habitId, int increment);
}
