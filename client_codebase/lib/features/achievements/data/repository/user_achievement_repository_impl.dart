import 'package:injectable/injectable.dart';
import 'package:scope/features/achievements/data/data_source_factories/user_achievement_source_factory.dart';
import 'package:scope/features/achievements/domain/models/user_achievement.dart';
import 'package:scope/features/achievements/domain/repository/user_achievement_repository.dart';
import 'package:scope_core/layers/data/local/daos/achievements/user_achievement_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@LazySingleton(as: UserAchievementRepository)
class UserAchievementRepositoryImpl
    extends MultiSourceRepository<UserAchievement, UserAchievementsTableData>
    implements UserAchievementRepository {
  UserAchievementRepositoryImpl(UserAchievementDao userAchievementDao)
    : _userAchievementDao = userAchievementDao,
      super(
        localDbDataSource: UserAchievementSourceFactory.createSource(
          userAchievementDao,
        ),
      );

  final UserAchievementDao _userAchievementDao;

  @override
  Future<Result<bool>> hasBeenUnlocked(String definitionId) async {
    try {
      final result = await _userAchievementDao.hasBeenUnlocked(definitionId);
      return Success(result);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to check if achievement $definitionId has been unlocked',
        e,
        stackTrace,
      );
      return const Failure('Failed to check achievement unlock status');
    }
  }
}
