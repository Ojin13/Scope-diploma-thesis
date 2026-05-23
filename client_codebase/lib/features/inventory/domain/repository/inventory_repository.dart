import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope_core/scope_core.dart';

abstract class InventoryRepository extends BaseRepository<InventoryEntry> {
  Future<Result<InventoryEntry?>> getByItemIdForCurrentUser(
    String itemId, {
    bool includeDeleted = false,
  });
}
