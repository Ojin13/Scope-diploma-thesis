part of 'wishlist_item_detail_bloc.dart';

enum WishlistItemDetailBlocStatus { loading, loaded, error }

@freezed
sealed class WishlistItemDetailBlocState with _$WishlistItemDetailBlocState {
  const factory WishlistItemDetailBlocState({
    @Default(WishlistItemDetailBlocStatus.loading)
    WishlistItemDetailBlocStatus blocStatus,
    WishlistItem? item,
    @Default(0) int currentSilver,
    @Default(false) bool isBuying,
  }) = _WishlistItemDetailBlocState;
}
