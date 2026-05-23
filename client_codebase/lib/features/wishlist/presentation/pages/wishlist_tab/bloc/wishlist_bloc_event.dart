part of 'wishlist_bloc.dart';

@freezed
sealed class WishlistBlocEvent with _$WishlistBlocEvent {
  const factory WishlistBlocEvent.watchItems() = _WatchItems;
  const factory WishlistBlocEvent.buyItem(String itemId) = _BuyItem;
}
