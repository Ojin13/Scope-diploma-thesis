import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/habits/premade_habits_table.dart';

part 'premade_habits_dao.g.dart';

@DriftAccessor(tables: [PremadeHabitsTable])
@lazySingleton
class PremadeHabitsDao
    extends BaseDao<PremadeHabitsTable, PremadeHabitsTableData>
    with _$PremadeHabitsDaoMixin {
  PremadeHabitsDao(AppDatabase db) : super(db, db.premadeHabitsTable);
}
