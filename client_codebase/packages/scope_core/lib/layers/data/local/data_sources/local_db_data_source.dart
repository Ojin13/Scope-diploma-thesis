import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// T = Domain Model
// E = Entity Model (internal to data layer)
class LocalDbDataSource<T extends BaseModel, E> implements BaseRepository<T> {
  LocalDbDataSource({
    required this.localSourceDao,
    required this.toEntity,
    required this.toDomain,
    required this.entityName,
    required this.encryptFunction,
    required this.decryptFunction,
  });
  final BaseDao<BaseTable, E> localSourceDao;
  Future<String> Function(String) encryptFunction;
  Future<String> Function(String) decryptFunction;
  final Future<E> Function(
    T, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  })
  toEntity;

  final Future<T> Function(E, Future<String> Function(String)) toDomain;
  final String entityName;

  @override
  Result<Stream<List<T>>> getStream() {
    // TODO(dev): Consider migration to BehaviorSubject in the future due to its
    //  advanced filtering capabilities and better support for sync
    //  with remote data.
    try {
      final stream = localSourceDao.getAll().asyncMap((list) async {
        final futures = list.map((e) => toDomain(e, decryptFunction));
        return Future.wait(futures);
      });

      return Success(stream);
    } on Exception catch (e, stackTrace) {
      final msg = 'Failed to fetch $entityName list';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }

  @override
  Future<Result<List<T>>> getSnapshot() async {
    try {
      final entities = await localSourceDao.getAllSync();
      final futures = entities.map((e) => toDomain(e, decryptFunction));
      final domainItems = await Future.wait(futures);
      return Success(domainItems);
    } on Exception catch (e, stackTrace) {
      final msg = 'Failed to fetch $entityName snapshot';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }

  @override
  Result<Stream<T?>> getStreamById(String id) {
    try {
      final stream = localSourceDao
          .getById(id)
          .asyncMap(
            (entity) async =>
                entity == null ? null : await toDomain(entity, decryptFunction),
          );

      return Success(stream);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch habit by id';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<T>> create(T item, {bool needsSync = true}) async {
    try {
      await localSourceDao.insertEntity(
        await toEntity(
          item,
          isDeleted: item.isDeleted,
          needsSync: needsSync,
          encryptFunction: encryptFunction,
        ),
        isDeleted: item.isDeleted,
        needsSync: needsSync,
      );

      return Success(item);
    } on Exception catch (e, stackTrace) {
      final msg = 'Failed to create $entityName';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }

  @override
  Future<Result<T>> update(T item) async {
    try {
      final wasUpdated = await localSourceDao.updateEntity(
        await toEntity(
          item,
          isDeleted: false,
          needsSync: true,
          encryptFunction: encryptFunction,
        ),
      );

      if (!wasUpdated) {
        final msg = '$entityName to be updated was not found in local database';
        LoggerService.logWarning(msg);
        return Failure(msg);
      }

      return Success(item);
    } on Exception catch (e, stackTrace) {
      final msg = 'Failed to update $entityName';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }

  /// Updates an entity including null values.
  /// This method explicitly sets all fields including nulls, which is necessary
  /// when you need to set a field to null in the database.
  /// Use this method instead of [update] when you need to persist null values.
  @override
  Future<Result<T>> updateWithNulls(T item) async {
    try {
      final wasUpdated = await localSourceDao.updateEntityWithNulls(
        await toEntity(
          item,
          isDeleted: false,
          needsSync: true,
          encryptFunction: encryptFunction,
        ),
      );

      if (!wasUpdated) {
        final msg = '$entityName to be updated was not found in local database';
        LoggerService.logWarning(msg);
        return Failure(msg);
      }

      return Success(item);
    } on Exception catch (e, stackTrace) {
      final msg = 'Failed to update $entityName with nulls';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }

  @override
  Future<Result<int>> delete(String id, {String? operationId}) async {
    try {
      final deletedRows = await localSourceDao.softDeleteById(
        id,
        operationId: operationId,
      );

      if (deletedRows == 0) {
        final msg = '$entityName to be deleted was not found';
        LoggerService.logWarning(msg);
        return Failure(msg);
      }

      return Success(deletedRows);
    } on Exception catch (e, stackTrace) {
      final msg = 'Failed to delete $entityName in local database';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }

  @override
  Future<Result<T>> getById(String id) async {
    try {
      final result = await localSourceDao.getByIdSync(id);

      if (result == null) {
        final msg = '$entityName not found';
        LoggerService.logWarning(msg);
        return Failure(msg);
      }

      return Success(await toDomain(result, decryptFunction));
    } on Exception catch (e, stackTrace) {
      final msg = 'Failed to get $entityName by id in local database';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }

  @override
  Future<Result<T>> getByIdIncludingDeleted(String id) async {
    try {
      final result = await localSourceDao.getByIdIncludingDeletedSync(id);

      if (result == null) {
        final msg = '$entityName not found';
        LoggerService.logWarning(msg);
        return Failure(msg);
      }

      return Success(await toDomain(result, decryptFunction));
    } on Exception catch (e, stackTrace) {
      final msg =
          'Failed to get $entityName by id in local database (including deleted)';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }

  @override
  Future<Result<String?>> getOperationId(String id) async {
    try {
      final operationId = await localSourceDao.getOperationIdById(id);
      return Success(operationId);
    } on Exception catch (e, stackTrace) {
      final msg = 'Failed to get operationId for $entityName';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }

  // ---------------------
  // Sync-specific methods
  // ---------------------

  Future<Result<void>> markAsSynced(String id) async {
    try {
      final success = await localSourceDao.markAsSynced(id);
      if (!success) {
        final msg = 'Failed to mark $entityName as synced';
        LoggerService.logError(msg);
        return Failure(msg);
      }
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to mark items as synced';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  Future<Result<void>> markAsNeedsSync(String id) async {
    try {
      final success = await localSourceDao.markAsNeedsSync(id);
      if (!success) {
        final msg = 'Failed to mark $entityName as needs sync';
        LoggerService.logError(msg);
        return Failure(msg);
      }
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to mark items as needs sync';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  Future<Result<void>> upsertFromRemote(T item) async {
    try {
      // Skip-stale guard: if a local row has pending changes newer than the
      // incoming server row, the server response predates our write. Blindly
      // upserting would clobber unsynced local state (e.g. resurrect a
      // soft-deleted inventory entry after equipping, causing duplication).
      final localEntity = await localSourceDao.getByIdIncludingDeletedSync(
        item.id,
      );
      if (localEntity != null &&
          localSourceDao.isEntityNeedsSync(localEntity) &&
          localSourceDao
              .getEntityUpdatedAt(localEntity)
              .isAfter(item.updatedAtUtc)) {
        // Local breadcrumb only. IDs are UUIDs and entity names are type
        // identifiers - no PII.
        LoggerService.logDebug(
          '[sync-telemetry] SyncSkipStaleRow '
          'entity=$entityName id=${item.id} '
          'localUpdatedAt=${localSourceDao.getEntityUpdatedAt(localEntity).toIso8601String()} '
          'serverUpdatedAt=${item.updatedAtUtc.toIso8601String()}',
        );
        return const Success(null);
      }

      // Born-deleted acknowledgement breadcrumb: the server echoed back a
      // row with isDeleted=true that we never had locally (or that we'd
      // already tombstoned). The backend's `SyncConflictResolver` never
      // inserts these - it just clears our `needsSync` flag. If a row got
      // soft-deleted before its first successful upload, this is the path
      // that makes it disappear from the server's perspective forever.
      // Surfaces the "only boss / missing soldier rows" adventure-quest bug.
      if (item.isDeleted && localEntity == null) {
        LoggerService.logErrorToCrashlytics(
          message: '[sync-telemetry] SyncBornDeletedAck',
          error:
              'entity=$entityName id=${item.id} '
              'serverUpdatedAt=${item.updatedAtUtc.toIso8601String()}',
        );
      }

      // When data comes from remote, don't mark as needing sync
      // Use upsertEntityWithNulls to ensure null values are persisted correctly
      await localSourceDao.upsertEntityWithNulls(
        entity: await toEntity(
          item,
          isDeleted: item.isDeleted,
          needsSync: false,
          encryptFunction: encryptFunction,
        ),
        needSync: false,
      );

      return const Success(null);
    } on Exception catch (e, stackTrace) {
      final msg = 'Failed to upsert $entityName from remote';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }

  Future<Result<void>> deleteTombstone(String id) async {
    try {
      final deletedRows = await localSourceDao.deletePermanently(id);

      if (deletedRows == 0) {
        final msg = '$entityName tombstone to be deleted was not found';
        LoggerService.logWarning(msg);
        return Failure(msg);
      }

      return const Success(null);
    } on Exception catch (e, stackTrace) {
      final msg = 'Failed to delete $entityName tombstone in local database';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }

  Future<Result<List<T>>> getPendingChanges() async {
    try {
      final pendingEntities = await localSourceDao.getPendingSync();
      final futures = pendingEntities.map((e) => toDomain(e, decryptFunction));
      final domainItems = await Future.wait(futures);
      return Success(domainItems);
    } on Exception catch (e, stackTrace) {
      final msg = 'Failed to fetch pending changes for $entityName';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }

  /// Counts rows still flagged as needing sync. Used post-sync to detect
  /// items that the upload path failed to clear - skips decryption since
  /// only the count is needed.
  Future<int> countPendingChanges() async {
    try {
      return await localSourceDao.countPendingSync();
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to count pending changes for $entityName',
        e,
        stackTrace,
      );
      return 0;
    }
  }

  @override
  Future<Result<T>> restore(String id) {
    try {
      return localSourceDao.restoreById(id).then((wasRestored) {
        if (!wasRestored) {
          final msg = '$entityName to be restored was not found';
          LoggerService.logWarning(msg);
          return Failure(msg);
        }

        return getById(id);
      });
    } on Exception catch (e, stackTrace) {
      final msg = 'Failed to restore $entityName';
      LoggerService.logError(msg, e, stackTrace);
      return Future.value(Failure(msg));
    }
  }

  @override
  Future<Result<bool>> checkNeedsSync(String id) async {
    try {
      final entity = await localSourceDao.getByIdIncludingDeletedSync(id);

      if (entity == null) {
        final msg = '$entityName not found';
        LoggerService.logWarning(msg);
        return Failure(msg);
      }

      return Success(localSourceDao.isEntityNeedsSync(entity));
    } on Exception catch (e, stackTrace) {
      final msg = 'Failed to check needsSync for $entityName';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }
}
