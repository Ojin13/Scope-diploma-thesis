import 'package:injectable/injectable.dart';
import 'package:scope/features/inventory/data/data_source_factories/inventory_source_factory.dart';
import 'package:scope/features/inventory/data/mappers/inventory_mapper.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/repository/inventory_repository.dart';
import 'package:scope_core/layers/data/local/daos/inventory/inventory_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/services/current_user_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@LazySingleton(as: InventoryRepository)
class InventoryRepositoryImpl
    extends MultiSourceRepository<InventoryEntry, InventoryEntriesTableData>
    implements InventoryRepository {
  InventoryRepositoryImpl(InventoryDao inventoryDao)
    : _inventoryDao = inventoryDao,
      super(
        localDbDataSource: InventorySourceFactory.createSource(inventoryDao),
      );

  final InventoryDao _inventoryDao;

  @override
  Future<Result<InventoryEntry?>> getByItemIdForCurrentUser(
    String itemId, {
    bool includeDeleted = false,
  }) async {
    try {
      final userId = CurrentUserService.getCurrentUserOrThrow().uid;
      final entity = includeDeleted
          ? await _inventoryDao.getByUserAndItemIdIncludingDeletedSync(
              userId: userId,
              itemId: itemId,
            )
          : await _inventoryDao.getByUserAndItemIdSync(
              userId: userId,
              itemId: itemId,
            );

      if (entity == null) {
        return const Success(null);
      }

      return Success(entity.toDomain());
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get inventory item by itemId for current user';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
