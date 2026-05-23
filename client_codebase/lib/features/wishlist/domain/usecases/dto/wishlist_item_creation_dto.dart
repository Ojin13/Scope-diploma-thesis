class WishlistItemCreationDto {
  WishlistItemCreationDto({
    required this.name,
    required this.silverPrice,
    this.description,
  });

  final String name;
  final String? description;
  final int silverPrice;
}
