import 'package:scope/features/habits/domain/models/habit_completion_projection.dart';
import 'package:scope_core/scope_core.dart';

abstract class HabitCompletionProjectionRepository
    extends BaseRepository<HabitCompletionProjection> {
  Result<Stream<List<HabitCompletionProjection>>> getHydratedStream();
  Result<Stream<List<HabitCompletionProjection>>>
  getProjectionsByPremadeHabitId(String premadeHabitId);
}
