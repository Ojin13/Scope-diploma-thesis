import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

part 'time_period_dao.g.dart';

@DriftAccessor(tables: [TasksTable])
@lazySingleton
class TimePeriodDao extends BaseDao<TimePeriodsTable, TimePeriodsTableData>
    with _$TimePeriodDaoMixin {
  TimePeriodDao(AppDatabase db) : super(db, db.timePeriodsTable);
}
