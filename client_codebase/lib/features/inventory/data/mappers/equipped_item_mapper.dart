import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/inventory/equipped_item_dto.dart';
import 'package:scope_core/services/current_user_service.dart';

class EquippedItemMapper {
  static Future<EquippedItem> toDomain(
    EquippedItemsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<EquippedItemsTableData> toEntity(
    EquippedItem domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static EquippedItem fromDto(EquippedItemDto dto) {
    return dto.toDomain();
  }

  static EquippedItemDto toDto(EquippedItem domain) {
    return domain.toDto();
  }
}

extension EquippedItemsTableDataX on EquippedItemsTableData {
  EquippedItem toDomain() {
    return EquippedItem(
      id: id,
      slot: slot,
      itemInstance: ItemInstance.empty(itemInstanceId),
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension EquippedItemX on EquippedItem {
  EquippedItemsTableData toEntity({bool needsSync = true}) {
    return EquippedItemsTableData(
      id: id,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
      slot: slot,
      itemInstanceId: itemInstance.id,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      isDeleted: isDeleted,
      needsSync: needsSync,
    );
  }

  EquippedItemDto toDto() {
    return EquippedItemDto(
      id: id,
      slot: slot,
      itemInstanceId: itemInstance.id,
      createdAt: createdAt.toUtc(),
      updatedAt: updatedAtUtc.toUtc(),
      isDeleted: isDeleted,
    );
  }
}

extension EquippedItemDtoX on EquippedItemDto {
  EquippedItem toDomain() {
    return EquippedItem(
      id: id,
      slot: slot,
      itemInstance: ItemInstance.empty(itemInstanceId),
      isDeleted: isDeleted,
      createdAt: createdAt.toLocal(),
      updatedAtUtc: updatedAt.toUtc(),
    );
  }
}
