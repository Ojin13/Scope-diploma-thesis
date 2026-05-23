import 'package:injectable/injectable.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/shop/domain/services/daily_shop_service.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/domain/item_catalog/item_budget_calculator.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// 75% of a common item's price, rounded to nearest 10, min 100g
int calculateRerollCost(int avatarLevel) {
  final commonPrice = ItemBudgetCalculator.computePrice(
    level: avatarLevel,
    itemType: ItemType.weapon,
    rarity: ItemRarity.common,
  );
  final rawCost = (commonPrice * 0.75).ceil();
  final rounded = ((rawCost + 9) ~/ 10) * 10;
  if (rounded < 100) {
    return 100;
  }
  return rounded;
}

@injectable
class RerollShopItemsUseCase implements UseCase<void, NoParams> {
  RerollShopItemsUseCase(
    this._userRepository,
    this._dailyShopService,
    this._userEventQueuer,
  );

  final UserRepository _userRepository;
  final DailyShopService _dailyShopService;
  final UserEventQueuer _userEventQueuer;

  @override
  Future<Result<void>> call(NoParams params) async {
    LoggerService.logDebug('RerollShopItemsUseCase: rerolling shop items');
    try {
      final userResult = await _userRepository.getCurrentUser();
      if (userResult is Failure<AppUser?>) {
        return Failure(userResult.message);
      }
      final user = userResult.getValue();
      if (user == null) {
        const msg = 'No current user found';
        LoggerService.logWarning(msg);
        return const Failure(msg);
      }

      final cost = calculateRerollCost(
        AvatarStatsService.calculateLevel(user),
      );

      if (user.goldAmount < cost) {
        LoggerService.logWarning(
          'Cannot reroll shop. Has ${user.goldAmount}g, needs ${cost}g',
        );
        return const Failure('Insufficient gold');
      }

      final deductResult = await _userRepository.grantGold(-cost);
      switch (deductResult) {
        case Failure(:final message):
          LoggerService.logError(
            'Failed to deduct gold for shop reroll',
            message,
          );
          return Failure(message);
        case Success():
          break;
      }

      final regenResult = await _dailyShopService.regenerateShopItems();
      switch (regenResult) {
        case Failure(:final message):
          // refund on failure
          await _userRepository.grantGold(cost);
          LoggerService.logError('Failed to regenerate shop items', message);
          return Failure(message);
        case Success():
          await _userEventQueuer.queueGrantRewardEvent(
            goldAmount: -cost,
            expAmount: 0,
            reason: RewardReason.shopReroll,
          );
          LoggerService.logDebug('Shop rerolled for $cost gold');
          return const Success(null);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to reroll shop items';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
