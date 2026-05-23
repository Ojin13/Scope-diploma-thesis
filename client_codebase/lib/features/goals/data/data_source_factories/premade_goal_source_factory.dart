import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/goals/data/mappers/premade_goal_mapper.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_goal_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/goals/premade_goals_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class PremadeGoalSourceFactory {
  static String dataSourceKey = 'premade_goal';

  static LocalDbDataSource<PremadeGoal, PremadeGoalsTableData> createSource(
    PremadeGoalDao premadeGoalDao,
  ) {
    return LocalDbDataSource<PremadeGoal, PremadeGoalsTableData>(
      localSourceDao:
          premadeGoalDao as BaseDao<PremadeGoalsTable, PremadeGoalsTableData>,
      toEntity: PremadeGoalMapper.toEntity,
      toDomain: PremadeGoalMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'premade_goal',
    );
  }
}
