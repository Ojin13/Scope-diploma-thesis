import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope_core/scope_core.dart';

abstract class PremadeGoalRepository extends BaseRepository<PremadeGoal> {
  Result<Stream<List<PremadeGoal>>> getHydratedStream();

  Future<Result<PremadeGoal?>> getHydratedById(String premadeGoalId);

  Future<Result<PremadeGoal>> changeUsageCount(
    String premadeGoalId,
    int increment,
  );
}
