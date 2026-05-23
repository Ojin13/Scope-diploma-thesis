import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_instances_table.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

class EquippedItemsTable extends BaseTable {
  TextColumn get userId =>
      text().references(UsersTable, #id, initiallyDeferred: true)();
  TextColumn get slot => textEnum<EquipmentSlot>()();
  TextColumn get itemInstanceId =>
      text().references(ItemInstancesTable, #id, initiallyDeferred: true)();
}
