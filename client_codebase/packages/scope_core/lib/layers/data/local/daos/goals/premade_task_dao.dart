import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/goals/premade_tasks_table.dart';

part 'premade_task_dao.g.dart';

@DriftAccessor(tables: [PremadeTasksTable])
@lazySingleton
class PremadeTaskDao extends BaseDao<PremadeTasksTable, PremadeTasksTableData>
    with _$PremadeTaskDaoMixin {
  PremadeTaskDao(AppDatabase db) : super(db, db.premadeTasksTable);

  Stream<List<PremadeTasksTableData>> getByPremadeGoalId(
    String premadeGoalId,
  ) {
    return (select(table)
          ..where((tbl) => tbl.premadeGoalId.equals(premadeGoalId))
          ..where((tbl) => tbl.isDeleted.equals(false)))
        .watch();
  }
}
