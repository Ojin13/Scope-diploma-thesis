import 'package:scope/features/achievements/domain/models/user_achievement.dart';
import 'package:scope_core/scope_core.dart';

abstract class UserAchievementRepository
    extends BaseRepository<UserAchievement> {
  Future<Result<bool>> hasBeenUnlocked(String definitionId);
}
