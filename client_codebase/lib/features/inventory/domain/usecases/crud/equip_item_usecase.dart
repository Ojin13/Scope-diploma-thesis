import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart';
import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope/features/inventory/domain/repository/equipment_repository.dart';
import 'package:scope/features/inventory/domain/repository/inventory_repository.dart';
import 'package:scope/features/inventory/domain/repository/item_instance_repository.dart';
import 'package:scope/features/inventory/domain/usecases/dto/equip_item_dto.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class EquipItemUseCase implements UseCase<EquippedItem, EquipItemDto> {
  EquipItemUseCase(
    this._equipmentRepository,
    this._inventoryRepository,
    this._itemInstanceRepository,
    this._unitOfWork,
    this._analyticsService,
    this._completeChecklistItemUseCase,
  );

  final EquipmentRepository _equipmentRepository;
  final InventoryRepository _inventoryRepository;
  final ItemInstanceRepository _itemInstanceRepository;
  final UnitOfWork _unitOfWork;
  final AnalyticsService _analyticsService;
  final CompleteChecklistItemUseCase _completeChecklistItemUseCase;

  @override
  Future<Result<EquippedItem>> call(EquipItemDto dto) async {
    LoggerService.logDebug(
      'EquipItemUseCase: equipping item instanceId=${dto.itemInstanceId} '
      'slot=${dto.slot.name}',
    );
    try {
      final instanceResult = await _itemInstanceRepository.getById(
        dto.itemInstanceId,
      );
      final ItemInstance instance;
      switch (instanceResult) {
        case Failure(:final message):
          LoggerService.logWarning(
            'Cannot equip item. Instance not found: $message',
          );
          return Failure(message);
        case Success(:final value):
          instance = value;
      }

      final expectedSlot = EquipmentSlotX.fromItemType(instance.itemType);
      if (expectedSlot != dto.slot) {
        const msg = 'Item type does not match the target equipment slot';
        LoggerService.logWarning(msg);
        return const Failure(msg);
      }

      final inventoryResult = await _inventoryRepository
          .getByItemIdForCurrentUser(dto.itemInstanceId);
      switch (inventoryResult) {
        case Failure(:final message):
          return Failure(message);
        case Success(:final value):
          if (value == null || value.isDeleted) {
            const msg = 'Item not available in inventory';
            LoggerService.logWarning(msg);
            return const Failure(msg);
          }
      }

      // transaction so the inventory delete and equipped insert are atomic.
      // otherwise a crash between them would lose the item.
      final equipResult = await _unitOfWork.transaction<Result<EquippedItem>>(
        () async {
          // if the slot is occupied, restore the current item to inventory first
          final loadoutResult = await _equipmentRepository
              .getHydratedLoadoutSync();
          switch (loadoutResult) {
            case Failure(:final message):
              throw Exception('Failed to load current loadout: $message');
            case Success(:final value):
              final currentInSlot = value
                  .where((item) => item.slot == dto.slot)
                  .toList();
              if (currentInSlot.isNotEmpty) {
                final currentItem = currentInSlot.first;
                final restoreResult = await _grantToInventory(
                  currentItem.itemInstance.id,
                );
                if (restoreResult is Failure<InventoryEntry>) {
                  throw Exception(
                    'Failed to restore previously equipped item: '
                    '${restoreResult.message}',
                  );
                }
              }
          }

          final removeResult = await _removeFromInventory(dto.itemInstanceId);
          if (removeResult is Failure<dynamic>) {
            throw Exception(
              'Failed to remove item from inventory: ${removeResult.message}',
            );
          }

          final result = await _equipmentRepository.equipItem(
            slot: dto.slot,
            itemInstanceId: dto.itemInstanceId,
          );
          if (result is Failure<EquippedItem>) {
            throw Exception('Failed to equip item: ${result.message}');
          }
          return result;
        },
      );

      if (equipResult case Success(:final value)) {
        LoggerService.logDebug(
          'EquipItemUseCase: equipped instanceId=${dto.itemInstanceId} '
          'slot=${dto.slot.name} equippedItemId=${value.id}',
        );
        unawaited(
          _analyticsService.logEvent(
            AnalyticsEvent.itemEquipped(
              slot: dto.slot,
              rarity: instance.rarity,
            ),
          ),
        );

        unawaited(
          _completeChecklistItemUseCase(ChecklistItemType.equipFirstItem),
        );
      }

      return equipResult;
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to equip item';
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
            'EquipItemUseCase._grantToInventory: no existing entry, '
            'creating new inventoryEntryId=${newEntry.id} '
            'instanceId=$itemId',
          );
          return _inventoryRepository.create(newEntry);
        }
        LoggerService.logDebug(
          'EquipItemUseCase._grantToInventory: restoring '
          'inventoryEntryId=${value.id} instanceId=$itemId '
          'wasDeleted=${value.isDeleted}',
        );
        return _inventoryRepository.update(
          value.copyWith(isDeleted: false),
        );
    }
  }

  Future<Result<dynamic>> _removeFromInventory(String itemId) async {
    final existingResult = await _inventoryRepository.getByItemIdForCurrentUser(
      itemId,
    );
    switch (existingResult) {
      case Failure(:final message):
        return Failure(message);
      case Success(:final value):
        if (value == null || value.isDeleted) {
          LoggerService.logWarning(
            'EquipItemUseCase._removeFromInventory: no active entry '
            'for instanceId=$itemId (entryFound=${value != null}, '
            'isDeleted=${value?.isDeleted})',
          );
          return const Failure('Item not in inventory');
        }
        LoggerService.logDebug(
          'EquipItemUseCase._removeFromInventory: soft-deleting '
          'inventoryEntryId=${value.id} instanceId=$itemId',
        );
        return _inventoryRepository.delete(value.id);
    }
  }
}
