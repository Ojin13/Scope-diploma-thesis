import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/goals/data/mappers/premade_goal_habit_connection_mapper.dart';
import 'package:scope/features/goals/domain/models/premade_goal_habit_connection.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_goal_habit_connector_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/goals/premade_goal_habit_connectors_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class PremadeGoalHabitConnectorSourceFactory {
  static String dataSourceKey = 'premade_goal_habit_connector';

  static LocalDbDataSource<
    PremadeGoalHabitConnection,
    PremadeGoalHabitConnectorsTableData
  >
  createSource(PremadeGoalHabitConnectorDao dao) {
    return LocalDbDataSource<
      PremadeGoalHabitConnection,
      PremadeGoalHabitConnectorsTableData
    >(
      localSourceDao:
          dao
              as BaseDao<
                PremadeGoalHabitConnectorsTable,
                PremadeGoalHabitConnectorsTableData
              >,
      toEntity: PremadeGoalHabitConnectionMapper.toEntity,
      toDomain: PremadeGoalHabitConnectionMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'premade_goal_habit_connector',
    );
  }
}
