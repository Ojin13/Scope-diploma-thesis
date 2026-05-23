import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/inventory/wishlist_item_status.dart';

part 'wishlist_item_dto.freezed.dart';
part 'wishlist_item_dto.g.dart';

@freezed
abstract class WishlistItemDto with _$WishlistItemDto {
  const factory WishlistItemDto({
    required String id,
    required String name,
    required int silverPrice,
    required WishlistItemStatus status,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    String? imageFilename,
    String? description,
    DateTime? purchasedAt,
  }) = _WishlistItemDto;

  factory WishlistItemDto.fromJson(Map<String, Object?> json) =>
      _$WishlistItemDtoFromJson(json);
}
