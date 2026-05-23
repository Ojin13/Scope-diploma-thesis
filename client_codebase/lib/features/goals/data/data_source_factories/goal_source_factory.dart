import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/goals/data/mappers/goal_mapper.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/goal_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/goals/goals_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class GoalSourceFactory {
  static String dataSourceKey = 'goal';

  static LocalDbDataSource<Goal, GoalsTableData> createSource(GoalDao goalDao) {
    return LocalDbDataSource<Goal, GoalsTableData>(
      localSourceDao: goalDao as BaseDao<GoalsTable, GoalsTableData>,
      toEntity: GoalMapper.toEntity,
      toDomain: GoalMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'goal',
    );
  }
}
