import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/goals/data/mappers/premade_task_mapper.dart';
import 'package:scope/features/goals/domain/models/premade_task.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_task_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/goals/premade_tasks_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class PremadeTaskSourceFactory {
  static String dataSourceKey = 'premade_task';

  static LocalDbDataSource<PremadeTask, PremadeTasksTableData> createSource(
    PremadeTaskDao premadeTaskDao,
  ) {
    return LocalDbDataSource<PremadeTask, PremadeTasksTableData>(
      localSourceDao:
          premadeTaskDao as BaseDao<PremadeTasksTable, PremadeTasksTableData>,
      toEntity: PremadeTaskMapper.toEntity,
      toDomain: PremadeTaskMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'premade_task',
    );
  }
}
