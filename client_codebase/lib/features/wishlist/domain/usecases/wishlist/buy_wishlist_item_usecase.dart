import 'package:injectable/injectable.dart';
import 'package:scope/app/services/idempotency_key_builder.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/wishlist/domain/models/wishlist_item.dart';
import 'package:scope/features/wishlist/domain/repository/wishlist_item_repository.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/data/local/tables/inventory/wishlist_item_status.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

@injectable
class BuyWishlistItemUseCase implements UseCase<WishlistItem, String> {
  BuyWishlistItemUseCase(
    this._wishlistItemRepository,
    this._userRepository,
    this._userEventQueuer,
  );

  final WishlistItemRepository _wishlistItemRepository;
  final UserRepository _userRepository;
  final UserEventQueuer _userEventQueuer;

  @override
  Future<Result<WishlistItem>> call(String itemId) async {
    LoggerService.logDebug(
      'BuyWishlistItemUseCase: buying wishlist item itemId=$itemId',
    );
    try {
      final itemResult = await _wishlistItemRepository.getById(itemId);
      WishlistItem item;
      switch (itemResult) {
        case Failure(:final message):
          LoggerService.logWarning(
            'Cannot buy wishlist item. Lookup failed: $message',
          );
          return Failure(message);
        case Success(:final value):
          if (value.isDeleted) {
            const msg = 'Wishlist item no longer available';
            return const Failure(msg);
          }
          if (value.status == WishlistItemStatus.purchased) {
            const msg = 'Wishlist item already purchased';
            return const Failure(msg);
          }
          item = value;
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
          if (value.silverAmount < item.silverPrice) {
            const msg = 'Insufficient silver';
            LoggerService.logWarning(
              'Cannot buy wishlist item id=${item.id}: '
              'has ${value.silverAmount}s, needs ${item.silverPrice}s',
            );
            return const Failure(msg);
          }
      }

      final deductResult = await _userRepository.grantSilver(-item.silverPrice);
      switch (deductResult) {
        case Failure(:final message):
          LoggerService.logError(
            'Failed to deduct silver for wishlist item id=${item.id}',
            message,
          );
          return Failure(message);
        case Success():
          break;
      }

      final purchased = item.copyWith(
        status: WishlistItemStatus.purchased,
        purchasedAt: MockableDate.utcNow(),
      );
      final updateResult = await _wishlistItemRepository.update(purchased);
      switch (updateResult) {
        case Failure(:final message):
          // refund silver since the status update failed
          await _userRepository.grantSilver(item.silverPrice);
          LoggerService.logError(
            'Failed to update wishlist item status to purchased',
            message,
          );
          return Failure(message);
        case Success():
          break;
      }

      await _userEventQueuer.queueGrantRewardEvent(
        goldAmount: 0,
        expAmount: 0,
        silverAmount: -item.silverPrice,
        reason: RewardReason.wishlistPurchase,
        idempotencyKey: IdempotencyKeyBuilder.wishlistPurchase(item.id),
      );

      return Success(purchased);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to buy wishlist item';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
