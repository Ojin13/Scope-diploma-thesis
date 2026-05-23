class WishlistItemModificationDto {
  WishlistItemModificationDto({
    required this.itemId,
    this.name,
    this.description,
    this.silverPrice,
  });

  final String itemId;
  final String? name;
  final String? description;
  final int? silverPrice;
}
