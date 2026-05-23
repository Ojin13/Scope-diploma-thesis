import 'package:scope/features/goals/domain/models/premade_task.dart';
import 'package:scope_core/scope_core.dart';

abstract class PremadeTaskRepository extends BaseRepository<PremadeTask> {
  Result<Stream<Map<String, List<PremadeTask>>>> getHydratedStreamByGoalId();
}
