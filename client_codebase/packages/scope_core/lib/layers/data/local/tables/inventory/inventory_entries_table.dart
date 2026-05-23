import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_instances_table.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

class InventoryEntriesTable extends BaseTable {
  TextColumn get itemId =>
      text().references(ItemInstancesTable, #id, initiallyDeferred: true)();
  TextColumn get userId =>
      text().references(UsersTable, #id, initiallyDeferred: true)();

  @override
  List<Set<Column>> get uniqueKeys => [
    {userId, itemId},
  ];
}
