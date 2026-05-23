import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/tasks/data/mappers/task_mapper.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/tasks/task_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class TaskSourceFactory {
  static String dataSourceKey = 'tasks';
  static LocalDbDataSource<Task, TasksTableData> createSource(TaskDao taskDao) {
    return LocalDbDataSource<Task, TasksTableData>(
      localSourceDao: taskDao as BaseDao<TasksTable, TasksTableData>,
      toEntity: TaskMapper.toEntity,
      toDomain: TaskMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'task',
    );
  }
}
