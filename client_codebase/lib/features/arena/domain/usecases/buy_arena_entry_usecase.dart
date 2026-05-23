import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/data/remote/dto/arena/purchase_arena_entry_request_dto.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/item_catalog/item_budget_calculator.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// 17.5% of a common item price, rounded up to 10, floor of 20g
int calculateArenaEntryCost(int avatarLevel) {
  final commonPrice = ItemBudgetCalculator.computePrice(
    level: avatarLevel,
    itemType: ItemType.weapon,
    rarity: ItemRarity.common,
  );
  final rawCost = (commonPrice * 0.175).ceil();
  final rounded = ((rawCost + 9) ~/ 10) * 10;
  if (rounded < 20) {
    return 20;
  }
  return rounded;
}

// arena is online-only, no optimistic local state. backend returns the
// authoritative gold balance which we mirror locally so UI updates right away.
@injectable
class BuyArenaEntryUseCase {
  BuyArenaEntryUseCase(this._userRepository, this._remoteDbDataSource);

  final UserRepository _userRepository;
  final RemoteDbDataSource _remoteDbDataSource;

  Future<Result<void>> call() async {
    LoggerService.logDebug('BuyArenaEntryUseCase: buying arena entry');

    final userResult = await _userRepository.getCurrentUser();
    final AppUser user;
    switch (userResult) {
      case Failure(:final message, :final errorCode):
        return Failure(message, errorCode: errorCode);
      case Success(:final value) when value != null:
        user = value;
      default:
        const msg = 'No current user found';
        LoggerService.logWarning(msg);
        return const Failure(msg);
    }

    final cost = calculateArenaEntryCost(
      AvatarStatsService.calculateLevel(user),
    );

    final purchaseResult = await _remoteDbDataSource.purchaseArenaEntry(
      PurchaseArenaEntryRequestDto(idempotencyKey: createUuid(), cost: cost),
    );

    switch (purchaseResult) {
      case Failure(:final message, :final errorCode):
        LoggerService.logWarning(
          'Arena entry purchase rejected by server: $errorCode',
        );
        return Failure(message, errorCode: errorCode);
      case Success(:final value):
        final updateResult = await _userRepository.setGoldAmount(
          value.goldAmount,
        );
        switch (updateResult) {
          case Failure(:final message, :final errorCode):
            LoggerService.logError(
              'Arena purchase succeeded server-side but local gold mirror failed',
              message,
              StackTrace.current,
            );
            return Failure(message, errorCode: errorCode);
          case Success():
            return const Success(null);
        }
    }
  }
}
