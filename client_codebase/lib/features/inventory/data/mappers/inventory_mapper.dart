import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/inventory/inventory_entry_dto.dart';
import 'package:scope_core/services/current_user_service.dart';

class InventoryMapper {
  static Future<InventoryEntry> toDomain(
    InventoryEntriesTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<InventoryEntriesTableData> toEntity(
    InventoryEntry domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static InventoryEntryDto toDto(InventoryEntry domain) {
    return InventoryEntryDto(
      id: domain.id,
      itemId: domain.itemId,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
      isDeleted: domain.isDeleted,
    );
  }

  static InventoryEntry fromDto(InventoryEntryDto dto) {
    return InventoryEntry(
      id: dto.id,
      itemId: dto.itemId,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }
}

extension InventoryEntriesTableDataX on InventoryEntriesTableData {
  InventoryEntry toDomain() {
    return InventoryEntry(
      id: id,
      itemId: itemId,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension InventoryEntryX on InventoryEntry {
  InventoryEntriesTableData toEntity({bool needsSync = true}) {
    return InventoryEntriesTableData(
      id: id,
      itemId: itemId,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      isDeleted: isDeleted,
      needsSync: needsSync,
    );
  }
}
