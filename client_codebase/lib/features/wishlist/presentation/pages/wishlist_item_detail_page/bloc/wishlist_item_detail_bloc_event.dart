part of 'wishlist_item_detail_bloc.dart';

@freezed
sealed class WishlistItemDetailBlocEvent with _$WishlistItemDetailBlocEvent {
  const factory WishlistItemDetailBlocEvent.watchItem(String itemId) =
      _WatchItem;
  const factory WishlistItemDetailBlocEvent.buyItem(String itemId) = _BuyItem;
}
