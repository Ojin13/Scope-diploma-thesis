import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/wishlist/domain/models/wishlist_item.dart';
import 'package:scope/features/wishlist/domain/services/wishlist_facade.dart';
import 'package:scope_core/layers/data/local/tables/inventory/wishlist_item_status.dart';
import 'package:scope_core/scope_core.dart';

part 'wishlist_bloc.freezed.dart';
part 'wishlist_bloc_event.dart';
part 'wishlist_bloc_state.dart';

@injectable
class WishlistBloc extends Bloc<WishlistBlocEvent, WishlistBlocState> {
  WishlistBloc(this._wishlistFacade, this._snackBarService)
    : super(const WishlistBlocState()) {
    on<WishlistBlocEvent>(_onEvent);
  }

  final WishlistFacade _wishlistFacade;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    WishlistBlocEvent event,
    Emitter<WishlistBlocState> emit,
  ) async {
    switch (event) {
      case _WatchItems():
        await _onWatchItems(emit);
      case _BuyItem(:final itemId):
        await _onBuyItem(itemId, emit);
    }
  }

  Future<void> _onWatchItems(Emitter<WishlistBlocState> emit) async {
    emit(state.copyWith(blocStatus: WishlistBlocStatus.loading));

    final streamResult = await _wishlistFacade.getWishlistItemsStreamUseCase(
      NoParams(),
    );
    switch (streamResult) {
      case Failure():
        emit(state.copyWith(blocStatus: WishlistBlocStatus.error));
        return;
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (List<WishlistItem> items) {
            final visibleItems = items.where((item) => !item.isDeleted).toList()
              // active first by createdAt desc, purchased last
              ..sort((a, b) {
                if (a.status != b.status) {
                  return a.status == WishlistItemStatus.active ? -1 : 1;
                }
                if (a.status == WishlistItemStatus.purchased) {
                  final aPurchased = a.purchasedAt ?? a.createdAt;
                  final bPurchased = b.purchasedAt ?? b.createdAt;
                  return bPurchased.compareTo(aPurchased);
                }
                return b.createdAt.compareTo(a.createdAt);
              });

            return state.copyWith(
              blocStatus: WishlistBlocStatus.loaded,
              items: visibleItems,
            );
          },
          onError: (error, stackTrace) {
            return state.copyWith(blocStatus: WishlistBlocStatus.error);
          },
        );
    }
  }

  Future<void> _onBuyItem(
    String itemId,
    Emitter<WishlistBlocState> emit,
  ) async {
    final result = await _wishlistFacade.buyWishlistItemUseCase(itemId);

    switch (result) {
      case Success(:final value):
        _snackBarService.showSnackBar(
          message: 'Purchased ${value.name}!',
          type: SnackBarType.success,
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to purchase item. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(WishlistBlocEvent.buyItem(itemId));
          },
        );
    }
  }
}
