class SellItemDto {
  const SellItemDto({
    required this.itemId,
    required this.itemName,
    required this.sellPrice,
  });

  final String itemId;
  final String itemName;
  final int sellPrice;
}
