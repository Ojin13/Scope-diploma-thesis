import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/habits/data/mappers/habit_unit_mapper.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_units_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class HabitUnitSourceFactory {
  static String dataSourceKey = 'habit_unit';
  static LocalDbDataSource<HabitUnit, HabitUnitsTableData> createSource(
    HabitUnitsDao habitUnitDao,
  ) {
    return LocalDbDataSource<HabitUnit, HabitUnitsTableData>(
      localSourceDao:
          habitUnitDao as BaseDao<HabitUnitsTable, HabitUnitsTableData>,
      toEntity: HabitUnitMapper.toEntity,
      toDomain: HabitUnitMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'habit_unit',
    );
  }
}
