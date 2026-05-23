import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/utils/mockable_date.dart';

// T = Table type extending BaseTable
// E = Entity type corresponding to the table
abstract class BaseDao<T extends BaseTable, E>
    extends DatabaseAccessor<AppDatabase> {
  BaseDao(super.db, this.table);
  final TableInfo<T, E> table;

  Stream<List<E>> getAll() =>
      (select(table)..where((tbl) => tbl.isDeleted.equals(false))).watch();

  Future<List<E>> getAllSync() =>
      (select(table)..where((tbl) => tbl.isDeleted.equals(false))).get();

  Stream<E?> getById(String id) =>
      (select(table)
            ..where((tbl) => tbl.id.equals(id))
            ..where((tbl) => tbl.isDeleted.equals(false)))
          .watchSingleOrNull();

  Future<E?> getByIdSync(String id) =>
      (select(table)
            ..where((tbl) => tbl.id.equals(id))
            ..where((tbl) => tbl.isDeleted.equals(false)))
          .getSingleOrNull();

  /// Get entity by ID including deleted ones (for undo operations)
  Future<E?> getByIdIncludingDeletedSync(String id) =>
      (select(table)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();

  /// Get operationId for an entity by ID (including deleted ones)
  Future<String?> getOperationIdById(String id) async {
    final entity = await getByIdIncludingDeletedSync(id);
    if (entity == null) {
      return null;
    }
    return getEntityOperationId(entity);
  }

  Future<List<E>> getPendingSync() =>
      (select(table)..where((tbl) => tbl.needsSync.equals(true))).get();

  /// Counts rows currently flagged as needing sync. Used by sync
  /// diagnostics to detect items the upload path failed to clear (would
  /// otherwise be re-sent forever). Rows are hydrated but not decrypted -
  /// the cost is similar to [getPendingSync] without the domain mapping.
  Future<int> countPendingSync() async {
    final rows = await (select(
      table,
    )..where((tbl) => tbl.needsSync.equals(true))).get();
    return rows.length;
  }

  Future<int> insertEntity(
    E entity, {
    required bool isDeleted,
    required bool needsSync,
  }) async {
    return into(table).insert(
      (entity as Insertable<E>).withSyncFlags(
        needsSync: needsSync,
        isDeleted: isDeleted,
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  Future<int> softDeleteById(String id, {String? operationId}) async {
    return (update(table)..where((tbl) => tbl.id.equals(id))).write(
      RawValuesInsertable<E>({
        BaseTable.isDeletedColumnKey: const Variable(true),
        BaseTable.needsSyncColumnKey: const Variable(true),
        BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
        BaseTable.operationIdColumnKey: Variable(operationId),
      }),
    );
  }

  Future<int> deletePermanently(String id) async {
    return (delete(table)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<int> deletePermanentlyByIds(List<String> ids) async {
    if (ids.isEmpty) return 0;
    return (delete(table)..where((tbl) => tbl.id.isIn(ids))).go();
  }

  /// Hard-deletes rows with `createdAt` strictly before [cutoff].
  ///
  /// Used for ephemeral regenerating entities (DailyShopItem, AdventureQuest,
  /// ArenaFight) where soft-delete tombstones would bloat the DB. Cutoff
  /// semantics must match the backend's `HardDeleteOlderThanAsync`.
  /// See `ephemeralEntityRetention` constant.
  Future<int> hardDeleteOlderThan(DateTime cutoff) {
    return (delete(
      table,
    )..where((tbl) => tbl.createdAt.isSmallerThanValue(cutoff))).go();
  }

  Future<bool> updateEntity(E entity) async {
    return update(
      table,
    ).replace((entity as Insertable<E>).withUpdatedAtAndSync());
  }

  /// Updates an entity including null values.
  /// This method explicitly sets all fields including nulls, which is
  /// necessary when you need to set a field to null in the database.
  /// Use this method instead of [updateEntity] when you need to persist
  /// null values.
  Future<bool> updateEntityWithNulls(E entity) async {
    final entityId = getEntityId(entity);
    final updatedRows =
        await (update(table)..where((tbl) => tbl.id.equals(entityId))).write(
          (entity as Insertable<E>).withUpdatedAtAndSyncIncludeNulls(),
        );
    return updatedRows > 0;
  }

  Future<bool> markAsSynced(String id) async {
    final updatedRows = await (update(table)..where((tbl) => tbl.id.equals(id)))
        .write(
          RawValuesInsertable<E>({
            BaseTable.needsSyncColumnKey: const Variable(false),
          }),
        );
    return updatedRows > 0;
  }

  Future<bool> markAsNeedsSync(String id) async {
    final updatedRows = await (update(table)..where((tbl) => tbl.id.equals(id)))
        .write(
          RawValuesInsertable<E>({
            BaseTable.needsSyncColumnKey: const Variable(true),
            BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
          }),
        );
    return updatedRows > 0;
  }

  Future<int> upsertEntity({required E entity, required bool needSync}) async {
    return into(table).insertOnConflictUpdate(
      (entity as Insertable<E>).withUpdatedAtAndSync(needsSync: needSync),
    );
  }

  /// Upserts an entity including null values.
  /// This method explicitly sets all fields including nulls, which is
  /// necessary when you need to set a field to null in the database.
  /// Use this method instead of [upsertEntity] when you need to persist
  /// null values.
  Future<int> upsertEntityWithNulls({
    required E entity,
    required bool needSync,
  }) async {
    return into(table).insertOnConflictUpdate(
      (entity as Insertable<E>).withUpdatedAtAndSyncIncludeNulls(
        needsSync: needSync,
      ),
    );
  }

  /// Restores all soft-deleted entities with the given [operationId].
  /// Sets isDeleted=false, needsSync=true, clears operationId.
  Future<int> restoreByOperationId(String operationId) async {
    return (update(table)
          ..where((tbl) => tbl.operationId!.equals(operationId))
          ..where((tbl) => tbl.isDeleted.equals(true)))
        .write(
          RawValuesInsertable<E>({
            BaseTable.isDeletedColumnKey: const Variable(false),
            BaseTable.needsSyncColumnKey: const Variable(true),
            BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
            BaseTable.operationIdColumnKey: const Variable(null),
          }),
        );
  }

  Future<bool> restoreById(String id) async {
    final restoredNumber =
        await (update(table)..where((tbl) => tbl.id.equals(id))).write(
          RawValuesInsertable<E>({
            BaseTable.isDeletedColumnKey: const Variable(false),
            BaseTable.needsSyncColumnKey: const Variable(true),
            BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
            BaseTable.operationIdColumnKey: const Variable(null),
          }),
        );

    return restoredNumber > 0;
  }

  // Helper methods for sync queue service
  String getEntityId(E entity) {
    return (entity as dynamic).id as String;
  }

  DateTime getEntityCreatedAt(E entity) {
    return (entity as dynamic).createdAt as DateTime;
  }

  DateTime getEntityUpdatedAt(E entity) {
    return (entity as dynamic).updatedAtUtc as DateTime;
  }

  bool isEntityDeleted(E entity) {
    return (entity as dynamic).isDeleted as bool;
  }

  bool isEntityNeedsSync(E entity) {
    return (entity as dynamic).needsSync as bool;
  }

  String? getEntityOperationId(E entity) {
    return (entity as dynamic).operationId as String?;
  }
}

extension UpdatedAtExtension on Insertable {
  Insertable<E> withUpdatedAtAndSync<E extends BaseTable>({
    bool needsSync = true,
  }) {
    final columns = toColumns(true);
    // Local mutations (needsSync=true) bump updatedAtUtc so the change wins
    // last-write-wins on the next sync. Remote upserts (needsSync=false)
    // must preserve the server's updatedAtUtc carried on the entity -
    // overwriting it with now() makes every remote row look client-newer
    // and corrupts conflict resolution on subsequent syncs.
    if (needsSync) {
      columns[BaseTable.updatedAtColumnKey] = Variable(MockableDate.utcNow());
    }
    columns[BaseTable.needsSyncColumnKey] = Variable(needsSync);
    return RawValuesInsertable<E>(columns);
  }

  /// Similar to [withUpdatedAtAndSync] but includes null values in the update.
  /// This is necessary when you need to explicitly set a field to null.
  Insertable<E> withUpdatedAtAndSyncIncludeNulls<E extends BaseTable>({
    bool needsSync = true,
  }) {
    final columns = toColumns(false); // false = include null values
    if (needsSync) {
      columns[BaseTable.updatedAtColumnKey] = Variable(MockableDate.utcNow());
    }
    columns[BaseTable.needsSyncColumnKey] = Variable(needsSync);
    return RawValuesInsertable<E>(columns);
  }

  Insertable<E> withSyncFlags<E extends BaseTable>({
    required bool needsSync,
    required bool isDeleted,
  }) {
    final columns = toColumns(true);
    columns[BaseTable.needsSyncColumnKey] = Variable(needsSync);
    columns[BaseTable.isDeletedColumnKey] = Variable(isDeleted);
    return RawValuesInsertable<E>(columns);
  }
}
