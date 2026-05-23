import 'package:injectable/injectable.dart';
import 'package:scope/app/services/idempotency_key_builder.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/repository/equipment_repository.dart';
import 'package:scope/features/inventory/domain/repository/inventory_repository.dart';
import 'package:scope/features/inventory/domain/repository/item_instance_repository.dart';
import 'package:scope/features/inventory/domain/usecases/dto/sell_item_dto.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class SellItemUseCase implements UseCase<InventoryEntry, SellItemDto> {
  SellItemUseCase(
    this._inventoryRepository,
    this._equipmentRepository,
    this._itemInstanceRepository,
    this._userRepository,
    this._userEventQueuer,
  );

  final InventoryRepository _inventoryRepository;
  final EquipmentRepository _equipmentRepository;
  final ItemInstanceRepository _itemInstanceRepository;
  final UserRepository _userRepository;
  final UserEventQueuer _userEventQueuer;

  @override
  Future<Result<InventoryEntry>> call(SellItemDto dto) async {
    LoggerService.logDebug(
      'SellItemUseCase: selling item itemId=${dto.itemId} '
      'sellPrice=${dto.sellPrice}',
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
          }

          final goldResult = await _userRepository.grantGold(dto.sellPrice);
          switch (goldResult) {
            case Failure(:final message):
              LoggerService.logError(
                'Failed to grant gold after selling "${dto.itemName}"',
                message,
              );
              return Failure(message);
            case Success():
              await _userEventQueuer.queueGrantRewardEvent(
                goldAmount: dto.sellPrice,
                expAmount: 0,
                reason: RewardReason.sellItem,
                idempotencyKey: IdempotencyKeyBuilder.sellItem(dto.itemId),
              );
              LoggerService.logDebug(
                'SellItemUseCase: sold instanceId=${dto.itemId} '
                'inventoryEntryId=${value.id} sellPrice=${dto.sellPrice}',
              );
              return Success(value.copyWith(isDeleted: true));
          }
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to sell item';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }
}
