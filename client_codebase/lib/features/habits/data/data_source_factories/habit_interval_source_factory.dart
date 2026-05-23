import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/habits/data/mappers/habit_interval_mapper.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_intervals_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class HabitIntervalSourceFactory {
  static String dataSourceKey = 'habit_interval';
  static LocalDbDataSource<HabitInterval, HabitIntervalsTableData> createSource(
    HabitIntervalsDao habitIntervalsDao,
  ) {
    return LocalDbDataSource<HabitInterval, HabitIntervalsTableData>(
      localSourceDao:
          habitIntervalsDao
              as BaseDao<HabitIntervalsTable, HabitIntervalsTableData>,
      toEntity: HabitIntervalMapper.toEntity,
      toDomain: HabitIntervalMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'habit_interval',
    );
  }
}
