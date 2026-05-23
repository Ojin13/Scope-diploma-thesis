import 'package:injectable/injectable.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/repository/equipment_repository.dart';
import 'package:scope/features/inventory/domain/repository/inventory_repository.dart';
import 'package:scope/features/inventory/domain/usecases/dto/unequip_item_dto.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class UnequipItemUseCase implements UseCase<void, UnequipItemDto> {
  UnequipItemUseCase(
    this._equipmentRepository,
    this._inventoryRepository,
    this._unitOfWork,
  );

  final EquipmentRepository _equipmentRepository;
  final InventoryRepository _inventoryRepository;
  final UnitOfWork _unitOfWork;

  @override
  Future<Result<void>> call(UnequipItemDto dto) async {
    LoggerService.logDebug(
      'UnequipItemUseCase: unequipping slot=${dto.slot.name}',
    );
    try {
      final loadoutResult = await _equipmentRepository.getHydratedLoadoutSync();
      final String itemInstanceId;
      switch (loadoutResult) {
        case Failure(:final message):
          return Failure(message);
        case Success(:final value):
          final currentInSlot = value
              .where((item) => item.slot == dto.slot)
              .toList();
          if (currentInSlot.isEmpty) {
            const msg = 'No item equipped in this slot';
            LoggerService.logWarning(msg);
            return const Failure(msg);
          }
          itemInstanceId = currentInSlot.first.itemInstance.id;
      }

      // transaction so unequip and restore are atomic. a failed restore
      // rolls back the unequip, otherwise the item would be lost.
      await _unitOfWork.transaction<void>(() async {
        final unequipResult = await _equipmentRepository.unequipItem(
          slot: dto.slot,
        );
        if (unequipResult is Failure) {
          throw Exception(
            'Failed to remove item from slot: ${unequipResult.message}',
          );
        }

        final grantResult = await _grantToInventory(itemInstanceId);
        if (grantResult is Failure) {
          throw Exception(
            'Failed to restore item to inventory: '
            '${(grantResult as Failure).message}',
          );
        }
      });

      LoggerService.logDebug(
        'UnequipItemUseCase: unequipped slot=${dto.slot.name} '
        'instanceId=$itemInstanceId',
      );
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to unequip item';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  Future<Result<InventoryEntry>> _grantToInventory(String itemId) async {
    final existingResult = await _inventoryRepository.getByItemIdForCurrentUser(
      itemId,
      includeDeleted: true,
    );
    switch (existingResult) {
      case Failure(:final message):
        return Failure(message);
      case Success(:final value):
        if (value == null) {
          final newEntry = InventoryEntry(
            id: createUuid(),
            itemId: itemId,
            isDeleted: false,
          );
          LoggerService.logDebug(
            'UnequipItemUseCase._grantToInventory: no existing entry, '
            'creating new inventoryEntryId=${newEntry.id} '
            'instanceId=$itemId',
          );
          return _inventoryRepository.create(newEntry);
        }
        LoggerService.logDebug(
          'UnequipItemUseCase._grantToInventory: restoring '
          'inventoryEntryId=${value.id} instanceId=$itemId '
          'wasDeleted=${value.isDeleted}',
        );
        return _inventoryRepository.update(
          value.copyWith(isDeleted: false),
        );
    }
  }
}
