import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

class ItemInstancesTable extends BaseTable {
  TextColumn get userId =>
      text().references(UsersTable, #id, initiallyDeferred: true)();
  TextColumn get name => text()();
  TextColumn get description => text()();
  TextColumn get imagePath => text()();
  TextColumn get imageUrl => text().nullable()();
  TextColumn get itemType => textEnum<ItemType>()();
  TextColumn get baseStats => text()();
  TextColumn get bonusStats => text()();
  IntColumn get itemLevel => integer()();
  TextColumn get rarity => textEnum<ItemRarity>()();
  IntColumn get buyPrice => integer().withDefault(const Constant(0))();
}
