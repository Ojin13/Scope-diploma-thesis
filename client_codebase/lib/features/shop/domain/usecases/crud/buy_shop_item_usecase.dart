import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/app/services/idempotency_key_builder.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/repository/inventory_repository.dart';
import 'package:scope/features/inventory/domain/repository/item_instance_repository.dart';
import 'package:scope/features/shop/domain/models/daily_shop_item.dart';
import 'package:scope/features/shop/domain/repository/daily_shop_item_repository.dart';
import 'package:scope/features/shop/domain/services/daily_shop_service.dart';
import 'package:scope/features/shop/domain/usecases/dto/buy_shop_item_dto.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class BuyShopItemUseCase implements UseCase<InventoryEntry, BuyShopItemDto> {
  BuyShopItemUseCase(
    this._dailyShopItemRepository,
    this._itemInstanceRepository,
    this._inventoryRepository,
    this._userRepository,
    this._dailyShopService,
    this._completeChecklistItemUseCase,
    this._userEventQueuer,
  );

  final DailyShopItemRepository _dailyShopItemRepository;
  final ItemInstanceRepository _itemInstanceRepository;
  final InventoryRepository _inventoryRepository;
  final UserRepository _userRepository;
  final DailyShopService _dailyShopService;
  final CompleteChecklistItemUseCase _completeChecklistItemUseCase;
  final UserEventQueuer _userEventQueuer;

  @override
  Future<Result<InventoryEntry>> call(BuyShopItemDto dto) async {
    LoggerService.logDebug(
      'BuyShopItemUseCase: buying shop item shopItemId=${dto.shopItemId} '
      'buyPrice=${dto.buyPrice}',
    );
    try {
      final shopItemResult = await _dailyShopItemRepository.getById(
        dto.shopItemId,
      );
      DailyShopItem shopItem;
      switch (shopItemResult) {
        case Failure(:final message):
          LoggerService.logWarning(
            'Cannot buy shop item "${dto.itemName}". '
            'Lookup failed: $message',
          );
          return Failure(message);
        case Success(:final value):
          if (value.isDeleted) {
            const msg = 'Shop item no longer available';
            LoggerService.logWarning(
              'Cannot buy shop item "${dto.itemName}": already purchased',
            );
            return const Failure(msg);
          }
          shopItem = value;
      }

      final userResult = await _userRepository.getCurrentUser();
      switch (userResult) {
        case Failure(:final message):
          return Failure(message);
        case Success(:final value):
          if (value == null) {
            const msg = 'No current user found';
            LoggerService.logWarning(msg);
            return const Failure(msg);
          }
          if (value.goldAmount < dto.buyPrice) {
            const msg = 'Insufficient gold';
            LoggerService.logWarning(
              'Cannot buy shop item "${dto.itemName}". '
              'Has ${value.goldAmount}g, needs ${dto.buyPrice}g',
            );
            return const Failure(msg);
          }
      }

      final deductResult = await _userRepository.grantGold(-dto.buyPrice);
      switch (deductResult) {
        case Failure(:final message):
          LoggerService.logError(
            'Failed to deduct gold for shop item "${dto.itemName}"',
            message,
          );
          return Failure(message);
        case Success():
          break;
      }

      final itemInstance = shopItem.toItemInstance();
      final createItemResult = await _itemInstanceRepository.create(
        itemInstance,
      );
      switch (createItemResult) {
        case Failure(:final message):
          // refund on failure
          await _userRepository.grantGold(dto.buyPrice);
          LoggerService.logError(
            'Failed to create item instance for shop item "${dto.itemName}"',
            message,
          );
          return Failure(message);
        case Success():
          break;
      }

      final inventoryEntry = InventoryEntry(
        id: createUuid(),
        itemId: itemInstance.id,
        isDeleted: false,
      );
      final createEntryResult = await _inventoryRepository.create(
        inventoryEntry,
      );
      switch (createEntryResult) {
        case Failure(:final message):
          // refund on failure
          await _userRepository.grantGold(dto.buyPrice);
          LoggerService.logError(
            'Failed to create inventory entry for shop item "${dto.itemName}"',
            message,
          );
          return Failure(message);
        case Success():
          break;
      }

      await _dailyShopService.onItemPurchased(dto.shopItemId);

      await _userEventQueuer.queueGrantRewardEvent(
        goldAmount: -dto.buyPrice,
        expAmount: 0,
        reason: RewardReason.shopPurchase,
        idempotencyKey: IdempotencyKeyBuilder.shopPurchase(dto.shopItemId),
      );

      unawaited(
        _completeChecklistItemUseCase(ChecklistItemType.buyFirstShopItem),
      );

      return Success(inventoryEntry);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to buy shop item';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }
}
