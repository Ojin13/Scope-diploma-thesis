import 'package:injectable/injectable.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/repository/inventory_repository.dart';
import 'package:scope/features/inventory/domain/repository/item_instance_repository.dart';
import 'package:scope/features/inventory/domain/usecases/dto/grant_inventory_item_dto.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GrantInventoryItemUseCase
    implements UseCase<InventoryEntry, GrantInventoryItemDto> {
  GrantInventoryItemUseCase(
    this._inventoryRepository,
    this._itemInstanceRepository,
  );

  final InventoryRepository _inventoryRepository;
  final ItemInstanceRepository _itemInstanceRepository;

  @override
  Future<Result<InventoryEntry>> call(GrantInventoryItemDto dto) async {
    LoggerService.logDebug(
      'GrantInventoryItemUseCase: granting item itemId=${dto.itemId}',
    );
    try {
      final itemResult = await _itemInstanceRepository.getById(dto.itemId);
      switch (itemResult) {
        case Failure(:final message):
          LoggerService.logWarning(
            'Cannot grant inventory item. Instance lookup failed: $message',
          );
          return Failure(message);
        case Success():
          break;
      }

      final existingResult = await _inventoryRepository
          .getByItemIdForCurrentUser(
            dto.itemId,
            includeDeleted: true,
          );

      switch (existingResult) {
        case Failure(:final message):
          return Failure(message);
        case Success(:final value):
          if (value == null) {
            final newEntry = InventoryEntry(
              id: createUuid(),
              itemId: dto.itemId,
              isDeleted: false,
            );
            return _inventoryRepository.create(newEntry);
          }

          final updatedEntry = value.copyWith(isDeleted: false);
          return _inventoryRepository.update(updatedEntry);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to grant inventory item';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
