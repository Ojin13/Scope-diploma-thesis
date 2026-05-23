import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/features/inventory/data/data_source_factories/equipped_item_source_factory.dart';
import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope/features/inventory/domain/repository/equipment_repository.dart';
import 'package:scope/features/inventory/domain/repository/item_instance_repository.dart';
import 'package:scope_core/layers/data/local/daos/inventory/equipped_item_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/services/current_user_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';
import 'package:scope_core/utils/uuid_util.dart';

@LazySingleton(as: EquipmentRepository)
class EquipmentRepositoryImpl
    extends MultiSourceRepository<EquippedItem, EquippedItemsTableData>
    implements EquipmentRepository {
  EquipmentRepositoryImpl(
    EquippedItemDao equippedItemDao,
    this._itemInstanceRepository,
  ) : _equippedItemDao = equippedItemDao,
      super(
        localDbDataSource: EquippedItemSourceFactory.createSource(
          equippedItemDao,
        ),
      );

  final EquippedItemDao _equippedItemDao;
  final ItemInstanceRepository _itemInstanceRepository;

  @override
  Result<Stream<List<EquippedItem>>> getHydratedStream() {
    try {
      final equippedItemsStream = getStream().getValue();
      if (equippedItemsStream == null) {
        const msg = 'Failed to get equipped items stream';
        LoggerService.logError(msg);
        return const Failure(msg);
      }

      final itemInstancesStream = _itemInstanceRepository
          .getStream()
          .getValue();
      if (itemInstancesStream == null) {
        const msg = 'Failed to get item instances stream for hydration';
        LoggerService.logError(msg);
        return const Failure(msg);
      }

      final hydratedStream =
          CombineLatestStream.combine2<
            List<EquippedItem>,
            List<ItemInstance>,
            List<EquippedItem>
          >(
            equippedItemsStream,
            itemInstancesStream,
            _hydrateEquippedItems,
          );

      return Success(hydratedStream);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get hydrated equipped items stream';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<List<EquippedItem>>> getHydratedLoadoutSync() async {
    try {
      final equippedResult = await getSnapshot();
      final equippedItems = equippedResult.getValue();
      if (equippedItems == null) {
        const msg = 'Failed to fetch equipped items snapshot';
        LoggerService.logError(msg);
        return const Failure(msg);
      }

      final instancesResult = await _itemInstanceRepository.getSnapshot();
      final instances = instancesResult.getValue();
      if (instances == null) {
        const msg = 'Failed to fetch item instances for hydration';
        LoggerService.logError(msg);
        return const Failure(msg);
      }

      return Success(_hydrateEquippedItems(equippedItems, instances));
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get hydrated loadout sync';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<EquippedItem>> equipItem({
    required EquipmentSlot slot,
    required String itemInstanceId,
  }) async {
    try {
      final userId = CurrentUserService.getCurrentUserOrThrow().uid;

      // soft delete keeps the tombstone for sync
      final existingEntity = await _equippedItemDao.getByUserAndSlotSync(
        userId: userId,
        slot: slot.name,
      );
      if (existingEntity != null) {
        LoggerService.logDebug(
          'EquipmentRepository.equipItem: soft-deleting existing '
          'equippedItemId=${existingEntity.id} in slot=${slot.name}',
        );
        await localDbDataSource!.delete(existingEntity.id);
      }

      final equippedItem = EquippedItem(
        id: createUuid(),
        slot: slot,
        itemInstance: ItemInstance.empty(itemInstanceId),
        isDeleted: false,
      );

      LoggerService.logDebug(
        'EquipmentRepository.equipItem: creating '
        'equippedItemId=${equippedItem.id} slot=${slot.name} '
        'instanceId=$itemInstanceId',
      );
      return await create(equippedItem);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to equip item';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> unequipItem({required EquipmentSlot slot}) async {
    try {
      final userId = CurrentUserService.getCurrentUserOrThrow().uid;

      final existingEntity = await _equippedItemDao.getByUserAndSlotSync(
        userId: userId,
        slot: slot.name,
      );
      if (existingEntity == null) {
        const msg = 'No item equipped in slot';
        LoggerService.logWarning(msg);
        return const Failure(msg);
      }

      LoggerService.logDebug(
        'EquipmentRepository.unequipItem: soft-deleting '
        'equippedItemId=${existingEntity.id} slot=${slot.name} '
        'instanceId=${existingEntity.itemInstanceId}',
      );
      await localDbDataSource!.delete(existingEntity.id);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to unequip item';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> deleteByItemInstanceId(String itemInstanceId) async {
    try {
      LoggerService.logDebug(
        'EquipmentRepository.deleteByItemInstanceId: soft-deleting '
        'equipped items for instanceId=$itemInstanceId',
      );
      await _equippedItemDao.softDeleteByItemInstanceId(itemInstanceId);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete equipped item by item instance ID';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  List<EquippedItem> _hydrateEquippedItems(
    List<EquippedItem> equippedItems,
    List<ItemInstance> instances,
  ) {
    final instanceMap = <String, ItemInstance>{
      for (final instance in instances) instance.id: instance,
    };

    return equippedItems.map((item) {
      final fullInstance = instanceMap[item.itemInstance.id];
      if (fullInstance != null) {
        return item.copyWith(itemInstance: fullInstance);
      }
      return item;
    }).toList();
  }
}
