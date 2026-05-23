import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_id_mixin.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';

part 'habit_intervals_dao.g.dart';

@DriftAccessor(tables: [HabitIntervalsTable])
@lazySingleton
class HabitIntervalsDao
    extends BaseDao<HabitIntervalsTable, HabitIntervalsTableData>
    with _$HabitIntervalsDaoMixin, HabitIdOperationsMixin {
  HabitIntervalsDao(AppDatabase db) : super(db, db.habitIntervalsTable);
}
