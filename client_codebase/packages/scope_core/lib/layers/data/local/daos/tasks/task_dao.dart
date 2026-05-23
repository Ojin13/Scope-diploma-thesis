import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/hierarchical_entity_operations_mixin.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'task_dao.g.dart';

@DriftAccessor(tables: [TasksTable])
@lazySingleton
class TaskDao extends BaseDao<TasksTable, TasksTableData>
    with
        _$TaskDaoMixin,
        HierarchicalEntityOperationsMixin<TasksTable, TasksTableData> {
  TaskDao(AppDatabase db) : super(db, db.tasksTable);

  @override
  Expression<bool> getParentColumnFilter(TasksTable table, String parentId) {
    return table.parentTaskId.equals(parentId);
  }

  @override
  String get entityName => 'task';

  // Marks the parent and all descendants as completed. Returns how many
  // tasks flipped from false to true, so callers can grant rewards.
  Future<int> completeAllSubTasks(String parentTaskId) async {
    final directChildren = await (select(
      table,
    )..where((tbl) => tbl.parentTaskId.equals(parentTaskId))).get();

    var newlyCompleted = 0;

    for (final child in directChildren) {
      newlyCompleted += await completeAllSubTasks(child.id);
    }

    await (update(
      table,
    )..where((tbl) => tbl.parentTaskId.equals(parentTaskId))).write(
      RawValuesInsertable<TasksTableData>({
        TasksTable.isCompletedColumnKey: const Variable(true),
        BaseTable.needsSyncColumnKey: const Variable(true),
        BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
      }),
    );

    // Count the parent only if it was not already completed.
    final parent = await (select(
      table,
    )..where((tbl) => tbl.id.equals(parentTaskId))).getSingleOrNull();
    if (parent != null && !parent.isCompleted) {
      newlyCompleted += 1;
    }

    await (update(table)..where((tbl) => tbl.id.equals(parentTaskId))).write(
      RawValuesInsertable<TasksTableData>({
        TasksTable.isCompletedColumnKey: const Variable(true),
        BaseTable.needsSyncColumnKey: const Variable(true),
        BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
      }),
    );

    return newlyCompleted;
  }

  Future<void> updateTimePeriodIdWithSubtasks(
    String parentTaskId,
    String newTimePeriodId,
  ) async {
    final directChildren = await (select(
      table,
    )..where((tbl) => tbl.parentTaskId.equals(parentTaskId))).get();

    for (final child in directChildren) {
      await updateTimePeriodIdWithSubtasks(child.id, newTimePeriodId);
    }

    await (update(table)..where((tbl) => tbl.id.equals(parentTaskId))).write(
      RawValuesInsertable<TasksTableData>({
        TasksTable.timePeriodIdColumnKey: Variable(newTimePeriodId),
        BaseTable.needsSyncColumnKey: const Variable(true),
        BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
      }),
    );
  }

  Future<void> unlinkSubtasks(String parentTaskId) async {
    // Nulls the parentTaskId on every direct child.
    await (update(
      table,
    )..where((tbl) => tbl.parentTaskId.equals(parentTaskId))).write(
      RawValuesInsertable<TasksTableData>({
        TasksTable.parentTaskIdColumnKey: const Variable(null),
        BaseTable.needsSyncColumnKey: const Variable(true),
        BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
      }),
    );
  }

  Future<void> restoreWithSubtasks(
    String parentTaskId, {
    String? parentOperationId,
  }) async {
    await restoreWithChildren(
      parentTaskId,
      parentOperationId: parentOperationId,
    );
  }

  // Nulls projectId on every non-deleted task in the project so they
  // land back in Personal.
  Future<int> clearProjectIdForProject(String projectId) async {
    return (update(table)
          ..where((tbl) => tbl.projectId.equals(projectId))
          ..where((tbl) => tbl.isDeleted.equals(false)))
        .write(
          RawValuesInsertable<TasksTableData>({
            TasksTable.projectIdColumnKey: const Variable(null),
            BaseTable.needsSyncColumnKey: const Variable(true),
            BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
          }),
        );
  }

  // Drops the premadeTaskId link so the tasks become plain custom tasks.
  // Used by the goal-delete keep-tasks path once the template is gone.
  Future<int> clearPremadeTaskIdForTasks(List<String> taskIds) async {
    if (taskIds.isEmpty) return 0;
    return (update(table)
          ..where((tbl) => tbl.id.isIn(taskIds))
          ..where((tbl) => tbl.premadeTaskId.isNotNull()))
        .write(
          RawValuesInsertable<TasksTableData>({
            TasksTable.premadeTaskIdColumnKey: const Variable(null),
            BaseTable.needsSyncColumnKey: const Variable(true),
            BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
          }),
        );
  }

  Future<List<String>> getTaskIdsByProjectId(String projectId) async {
    final rows =
        await (select(table)
              ..where((tbl) => tbl.projectId.equals(projectId))
              ..where((tbl) => tbl.isDeleted.equals(false)))
            .get();
    return rows.map((r) => r.id).toList();
  }

  Future<List<String>> getAllDescendantIds(List<String> parentIds) async {
    final allIds = <String>[];
    for (final parentId in parentIds) {
      final children =
          await (select(table)
                ..where((tbl) => tbl.parentTaskId.equals(parentId))
                ..where((tbl) => tbl.isDeleted.equals(false)))
              .get();
      final childIds = children.map((c) => c.id).toList();
      allIds.addAll(childIds);
      if (childIds.isNotEmpty) {
        allIds.addAll(await getAllDescendantIds(childIds));
      }
    }
    return allIds;
  }

  Future<int> deleteAllInProject(String projectId) async {
    return (update(table)
          ..where((tbl) => tbl.projectId.equals(projectId))
          ..where((tbl) => tbl.isDeleted.equals(false)))
        .write(
          RawValuesInsertable<TasksTableData>({
            BaseTable.isDeletedColumnKey: const Variable(true),
            BaseTable.needsSyncColumnKey: const Variable(true),
            BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
          }),
        );
  }
}
