part of 'wishlist_item_modification_bloc.dart';

enum WishlistItemModificationBlocStatus { initial, loading, loaded, error }

@freezed
sealed class WishlistItemModificationBlocState
    with _$WishlistItemModificationBlocState {
  const factory WishlistItemModificationBlocState({
    @Default(WishlistItemModificationBlocStatus.initial)
    WishlistItemModificationBlocStatus blocStatus,
    WishlistItem? existingItem,
    @Default(false) bool isSaving,
    @Default(false) bool saveCompleted,
  }) = _WishlistItemModificationBlocState;
}
