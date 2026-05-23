import 'package:scope/features/goals/domain/models/premade_infocard.dart';
import 'package:scope_core/scope_core.dart';

abstract class PremadeInfocardRepository
    extends BaseRepository<PremadeInfocard> {
  Result<Stream<Map<String, List<PremadeInfocard>>>>
  getHydratedStreamByGoalId();
}
