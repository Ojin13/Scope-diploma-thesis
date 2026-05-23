import 'package:scope/features/goals/domain/models/premade_goal_guided_journal.dart';
import 'package:scope_core/scope_core.dart';

abstract class PremadeGoalGuidedJournalRepository
    extends BaseRepository<PremadeGoalGuidedJournal> {
  Result<Stream<Map<String, List<PremadeGoalGuidedJournal>>>>
  getHydratedStreamByGoalId();
}
