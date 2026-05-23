part of 'shop_bloc.dart';

@freezed
sealed class ShopBlocEvent with _$ShopBlocEvent {
  const factory ShopBlocEvent.watchShopItems() = _WatchShopItems;
  const factory ShopBlocEvent.retryWatch() = _RetryWatch;
  const factory ShopBlocEvent.buyItem({
    required String itemId,
    required String itemName,
    required int buyPrice,
  }) = _BuyItem;
  const factory ShopBlocEvent.rerollShop() = _RerollShop;
}
