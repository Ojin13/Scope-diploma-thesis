import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipped_items_table.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'equipped_item_dao.g.dart';

@DriftAccessor(tables: [EquippedItemsTable])
@lazySingleton
class EquippedItemDao
    extends BaseDao<EquippedItemsTable, EquippedItemsTableData>
    with _$EquippedItemDaoMixin {
  EquippedItemDao(AppDatabase db) : super(db, db.equippedItemsTable);

  Future<EquippedItemsTableData?> getByUserAndSlotSync({
    required String userId,
    required String slot,
  }) async {
    final query = select(equippedItemsTable)
      ..where(
        (t) =>
            t.userId.equals(userId) &
            t.slot.equals(slot) &
            t.isDeleted.equals(false),
      );
    return query.getSingleOrNull();
  }

  Future<List<EquippedItemsTableData>> getAllByUserSync(String userId) async {
    final query = select(equippedItemsTable)
      ..where(
        (t) => t.userId.equals(userId) & t.isDeleted.equals(false),
      );
    return query.get();
  }

  Stream<List<EquippedItemsTableData>> getAllByUserStream(String userId) {
    final query = select(equippedItemsTable)
      ..where(
        (t) => t.userId.equals(userId) & t.isDeleted.equals(false),
      );
    return query.watch();
  }

  Future<void> softDeleteByItemInstanceId(String itemInstanceId) async {
    await (update(equippedItemsTable)
          ..where((t) => t.itemInstanceId.equals(itemInstanceId))
          ..where((t) => t.isDeleted.equals(false)))
        .write(
          RawValuesInsertable<EquippedItemsTableData>({
            BaseTable.isDeletedColumnKey: const Variable(true),
            BaseTable.needsSyncColumnKey: const Variable(true),
            BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
          }),
        );
  }
}
