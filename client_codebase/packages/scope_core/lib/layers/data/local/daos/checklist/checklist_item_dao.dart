import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/checklist/checklist_item_type.dart';
import 'package:scope_core/layers/data/local/tables/checklist/checklist_items_table.dart';

part 'checklist_item_dao.g.dart';

@DriftAccessor(tables: [ChecklistItemsTable])
@lazySingleton
class ChecklistItemDao
    extends BaseDao<ChecklistItemsTable, ChecklistItemsTableData>
    with _$ChecklistItemDaoMixin {
  ChecklistItemDao(AppDatabase db) : super(db, db.checklistItemsTable);

  Future<ChecklistItemsTableData?> getByItemTypeSync(
    ChecklistItemType type,
  ) async {
    final query = select(checklistItemsTable)
      ..where(
        (t) => t.itemType.equalsValue(type) & t.isDeleted.equals(false),
      );
    return query.getSingleOrNull();
  }
}
