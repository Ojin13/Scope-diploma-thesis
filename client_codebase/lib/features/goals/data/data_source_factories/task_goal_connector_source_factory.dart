import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/goals/data/mappers/task_goal_connection_mapper.dart';
import 'package:scope/features/goals/domain/models/task_goal_connection.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/task_goal_connector_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/goals/task_goal_connectors_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class TaskGoalConnectorSourceFactory {
  static String dataSourceKey = 'task_goal_connector';

  static LocalDbDataSource<TaskGoalConnection, TaskGoalConnectorsTableData>
  createSource(TaskGoalConnectorDao dao) {
    return LocalDbDataSource<TaskGoalConnection, TaskGoalConnectorsTableData>(
      localSourceDao:
          dao as BaseDao<TaskGoalConnectorsTable, TaskGoalConnectorsTableData>,
      toEntity: TaskGoalConnectionMapper.toEntity,
      toDomain: TaskGoalConnectionMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'task_goal_connector',
    );
  }
}
