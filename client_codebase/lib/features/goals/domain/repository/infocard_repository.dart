import 'package:scope/features/goals/domain/models/infocard.dart';
import 'package:scope_core/scope_core.dart';

abstract class InfocardRepository extends BaseRepository<Infocard> {
  Future<Result<void>> deleteByGoalIds(List<String> goalIds);
}
