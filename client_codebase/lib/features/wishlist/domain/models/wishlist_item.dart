import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/inventory/wishlist_item_status.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'wishlist_item.freezed.dart';

@freezed
abstract class WishlistItem with _$WishlistItem implements BaseModel {
  factory WishlistItem({
    required String id,
    required String name,
    required int silverPrice,
    required WishlistItemStatus status,
    required bool isDeleted,
    String? imageFilename,
    String? description,
    DateTime? purchasedAt,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _WishlistItem;

  WishlistItem._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;
}
