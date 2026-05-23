import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/inventory/inventory_entries_table.dart';

part 'inventory_dao.g.dart';

@DriftAccessor(tables: [InventoryEntriesTable])
@lazySingleton
class InventoryDao
    extends BaseDao<InventoryEntriesTable, InventoryEntriesTableData>
    with _$InventoryDaoMixin {
  InventoryDao(AppDatabase db) : super(db, db.inventoryEntriesTable);

  Future<InventoryEntriesTableData?> getByUserAndItemIdSync({
    required String userId,
    required String itemId,
  }) async {
    final query = select(inventoryEntriesTable)
      ..where(
        (t) =>
            t.userId.equals(userId) &
            t.itemId.equals(itemId) &
            t.isDeleted.equals(false),
      );
    return query.getSingleOrNull();
  }

  Future<InventoryEntriesTableData?> getByUserAndItemIdIncludingDeletedSync({
    required String userId,
    required String itemId,
  }) async {
    final query = select(inventoryEntriesTable)
      ..where((t) => t.userId.equals(userId) & t.itemId.equals(itemId));
    return query.getSingleOrNull();
  }
}
