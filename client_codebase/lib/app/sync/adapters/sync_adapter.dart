import 'package:scope/app/sync/helpers/sync_changes_request_dto_builder.dart';
import 'package:scope_core/layers/data/remote/dto/sync/response/sync_response_dto.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';

typedef EncryptionFunc = Future<String> Function(String);

// Non-generic contract for a single entity type's sync behavior.
// Each adapter owns the full round-trip: filtering pending changes,
// converting to/from DTOs, and reading/writing its slot in the
// request/response. Adding a new synced entity = one adapter + register in DI.
abstract interface class SyncAdapter {
  // Matches the LocalDbDataSource map entry key.
  String get dataSourceKey;

  // False for receive-only types (users, premade habits).
  bool get sendsToServer;

  List<BaseModel> filterEntities(List<BaseModel> entities);

  Future<List<Object>> toDtos(List<BaseModel> entities, EncryptionFunc encrypt);

  Future<List<BaseModel>> fromDtos(List<Object> dtos, EncryptionFunc decrypt);

  List<Object> extractFromResponse(SyncResponseDto response);

  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  );
}

// Typed base bridging the non-generic SyncAdapter to typed methods.
// List<TModel>.from() type-checks at the boundary - fails fast if the wrong
// entity type is routed in. Concrete adapters implement the typed variants
// plus the response/request plumbing.
abstract class TypedSyncAdapter<TModel extends BaseModel, TDto extends Object>
    implements SyncAdapter {
  @override
  bool get sendsToServer => true;

  @override
  List<BaseModel> filterEntities(List<BaseModel> entities) =>
      applyFilter(List<TModel>.from(entities));

  @override
  Future<List<Object>> toDtos(
    List<BaseModel> entities,
    EncryptionFunc encrypt,
  ) async => convertToDtos(List<TModel>.from(entities), encrypt);

  @override
  Future<List<BaseModel>> fromDtos(
    List<Object> dtos,
    EncryptionFunc decrypt,
  ) async => convertFromDtos(List<TDto>.from(dtos), decrypt);

  // Override to filter entities before sending. Default: no filtering.
  List<TModel> applyFilter(List<TModel> entities) => entities;

  Future<List<TDto>> convertToDtos(
    List<TModel> entities,
    EncryptionFunc encrypt,
  );

  Future<List<TModel>> convertFromDtos(List<TDto> dtos, EncryptionFunc decrypt);
}
