import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/task_goal_connectors_table.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'task_goal_connector_dao.g.dart';

@DriftAccessor(tables: [TaskGoalConnectorsTable])
@lazySingleton
class TaskGoalConnectorDao
    extends BaseDao<TaskGoalConnectorsTable, TaskGoalConnectorsTableData>
    with _$TaskGoalConnectorDaoMixin {
  TaskGoalConnectorDao(AppDatabase db) : super(db, db.taskGoalConnectorsTable);

  Stream<List<TaskGoalConnectorsTableData>> getByGoalId(String goalId) {
    return (select(taskGoalConnectorsTable)
          ..where((t) => t.goalId.equals(goalId))
          ..where((t) => t.isDeleted.equals(false)))
        .watch();
  }

  Future<List<TaskGoalConnectorsTableData>> getByGoalIdSync(String goalId) {
    return (select(taskGoalConnectorsTable)
          ..where((t) => t.goalId.equals(goalId))
          ..where((t) => t.isDeleted.equals(false)))
        .get();
  }

  Stream<TaskGoalConnectorsTableData?> getByTaskId(String taskId) {
    return (select(taskGoalConnectorsTable)
          ..where((t) => t.taskId.equals(taskId))
          ..where((t) => t.isDeleted.equals(false)))
        .watchSingleOrNull();
  }

  Future<void> deleteByGoalAndTask(String goalId, String taskId) async {
    await (update(taskGoalConnectorsTable)
          ..where((t) => t.goalId.equals(goalId))
          ..where((t) => t.taskId.equals(taskId)))
        .write(
          RawValuesInsertable<TaskGoalConnectorsTableData>({
            BaseTable.isDeletedColumnKey: const Variable(true),
            BaseTable.needsSyncColumnKey: const Variable(true),
            BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
          }),
        );
  }

  Future<void> deleteByTaskId(String taskId, {String? operationId}) async {
    await (update(
      taskGoalConnectorsTable,
    )..where((t) => t.taskId.equals(taskId))).write(
      RawValuesInsertable<TaskGoalConnectorsTableData>({
        BaseTable.isDeletedColumnKey: const Variable(true),
        BaseTable.needsSyncColumnKey: const Variable(true),
        BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
        BaseTable.operationIdColumnKey: Variable(operationId),
      }),
    );
  }

  Future<void> deleteByGoalId(String goalId) async {
    await (update(
      taskGoalConnectorsTable,
    )..where((t) => t.goalId.equals(goalId))).write(
      RawValuesInsertable<TaskGoalConnectorsTableData>({
        BaseTable.isDeletedColumnKey: const Variable(true),
        BaseTable.needsSyncColumnKey: const Variable(true),
        BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
      }),
    );
  }

  Future<void> softDeleteByGoalIds(List<String> goalIds) async {
    if (goalIds.isEmpty) return;
    await (update(taskGoalConnectorsTable)
          ..where((t) => t.goalId.isIn(goalIds))
          ..where((t) => t.isDeleted.equals(false)))
        .write(
          RawValuesInsertable<TaskGoalConnectorsTableData>({
            BaseTable.isDeletedColumnKey: const Variable(true),
            BaseTable.needsSyncColumnKey: const Variable(true),
            BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
          }),
        );
  }

  Future<void> softDeleteByTaskIds(
    List<String> taskIds, {
    String? operationId,
  }) async {
    if (taskIds.isEmpty) return;
    await (update(taskGoalConnectorsTable)
          ..where((t) => t.taskId.isIn(taskIds))
          ..where((t) => t.isDeleted.equals(false)))
        .write(
          RawValuesInsertable<TaskGoalConnectorsTableData>({
            BaseTable.isDeletedColumnKey: const Variable(true),
            BaseTable.needsSyncColumnKey: const Variable(true),
            BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
            BaseTable.operationIdColumnKey: Variable(operationId),
          }),
        );
  }
}
