import 'package:injectable/injectable.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/repository/equipment_repository.dart';
import 'package:scope/features/inventory/domain/repository/inventory_repository.dart';
import 'package:scope/features/inventory/domain/repository/item_instance_repository.dart';
import 'package:scope/features/inventory/domain/usecases/dto/remove_inventory_items_dto.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class RemoveInventoryItemsUseCase
    implements UseCase<InventoryEntry, RemoveInventoryItemsDto> {
  RemoveInventoryItemsUseCase(
    this._inventoryRepository,
    this._equipmentRepository,
    this._itemInstanceRepository,
  );

  final InventoryRepository _inventoryRepository;
  final EquipmentRepository _equipmentRepository;
  final ItemInstanceRepository _itemInstanceRepository;

  @override
  Future<Result<InventoryEntry>> call(RemoveInventoryItemsDto dto) async {
    LoggerService.logDebug(
      'RemoveInventoryItemsUseCase: removing item itemId=${dto.itemId}',
    );
    try {
      final existingResult = await _inventoryRepository
          .getByItemIdForCurrentUser(dto.itemId);

      switch (existingResult) {
        case Failure(:final message):
          return Failure(message);
        case Success(:final value):
          if (value == null) {
            const msg = 'Inventory item not found';
            LoggerService.logWarning(msg);
            return const Failure(msg);
          }

          await _equipmentRepository.deleteByItemInstanceId(value.itemId);

          final deleteResult = await _inventoryRepository.delete(value.id);
          switch (deleteResult) {
            case Failure(:final message):
              return Failure(message);
            case Success():
              await _itemInstanceRepository.delete(value.itemId);
              return Success(value.copyWith(isDeleted: true));
          }
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to remove inventory item';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
