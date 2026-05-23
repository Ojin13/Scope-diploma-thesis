import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope_core/scope_core.dart';

abstract class GoalRepository extends BaseRepository<Goal> {
  Result<Stream<List<Goal>>> getHydratedStream();
  Future<Result<Goal?>> getHydratedById(String goalId);
  Future<Result<void>> deleteWithSubGoals(Goal goal);

  // includes the parent itself plus every live descendant
  Future<List<String>> getAllDescendantIds(String parentGoalId);

  // returns the id itself if root, null if not found
  Future<String?> getRootGoalId(String goalId);
}
