import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';

part 'habit_units_dao.g.dart';

@DriftAccessor(tables: [HabitUnitsTable])
@lazySingleton
class HabitUnitsDao extends BaseDao<HabitUnitsTable, HabitUnitsTableData>
    with _$HabitUnitsDaoMixin {
  HabitUnitsDao(AppDatabase db) : super(db, db.habitUnitsTable);
}
