import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/goals/data/mappers/goal_habit_connection_mapper.dart';
import 'package:scope/features/goals/domain/models/goal_habit_connection.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/goal_habit_connector_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_habit_connectors_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class GoalHabitConnectorSourceFactory {
  static String dataSourceKey = 'goal_habit_connector';

  static LocalDbDataSource<GoalHabitConnection, GoalHabitConnectorsTableData>
  createSource(GoalHabitConnectorDao dao) {
    return LocalDbDataSource<GoalHabitConnection, GoalHabitConnectorsTableData>(
      localSourceDao:
          dao
              as BaseDao<
                GoalHabitConnectorsTable,
                GoalHabitConnectorsTableData
              >,
      toEntity: GoalHabitConnectionMapper.toEntity,
      toDomain: GoalHabitConnectionMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'goal_habit_connector',
    );
  }
}
