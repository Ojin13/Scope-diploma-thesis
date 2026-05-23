import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/hierarchical_entity_operations_mixin.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/goals/goals_table.dart';

part 'goal_dao.g.dart';

@DriftAccessor(tables: [GoalsTable])
@lazySingleton
class GoalDao extends BaseDao<GoalsTable, GoalsTableData>
    with
        _$GoalDaoMixin,
        HierarchicalEntityOperationsMixin<GoalsTable, GoalsTableData> {
  GoalDao(AppDatabase db) : super(db, db.goalsTable);

  @override
  Expression<bool> getParentColumnFilter(GoalsTable table, String parentId) {
    return table.parentGoalId.equals(parentId);
  }

  @override
  String get entityName => 'goal';

  Future<List<String>> getChildGoalIdsSync(String parentGoalId) async {
    final children =
        await (select(table)
              ..where((tbl) => tbl.parentGoalId.equals(parentGoalId))
              ..where((tbl) => tbl.isDeleted.equals(false)))
            .get();
    return children.map((c) => c.id).toList();
  }

  // Returns the parent id plus every non-deleted descendant id, flat.
  Future<List<String>> getAllDescendantIdsSync(String parentGoalId) async {
    final result = <String>[parentGoalId];
    final directChildren =
        await (select(table)
              ..where((tbl) => tbl.parentGoalId.equals(parentGoalId))
              ..where((tbl) => tbl.isDeleted.equals(false)))
            .get();

    for (final child in directChildren) {
      final descendantIds = await getAllDescendantIdsSync(child.id);
      result.addAll(descendantIds);
    }
    return result;
  }

  // Walks up the parent chain and returns the root goal id. Returns the
  // given id if it has no parent, or null if the goal does not exist.
  Future<String?> getRootGoalIdSync(String goalId) async {
    var currentId = goalId;
    while (true) {
      final row = await (select(
        table,
      )..where((tbl) => tbl.id.equals(currentId))).getSingleOrNull();
      if (row == null) return null;
      if (row.parentGoalId == null) return row.id;
      currentId = row.parentGoalId!;
    }
  }
}
