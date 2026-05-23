import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/shop/domain/models/daily_shop_item.dart';
import 'package:scope/features/shop/domain/services/daily_shop_service.dart';
import 'package:scope/features/shop/domain/services/shop_facade.dart';
import 'package:scope/features/shop/domain/usecases/dto/buy_shop_item_dto.dart';
import 'package:scope/features/shop/presentation/models/shop_item_view_data.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'shop_bloc.freezed.dart';
part 'shop_bloc_event.dart';
part 'shop_bloc_state.dart';

@injectable
class ShopBloc extends Bloc<ShopBlocEvent, ShopBlocState> {
  ShopBloc(this._shopFacade, this._snackBarService, this._dayChangeService)
    : super(const ShopBlocState()) {
    on<ShopBlocEvent>(_onEvent);
  }

  final ShopFacade _shopFacade;
  final SnackBarService _snackBarService;
  final DayChangeService _dayChangeService;

  Future<void> _onEvent(
    ShopBlocEvent event,
    Emitter<ShopBlocState> emit,
  ) async {
    switch (event) {
      case _WatchShopItems():
        await _onWatchShopItems(emit);
      case _RetryWatch():
        add(const ShopBlocEvent.watchShopItems());
      case _BuyItem(:final itemId, :final itemName, :final buyPrice):
        await _onBuyItem(
          itemId: itemId,
          itemName: itemName,
          buyPrice: buyPrice,
          emit: emit,
        );
      case _RerollShop():
        await _onRerollShop(emit);
    }
  }

  Future<void> _onWatchShopItems(Emitter<ShopBlocState> emit) async {
    emit(state.copyWith(blocStatus: ShopBlocStatus.loading));

    // refresh on midnight and on 18:00 boundary, switchMap drops the old stream
    final shopStream =
        MergeStream([
          _dayChangeService.dayChangeStream,
          _shopRefreshStream(),
        ]).switchMap<List<DailyShopItem>>((
          _,
        ) {
          return Stream.fromFuture(
            _shopFacade.dailyShopService.ensureTodaysShopExists(),
          ).asyncExpand((ensureResult) {
            if (ensureResult is Failure) {
              return Stream<List<DailyShopItem>>.error(
                'Failed to ensure shop items',
              );
            }
            final streamResult = _shopFacade.dailyShopService.shopItemsStream;
            if (streamResult is Failure) {
              return Stream<List<DailyShopItem>>.error(
                'Failed to get shop items stream',
              );
            }
            return streamResult.getValue()!;
          });
        });

    await emit.forEach(
      shopStream,
      onData: (List<DailyShopItem> shopItems) {
        final visibleItems = shopItems.where((item) => !item.isDeleted).toList()
          ..sort((a, b) {
            // rarity desc, then name asc
            final rarityCompare = b.rarity.index.compareTo(a.rarity.index);
            if (rarityCompare != 0) {
              return rarityCompare;
            }
            return a.name.toLowerCase().compareTo(b.name.toLowerCase());
          });

        final items = visibleItems
            .map((item) => ShopItemViewData(item: item))
            .toList();

        final now = MockableDate.localNow();
        var nextRefresh = now.getStartOfDay().add(
          const Duration(hours: shopRefreshHour),
        );
        if (now.isAfter(nextRefresh)) {
          nextRefresh = nextRefresh.nextDay();
        }

        return state.copyWith(
          blocStatus: ShopBlocStatus.loaded,
          items: items,
          nextRefreshTime: nextRefresh,
        );
      },
      onError: (error, stackTrace) {
        _snackBarService.showSnackBar(
          message: 'Failed to load shop items. Please try again.',
          type: SnackBarType.error,
        );
        return state.copyWith(blocStatus: ShopBlocStatus.error);
      },
    );
  }

  Future<void> _onBuyItem({
    required String itemId,
    required String itemName,
    required int buyPrice,
    required Emitter<ShopBlocState> emit,
  }) async {
    if (state.inFlightItemIds.contains(itemId)) {
      return;
    }

    final updatedInFlight = <String>{...state.inFlightItemIds, itemId};
    emit(
      state.copyWith(
        inFlightItemIds: updatedInFlight,
        lastActionErrorItemId: null,
      ),
    );

    final result = await _shopFacade.buyShopItemUseCase.call(
      BuyShopItemDto(
        shopItemId: itemId,
        itemName: itemName,
        buyPrice: buyPrice,
      ),
    );

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Bought $itemName for $buyPrice gold.',
          type: SnackBarType.success,
        );
      case Failure(:final message):
        final isInsufficientGold = message == 'Insufficient gold';
        _snackBarService.showSnackBar(
          message: isInsufficientGold
              ? 'Not enough gold to buy this item.'
              : 'Failed to buy item. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: isInsufficientGold
              ? null
              : () {
                  add(
                    ShopBlocEvent.buyItem(
                      itemId: itemId,
                      itemName: itemName,
                      buyPrice: buyPrice,
                    ),
                  );
                },
        );
        emit(state.copyWith(lastActionErrorItemId: itemId));
    }

    final clearedInFlight = <String>{...state.inFlightItemIds}..remove(itemId);
    emit(state.copyWith(inFlightItemIds: clearedInFlight));
  }

  Future<void> _onRerollShop(Emitter<ShopBlocState> emit) async {
    if (state.isRerolling || state.inFlightItemIds.isNotEmpty) {
      return;
    }

    emit(state.copyWith(isRerolling: true));

    final result = await _shopFacade.rerollShopItemsUseCase.call(
      NoParams(),
    );

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Shop rerolled successfully.',
          type: SnackBarType.success,
        );
      case Failure(:final message):
        final isInsufficientGold = message == 'Insufficient gold';
        _snackBarService.showSnackBar(
          message: isInsufficientGold
              ? 'Not enough gold to reroll.'
              : 'Failed to reroll shop. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: isInsufficientGold
              ? null
              : () {
                  add(const ShopBlocEvent.rerollShop());
                },
        );
    }

    emit(state.copyWith(isRerolling: false));
  }

  // ticks once at every shop refresh hour boundary
  Stream<DateTime> _shopRefreshStream() async* {
    while (true) {
      final now = MockableDate.localNow();
      var nextRefresh = now.getStartOfDay().add(
        const Duration(hours: shopRefreshHour),
      );
      if (!now.isBefore(nextRefresh)) {
        nextRefresh = nextRefresh.nextDay();
      }
      final delay = nextRefresh.difference(now);
      await Future<void>.delayed(delay);
      yield MockableDate.localNow();
    }
  }
}
