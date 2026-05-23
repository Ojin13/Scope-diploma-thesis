import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/habits/data/mappers/habit_mapper.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/habits/habits_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class HabitSourceFactory {
  static String dataSourceKey = 'habits';
  static LocalDbDataSource<Habit, HabitsTableData> createSource(
    HabitDao habitDao,
  ) {
    return LocalDbDataSource<Habit, HabitsTableData>(
      localSourceDao: habitDao as BaseDao<HabitsTable, HabitsTableData>,
      toEntity: HabitMapper.toEntity,
      toDomain: HabitMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'habit',
    );
  }
}
