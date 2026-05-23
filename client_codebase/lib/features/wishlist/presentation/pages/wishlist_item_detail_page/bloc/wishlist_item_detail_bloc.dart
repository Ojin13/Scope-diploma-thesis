import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/wishlist/domain/models/wishlist_item.dart';
import 'package:scope/features/wishlist/domain/repository/wishlist_item_repository.dart';
import 'package:scope/features/wishlist/domain/services/wishlist_facade.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';

part 'wishlist_item_detail_bloc.freezed.dart';
part 'wishlist_item_detail_bloc_event.dart';
part 'wishlist_item_detail_bloc_state.dart';

@injectable
class WishlistItemDetailBloc
    extends Bloc<WishlistItemDetailBlocEvent, WishlistItemDetailBlocState> {
  WishlistItemDetailBloc(
    this._wishlistItemRepository,
    this._userRepository,
    this._wishlistFacade,
    this._snackBarService,
  ) : super(const WishlistItemDetailBlocState()) {
    on<WishlistItemDetailBlocEvent>(_onEvent);
  }

  final WishlistItemRepository _wishlistItemRepository;
  final UserRepository _userRepository;
  final WishlistFacade _wishlistFacade;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    WishlistItemDetailBlocEvent event,
    Emitter<WishlistItemDetailBlocState> emit,
  ) async {
    switch (event) {
      case _WatchItem(:final itemId):
        await _onWatchItem(itemId, emit);
      case _BuyItem(:final itemId):
        await _onBuyItem(itemId, emit);
    }
  }

  Future<void> _onWatchItem(
    String itemId,
    Emitter<WishlistItemDetailBlocState> emit,
  ) async {
    emit(state.copyWith(blocStatus: WishlistItemDetailBlocStatus.loading));

    final userResult = await _userRepository.getCurrentUser();
    final currentSilver = switch (userResult) {
      Success(:final value) => value?.silverAmount ?? 0,
      Failure() => 0,
    };

    final streamResult = _wishlistItemRepository.getStreamById(itemId);
    switch (streamResult) {
      case Failure():
        emit(state.copyWith(blocStatus: WishlistItemDetailBlocStatus.error));
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (WishlistItem? item) {
            if (item == null || item.isDeleted) {
              return state.copyWith(
                blocStatus: WishlistItemDetailBlocStatus.error,
              );
            }

            return state.copyWith(
              blocStatus: WishlistItemDetailBlocStatus.loaded,
              item: item,
              currentSilver: currentSilver,
            );
          },
          onError: (error, stackTrace) {
            return state.copyWith(
              blocStatus: WishlistItemDetailBlocStatus.error,
            );
          },
        );
    }
  }

  Future<void> _onBuyItem(
    String itemId,
    Emitter<WishlistItemDetailBlocState> emit,
  ) async {
    if (state.isBuying) return;

    emit(state.copyWith(isBuying: true));

    final result = await _wishlistFacade.buyWishlistItemUseCase(itemId);
    switch (result) {
      case Success(:final value):
        _snackBarService.showSnackBar(
          message: 'Purchased "${value.name}" for ${value.silverPrice} silver!',
          type: SnackBarType.success,
        );
      case Failure(:final message):
        final isInsufficientSilver = message == 'Insufficient silver';
        _snackBarService.showSnackBar(
          message: isInsufficientSilver
              ? 'Not enough silver to buy this item.'
              : 'Failed to buy wishlist item. Please try again.',
          type: SnackBarType.error,
        );
    }

    emit(state.copyWith(isBuying: false));
  }
}
