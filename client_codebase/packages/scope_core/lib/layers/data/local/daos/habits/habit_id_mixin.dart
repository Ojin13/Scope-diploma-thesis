import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/uuid_util.dart';

// Shared habitId operations for tables that have a habitId column.
mixin HabitIdOperationsMixin<T extends BaseTable, E> on BaseDao<T, E> {
  Expression<bool> _habitIdEquals(T tbl, String habitId) {
    return ((tbl as dynamic).habitId as GeneratedColumn<String>).equals(
      habitId,
    );
  }

  Future<int> softDeleteByHabitId(String habitId) async {
    final deletionTimestamp = MockableDate.utcNow();
    final operationId = createUuid();

    // Grab everything with this habitId, deleted rows included.
    final allEntities = await (select(
      table,
    )..where((tbl) => _habitIdEquals(tbl, habitId))).get();

    final entitiesToDelete = allEntities
        .where((e) => !isEntityDeleted(e))
        .toList();
    final entitiesAlreadyDeleted = allEntities.where(isEntityDeleted).toList();

    var deletedCount = 0;

    if (entitiesToDelete.isNotEmpty) {
      final entityIds = entitiesToDelete.map(getEntityId).toList();
      deletedCount =
          await (update(table)
                ..where((tbl) => _habitIdEquals(tbl, habitId))
                ..where((tbl) => tbl.id.isIn(entityIds)))
              .write(
                RawValuesInsertable<E>({
                  BaseTable.isDeletedColumnKey: const Variable(true),
                  BaseTable.needsSyncColumnKey: const Variable(true),
                  BaseTable.updatedAtColumnKey: Variable(deletionTimestamp),
                  BaseTable.operationIdColumnKey: Variable(operationId),
                }),
              );
    }

    // Rows already soft-deleted just need a sync flag flip.
    if (entitiesAlreadyDeleted.isNotEmpty) {
      final alreadyDeletedIds = entitiesAlreadyDeleted
          .map(getEntityId)
          .toList();
      await (update(table)
            ..where((tbl) => _habitIdEquals(tbl, habitId))
            ..where((tbl) => tbl.id.isIn(alreadyDeletedIds)))
          .write(
            RawValuesInsertable<E>({
              BaseTable.needsSyncColumnKey: const Variable(true),
              // Keep the original updatedAtUtc and operationId so the
              // deletion stays tied to when it first happened.
            }),
          );
    }

    return deletedCount;
  }

  Future<int> restoreByHabitId(
    String habitId, {
    String? parentOperationId,
  }) async {
    // Without an operationId we cannot match the right cascade.
    if (parentOperationId == null) {
      return 0;
    }

    final allEntities = await (select(
      table,
    )..where((tbl) => _habitIdEquals(tbl, habitId))).get();

    // Only rows that are both deleted and share the parent operationId.
    final entitiesToRestore = allEntities.where((entity) {
      if (!isEntityDeleted(entity)) {
        return false;
      }

      final entityOperationId = getEntityOperationId(entity);
      return entityOperationId == parentOperationId;
    }).toList();

    if (entitiesToRestore.isEmpty) {
      return 0;
    }

    final entityIds = entitiesToRestore.map(getEntityId).toList();
    return (update(table)
          ..where((tbl) => _habitIdEquals(tbl, habitId))
          ..where((tbl) => tbl.id.isIn(entityIds)))
        .write(
          RawValuesInsertable<E>({
            BaseTable.isDeletedColumnKey: const Variable(false),
            BaseTable.needsSyncColumnKey: const Variable(true),
            BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
            BaseTable.operationIdColumnKey: const Variable(null),
          }),
        );
  }
}
