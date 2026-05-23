import 'package:scope/features/achievements/domain/models/achievement_definition.dart';
import 'package:scope_core/layers/domain/repository/base_repository.dart';
import 'package:scope_core/utils/result.dart';

abstract class AchievementDefinitionRepository
    extends BaseRepository<AchievementDefinition> {
  // each definition is enriched with unlock status and unlock date
  Result<Stream<List<AchievementDefinition>>> getHydratedStream();

  // cached for 15 minutes, stale cache returned on failure
  Future<Result<Map<String, double>>> getUnlockPercentages();
}
