import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/scope_core.dart';

// T = Domain Model
abstract class BaseRepository<T extends BaseModel> {
  Result<Stream<List<T>>> getStream();
  Result<Stream<T?>> getStreamById(String id);
  Future<Result<List<T>>> getSnapshot();
  Future<Result<T>> create(T item);
  Future<Result<T>> update(T item);
  Future<Result<T>> updateWithNulls(T item);
  Future<Result<int>> delete(String id, {String? operationId});
  Future<Result<T>> getById(String id);
  Future<Result<T>> getByIdIncludingDeleted(String id);
  Future<Result<String?>> getOperationId(String id);
  Future<Result<T>> restore(String id);
  Future<Result<bool>> checkNeedsSync(String id);
}
