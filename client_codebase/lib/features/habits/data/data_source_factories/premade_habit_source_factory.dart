import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/habits/data/mappers/premade_habit_mapper.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/premade_habits_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/habits/premade_habits_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class PremadeHabitSourceFactory {
  static String dataSourceKey = 'premade_habits';
  static LocalDbDataSource<PremadeHabit, PremadeHabitsTableData> createSource(
    PremadeHabitsDao premadeHabitDao,
  ) {
    return LocalDbDataSource<PremadeHabit, PremadeHabitsTableData>(
      localSourceDao:
          premadeHabitDao
              as BaseDao<PremadeHabitsTable, PremadeHabitsTableData>,
      toEntity: PremadeHabitMapper.toEntity,
      toDomain: PremadeHabitMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'premade_habit',
    );
  }
}
