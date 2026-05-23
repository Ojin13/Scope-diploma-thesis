import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/uuid_util.dart';

// Cascading delete and restore for tables with a parent-child link.
// T is the table, E is the entity type.
mixin HierarchicalEntityOperationsMixin<T extends BaseTable, E>
    on BaseDao<T, E> {
  // Returns the filter for a given parent column, e.g. parentTaskId.equals.
  Expression<bool> getParentColumnFilter(T table, String parentId);

  // Short entity name used in log lines, like task or goal.
  String get entityName;

  // Soft deletes the entity and every descendant. The whole cascade shares
  // one operationId and one timestamp, generated at the top-level call
  // and passed down through recursion.
  Future<void> deleteWithChildren(
    String parentId, {
    String? operationId,
    DateTime? deletionTimestamp,
  }) async {
    // Only the top-level call generates the id and timestamp.
    operationId ??= createUuid();
    deletionTimestamp ??= MockableDate.utcNow();

    final directChildren = await (select(
      table,
    )..where((tbl) => getParentColumnFilter(tbl, parentId))).get();

    // Split into already-deleted and still-live before recursing, so we
    // keep the original operationIds on rows that were deleted earlier.
    final childrenAlreadyDeleted = directChildren
        .where(isEntityDeleted)
        .toList();
    final childrenToDelete = directChildren
        .where((child) => !isEntityDeleted(child))
        .toList();

    for (final child in childrenToDelete) {
      await deleteWithChildren(
        getEntityId(child),
        operationId: operationId,
        deletionTimestamp: deletionTimestamp,
      );
    }

    if (childrenToDelete.isNotEmpty) {
      final childrenIds = childrenToDelete.map(getEntityId).toList();
      await (update(table)
            ..where((tbl) => getParentColumnFilter(tbl, parentId))
            ..where((tbl) => tbl.id.isIn(childrenIds)))
          .write(
            RawValuesInsertable<E>({
              BaseTable.isDeletedColumnKey: const Variable(true),
              BaseTable.needsSyncColumnKey: const Variable(true),
              BaseTable.updatedAtColumnKey: Variable(deletionTimestamp),
              BaseTable.operationIdColumnKey: Variable(operationId),
            }),
          );
    }

    // Flag already-deleted children for sync but keep their original
    // timestamp and operationId.
    if (childrenAlreadyDeleted.isNotEmpty) {
      final alreadyDeletedIds = childrenAlreadyDeleted
          .map(getEntityId)
          .toList();
      await (update(table)
            ..where((tbl) => getParentColumnFilter(tbl, parentId))
            ..where((tbl) => tbl.id.isIn(alreadyDeletedIds)))
          .write(
            RawValuesInsertable<E>({
              BaseTable.needsSyncColumnKey: const Variable(true),
              // No updatedAtUtc or operationId bump, they stay as-is.
            }),
          );
    }

    // Soft delete the parent row itself.
    await (update(table)..where((tbl) => tbl.id.equals(parentId))).write(
      RawValuesInsertable<E>({
        BaseTable.isDeletedColumnKey: const Variable(true),
        BaseTable.needsSyncColumnKey: const Variable(true),
        BaseTable.updatedAtColumnKey: Variable(deletionTimestamp),
        BaseTable.operationIdColumnKey: Variable(operationId),
      }),
    );
  }

  // Restores the entity and descendants that were deleted in the same
  // cascade. If the parent has no operationId, only the parent comes back.
  Future<void> restoreWithChildren(
    String parentId, {
    String? parentOperationId,
  }) async {
    final parentEntity = await (select(
      table,
    )..where((tbl) => tbl.id.equals(parentId))).getSingleOrNull();
    if (parentEntity == null) {
      LoggerService.logWarning(
        'restoreWithChildren: Parent $entityName not found: $parentId',
      );
      return;
    }

    // Fall back to the parent's own operationId if the caller did not
    // pass one down.
    parentOperationId ??= getEntityOperationId(parentEntity);

    final directChildren = await (select(
      table,
    )..where((tbl) => getParentColumnFilter(tbl, parentId))).get();

    // Only restore children that are deleted and share the parent's
    // operationId. Without an operationId, skip all children.
    final childrenToRestore = parentOperationId == null
        ? <E>[]
        : directChildren.where((child) {
            if (!isEntityDeleted(child)) {
              return false;
            }

            final childOperationId = getEntityOperationId(child);
            return childOperationId == parentOperationId;
          }).toList();

    for (final child in childrenToRestore) {
      await restoreWithChildren(
        getEntityId(child),
        parentOperationId: parentOperationId,
      );
    }

    if (childrenToRestore.isNotEmpty) {
      final childrenIds = childrenToRestore.map(getEntityId).toList();
      await (update(table)
            ..where((tbl) => getParentColumnFilter(tbl, parentId))
            ..where((tbl) => tbl.id.isIn(childrenIds)))
          .write(
            RawValuesInsertable<E>({
              BaseTable.isDeletedColumnKey: const Variable(false),
              BaseTable.needsSyncColumnKey: const Variable(true),
              BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
              BaseTable.operationIdColumnKey: const Variable(null),
            }),
          );
    }

    // Restore the parent row itself.
    await (update(table)..where((tbl) => tbl.id.equals(parentId))).write(
      RawValuesInsertable<E>({
        BaseTable.isDeletedColumnKey: const Variable(false),
        BaseTable.needsSyncColumnKey: const Variable(true),
        BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
        BaseTable.operationIdColumnKey: const Variable(null),
      }),
    );
  }
}
