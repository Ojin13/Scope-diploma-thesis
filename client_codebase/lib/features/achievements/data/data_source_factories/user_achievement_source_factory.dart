import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/achievements/data/mappers/user_achievement_mapper.dart';
import 'package:scope/features/achievements/domain/models/user_achievement.dart';
import 'package:scope_core/layers/data/local/daos/achievements/user_achievement_dao.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/achievements/user_achievements_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class UserAchievementSourceFactory {
  static String dataSourceKey = 'userAchievements';

  static LocalDbDataSource<UserAchievement, UserAchievementsTableData>
  createSource(UserAchievementDao dao) {
    return LocalDbDataSource<UserAchievement, UserAchievementsTableData>(
      localSourceDao:
          dao as BaseDao<UserAchievementsTable, UserAchievementsTableData>,
      toEntity: UserAchievementMapper.toEntity,
      toDomain: UserAchievementMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'userAchievement',
    );
  }
}
