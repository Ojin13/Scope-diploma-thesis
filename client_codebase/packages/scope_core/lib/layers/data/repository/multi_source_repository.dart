import 'dart:async';

import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/layers/domain/repository/base_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

/// The default implementation of multi-source repository queries only local
/// data source. If a different behavior is needed then override needed methods
/// in the specific repository that extends this class.
///
/// e.g.: Some sensitive data may not have local representation and can only be
/// be fetched from remote - like some currency or achievements. In that case
/// override eg getById method to fetch it from only from remote source.

// T = Domain Model
// E = Entity Model
abstract class MultiSourceRepository<T extends BaseModel, E>
    implements BaseRepository<T> {
  MultiSourceRepository({this.localDbDataSource, this.remoteDbDataSource}) {
    if (localDbDataSource == null && remoteDbDataSource == null) {
      throw ArgumentError('At least one data source must be provided');
    }
  }
  final LocalDbDataSource<T, E>? localDbDataSource; // <-- Default data source
  final RemoteDbDataSource? remoteDbDataSource;

  @override
  Result<Stream<List<T>>> getStream() {
    try {
      if (localDbDataSource != null) {
        return localDbDataSource!.getStream();
      }

      return const Failure('No suitable data source for streaming');
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch stream';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<List<T>>> getSnapshot() async {
    try {
      if (localDbDataSource != null) {
        return await localDbDataSource!.getSnapshot();
      }

      return const Failure('No suitable data source for snapshot');
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch snapshot';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Result<Stream<T?>> getStreamById(String id) {
    try {
      if (localDbDataSource != null) {
        return localDbDataSource!.getStreamById(id);
      }

      return const Failure('No suitable data source for streaming');
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch stream by id';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<T>> create(T item, {bool needsSync = true}) async {
    try {
      if (localDbDataSource != null) {
        // `needsSync=false` is for callers that have already persisted the
        // row via a dedicated endpoint (e.g. `/createUser`) and are just
        // caching the result locally - so the row isn't pending upload and
        // the sync stale-row guard can't false-positive on clock skew.
        final localResult = await localDbDataSource!.create(
          item,
          needsSync: needsSync,
        );

        if (localResult is Failure) {
          return localResult;
        }

        return localResult;
      }

      return const Failure('No suitable data source for create operation');
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to create item';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<T>> update(T item) async {
    try {
      if (localDbDataSource != null) {
        // Update locally (automatically marked as needsSync)
        final localResult = await localDbDataSource!.update(item);

        if (localResult is Failure) {
          return localResult;
        }

        return localResult;
      }

      return const Failure('No suitable data source for update operation');
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to update item';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  /// Updates an entity including null values.
  /// This method explicitly sets all fields including nulls, which is necessary
  /// when you need to set a field to null in the database.
  /// Use this method instead of [update] when you need to persist null values.
  @override
  Future<Result<T>> updateWithNulls(T item) async {
    try {
      if (localDbDataSource != null) {
        // Update locally with nulls (automatically marked as needsSync)
        final localResult = await localDbDataSource!.updateWithNulls(item);

        if (localResult is Failure) {
          return localResult;
        }

        return localResult;
      }

      return const Failure('No suitable data source for update operation');
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to update item with nulls';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<int>> delete(String id, {String? operationId}) async {
    try {
      if (localDbDataSource != null) {
        // Soft delete locally (creates tombstone, marks as needsSync)
        final localResult = await localDbDataSource!.delete(
          id,
          operationId: operationId,
        );

        if (localResult is Failure) {
          return localResult;
        }

        return localResult;
      }

      return const Failure('No suitable data source for delete operation');
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete item';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<T>> getById(String id) async {
    try {
      if (localDbDataSource != null) {
        return await localDbDataSource!.getById(id);
      }

      return const Failure('No suitable data source');
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch item by id';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<T>> getByIdIncludingDeleted(String id) async {
    try {
      if (localDbDataSource != null) {
        return await localDbDataSource!.getByIdIncludingDeleted(id);
      }

      return const Failure('No suitable data source');
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch item by id (including deleted)';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<String?>> getOperationId(String id) async {
    try {
      if (localDbDataSource != null) {
        return await localDbDataSource!.getOperationId(id);
      }

      return const Failure('No suitable data source');
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get operationId';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<T>> restore(String id) async {
    try {
      if (localDbDataSource != null) {
        // Restore locally (automatically marked as needsSync)
        final localResult = await localDbDataSource!.restore(id);

        if (localResult is Failure) {
          return localResult;
        }

        return localResult;
      }

      return const Failure('No suitable data source for restore operation');
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to restore item';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool>> checkNeedsSync(String id) async {
    try {
      if (localDbDataSource != null) {
        return await localDbDataSource!.checkNeedsSync(id);
      }

      return const Failure('No suitable data source');
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to check needsSync';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
