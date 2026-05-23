import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/tasks/time_period_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/data/mappers/time_period_mapper.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';

class TimePeriodSourceFactory {
  static String dataSourceKey = 'time_periods';
  static LocalDbDataSource<TimePeriod, TimePeriodsTableData> createSource(
    TimePeriodDao timePeriodDao,
  ) {
    return LocalDbDataSource<TimePeriod, TimePeriodsTableData>(
      localSourceDao:
          timePeriodDao as BaseDao<TimePeriodsTable, TimePeriodsTableData>,
      toEntity: TimePeriodMapper.toEntity,
      toDomain: TimePeriodMapper.toDomain,
      decryptFunction: (String s) async => s,
      encryptFunction: (String s) async => s,
      entityName: 'time_period',
    );
  }
}
