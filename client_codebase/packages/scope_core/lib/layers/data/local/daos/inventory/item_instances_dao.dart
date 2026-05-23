import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_instances_table.dart';

part 'item_instances_dao.g.dart';

@DriftAccessor(tables: [ItemInstancesTable])
@lazySingleton
class ItemInstancesDao
    extends BaseDao<ItemInstancesTable, ItemInstancesTableData>
    with _$ItemInstancesDaoMixin {
  ItemInstancesDao(AppDatabase db) : super(db, db.itemInstancesTable);
}
