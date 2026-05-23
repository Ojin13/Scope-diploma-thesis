import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/habits/data/mappers/habit_completion_projection_mapper.dart';
import 'package:scope/features/habits/domain/models/habit_completion_projection.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_completion_projection_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_completion_projections_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class HabitCompletionProjectionSourceFactory {
  static String dataSourceKey = 'habit_completion_projections';
  static LocalDbDataSource<
    HabitCompletionProjection,
    HabitCompletionProjectionsTableData
  >
  createSource(HabitCompletionProjectionDao habitCompletionProjectionDao) {
    return LocalDbDataSource<
      HabitCompletionProjection,
      HabitCompletionProjectionsTableData
    >(
      localSourceDao:
          habitCompletionProjectionDao
              as BaseDao<
                HabitCompletionProjectionsTable,
                HabitCompletionProjectionsTableData
              >,
      toEntity: HabitCompletionProjectionMapper.toEntity,
      toDomain: HabitCompletionProjectionMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'habit_completion_projection',
    );
  }
}
