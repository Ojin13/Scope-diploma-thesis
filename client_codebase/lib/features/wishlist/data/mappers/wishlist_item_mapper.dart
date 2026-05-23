import 'package:scope/features/wishlist/domain/models/wishlist_item.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/inventory/wishlist_item_dto.dart';
import 'package:scope_core/services/current_user_service.dart';

class WishlistItemMapper {
  static Future<WishlistItem> toDomain(
    WishlistItemsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<WishlistItemsTableData> toEntity(
    WishlistItem domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static WishlistItemDto toDto(WishlistItem domain) {
    return WishlistItemDto(
      id: domain.id,
      name: domain.name,
      description: domain.description,
      imageFilename: domain.imageFilename,
      silverPrice: domain.silverPrice,
      status: domain.status,
      purchasedAt: domain.purchasedAt?.toUtc(),
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
      isDeleted: domain.isDeleted,
    );
  }

  static WishlistItem fromDto(WishlistItemDto dto) {
    return WishlistItem(
      id: dto.id,
      name: dto.name,
      description: dto.description,
      imageFilename: dto.imageFilename,
      silverPrice: dto.silverPrice,
      status: dto.status,
      purchasedAt: dto.purchasedAt?.toLocal(),
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
      isDeleted: dto.isDeleted,
    );
  }
}

extension WishlistItemsTableDataX on WishlistItemsTableData {
  WishlistItem toDomain() {
    return WishlistItem(
      id: id,
      name: name,
      description: description,
      imageFilename: imageFilename,
      silverPrice: silverPrice,
      status: status,
      purchasedAt: purchasedAt,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension WishlistItemX on WishlistItem {
  WishlistItemsTableData toEntity({bool needsSync = true}) {
    return WishlistItemsTableData(
      id: id,
      name: name,
      description: description,
      imageFilename: imageFilename,
      silverPrice: silverPrice,
      status: status,
      purchasedAt: purchasedAt,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      isDeleted: isDeleted,
      needsSync: needsSync,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
    );
  }
}
