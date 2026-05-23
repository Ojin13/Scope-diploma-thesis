import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_id_mixin.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldiers_table.dart';

part 'soldier_dao.g.dart';

@DriftAccessor(tables: [SoldiersTable])
@lazySingleton
class SoldierDao extends BaseDao<SoldiersTable, SoldiersTableData>
    with
        _$SoldierDaoMixin,
        HabitIdOperationsMixin<SoldiersTable, SoldiersTableData> {
  SoldierDao(AppDatabase db) : super(db, db.soldiersTable);
}
