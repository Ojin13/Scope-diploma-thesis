import 'package:scope/features/checklist/domain/models/checklist_item.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/checklist/checklist_item_dto.dart';
import 'package:scope_core/services/current_user_service.dart';

class ChecklistItemMapper {
  static ChecklistItemDto toDto(ChecklistItem domain) {
    return ChecklistItemDto(
      id: domain.id,
      itemType: domain.itemType,
      isCompleted: domain.isCompleted,
      completedAtUtc: domain.completedAtUtc?.toUtc(),
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
      isDeleted: domain.isDeleted,
    );
  }

  static ChecklistItem fromDto(ChecklistItemDto dto) {
    return ChecklistItem(
      id: dto.id,
      itemType: dto.itemType,
      isCompleted: dto.isCompleted,
      completedAtUtc: dto.completedAtUtc?.toUtc(),
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
      isDeleted: dto.isDeleted,
    );
  }

  static Future<ChecklistItem> toDomain(
    ChecklistItemsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<ChecklistItemsTableData> toEntity(
    ChecklistItem domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }
}

extension ChecklistItemsTableDataX on ChecklistItemsTableData {
  ChecklistItem toDomain() {
    return ChecklistItem(
      id: id,
      itemType: itemType,
      isCompleted: isCompleted,
      completedAtUtc: completedAtUtc,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension ChecklistItemX on ChecklistItem {
  ChecklistItemsTableData toEntity({bool needsSync = true}) {
    return ChecklistItemsTableData(
      id: id,
      itemType: itemType,
      isCompleted: isCompleted,
      completedAtUtc: completedAtUtc,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      needsSync: needsSync,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
    );
  }
}
