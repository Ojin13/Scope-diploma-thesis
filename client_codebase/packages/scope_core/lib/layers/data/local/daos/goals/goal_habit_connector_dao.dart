import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_habit_connectors_table.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'goal_habit_connector_dao.g.dart';

@DriftAccessor(tables: [GoalHabitConnectorsTable])
@lazySingleton
class GoalHabitConnectorDao
    extends BaseDao<GoalHabitConnectorsTable, GoalHabitConnectorsTableData>
    with _$GoalHabitConnectorDaoMixin {
  GoalHabitConnectorDao(AppDatabase db)
    : super(db, db.goalHabitConnectorsTable);

  Stream<List<GoalHabitConnectorsTableData>> getByGoalId(String goalId) {
    return (select(goalHabitConnectorsTable)
          ..where((t) => t.goalId.equals(goalId))
          ..where((t) => t.isDeleted.equals(false)))
        .watch();
  }

  Future<List<GoalHabitConnectorsTableData>> getByGoalIdSync(String goalId) {
    return (select(goalHabitConnectorsTable)
          ..where((t) => t.goalId.equals(goalId))
          ..where((t) => t.isDeleted.equals(false)))
        .get();
  }

  Future<void> deleteByGoalAndHabit(String goalId, String habitId) async {
    await (update(goalHabitConnectorsTable)
          ..where((t) => t.goalId.equals(goalId))
          ..where((t) => t.habitId.equals(habitId)))
        .write(
          RawValuesInsertable<GoalHabitConnectorsTableData>({
            BaseTable.isDeletedColumnKey: const Variable(true),
            BaseTable.needsSyncColumnKey: const Variable(true),
            BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
          }),
        );
  }

  Future<void> deleteByGoalId(String goalId) async {
    await (update(
      goalHabitConnectorsTable,
    )..where((t) => t.goalId.equals(goalId))).write(
      RawValuesInsertable<GoalHabitConnectorsTableData>({
        BaseTable.isDeletedColumnKey: const Variable(true),
        BaseTable.needsSyncColumnKey: const Variable(true),
        BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
      }),
    );
  }

  Future<void> softDeleteByHabitId(String habitId) async {
    await (update(goalHabitConnectorsTable)
          ..where((t) => t.habitId.equals(habitId))
          ..where((t) => t.isDeleted.equals(false)))
        .write(
          RawValuesInsertable<GoalHabitConnectorsTableData>({
            BaseTable.isDeletedColumnKey: const Variable(true),
            BaseTable.needsSyncColumnKey: const Variable(true),
            BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
          }),
        );
  }

  Future<void> softDeleteByGoalIds(List<String> goalIds) async {
    if (goalIds.isEmpty) return;
    await (update(goalHabitConnectorsTable)
          ..where((t) => t.goalId.isIn(goalIds))
          ..where((t) => t.isDeleted.equals(false)))
        .write(
          RawValuesInsertable<GoalHabitConnectorsTableData>({
            BaseTable.isDeletedColumnKey: const Variable(true),
            BaseTable.needsSyncColumnKey: const Variable(true),
            BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
          }),
        );
  }
}
