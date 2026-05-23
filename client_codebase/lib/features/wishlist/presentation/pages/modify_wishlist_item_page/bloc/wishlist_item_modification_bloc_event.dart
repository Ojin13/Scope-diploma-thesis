part of 'wishlist_item_modification_bloc.dart';

@freezed
sealed class WishlistItemModificationBlocEvent
    with _$WishlistItemModificationBlocEvent {
  const factory WishlistItemModificationBlocEvent.loadItem({
    String? itemId,
  }) = _LoadItem;

  // pass exactly one of creationDto or modificationDto
  const factory WishlistItemModificationBlocEvent.saveItem({
    WishlistItemCreationDto? creationDto,
    WishlistItemModificationDto? modificationDto,
    Uint8List? imageData,
    String? contentType,
  }) = _SaveItem;

  const factory WishlistItemModificationBlocEvent.deleteItem(String itemId) =
      _DeleteItem;
}
