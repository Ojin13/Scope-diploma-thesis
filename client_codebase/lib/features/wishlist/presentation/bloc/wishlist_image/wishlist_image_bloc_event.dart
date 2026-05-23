part of 'wishlist_image_bloc.dart';

@freezed
sealed class WishlistImageBlocEvent with _$WishlistImageBlocEvent {
  const factory WishlistImageBlocEvent.loadImage({
    required String itemId,
    required String filename,
  }) = _LoadImageEvent;
}
