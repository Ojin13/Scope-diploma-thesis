class BuyShopItemDto {
  const BuyShopItemDto({
    required this.shopItemId,
    required this.itemName,
    required this.buyPrice,
  });

  final String shopItemId;
  final String itemName;
  final int buyPrice;
}
