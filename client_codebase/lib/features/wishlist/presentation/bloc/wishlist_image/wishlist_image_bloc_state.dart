part of 'wishlist_image_bloc.dart';

enum WishlistImageStatus { initial, loading, loaded, error }

@freezed
sealed class WishlistImageBlocState with _$WishlistImageBlocState {
  const factory WishlistImageBlocState({
    @Default(WishlistImageStatus.initial) WishlistImageStatus status,
    ImageData? data,
  }) = _WishlistImageBlocState;
}
