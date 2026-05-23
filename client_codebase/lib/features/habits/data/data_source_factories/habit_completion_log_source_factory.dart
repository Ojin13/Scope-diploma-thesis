import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/habits/data/mappers/habit_completion_log_mapper.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_completion_logs_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_completion_logs_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class HabitCompletionLogSourceFactory {
  static String dataSourceKey = 'habit_completion_log';
  static LocalDbDataSource<HabitCompletionLog, HabitCompletionLogsTableData>
  createSource(HabitCompletionLogsDao habitCompletionLogDao) {
    return LocalDbDataSource<HabitCompletionLog, HabitCompletionLogsTableData>(
      localSourceDao:
          habitCompletionLogDao
              as BaseDao<
                HabitCompletionLogsTable,
                HabitCompletionLogsTableData
              >,
      toEntity: HabitCompletionLogMapper.toEntity,
      toDomain: HabitCompletionLogMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'habit_completion_log',
    );
  }
}
