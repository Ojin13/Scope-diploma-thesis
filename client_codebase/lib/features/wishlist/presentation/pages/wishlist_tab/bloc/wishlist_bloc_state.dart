part of 'wishlist_bloc.dart';

enum WishlistBlocStatus { loading, loaded, error }

@freezed
sealed class WishlistBlocState with _$WishlistBlocState {
  const factory WishlistBlocState({
    @Default(WishlistBlocStatus.loading) WishlistBlocStatus blocStatus,
    @Default([]) List<WishlistItem> items,
  }) = _WishlistBlocState;
}
