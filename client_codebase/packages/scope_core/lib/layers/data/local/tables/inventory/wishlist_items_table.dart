import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/inventory/wishlist_item_status.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

class WishlistItemsTable extends BaseTable {
  TextColumn get userId =>
      text().references(UsersTable, #id, initiallyDeferred: true)();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  TextColumn get imageFilename => text().nullable()();
  IntColumn get silverPrice => integer()();
  TextColumn get status =>
      textEnum<WishlistItemStatus>().withDefault(const Constant('active'))();
  DateTimeColumn get purchasedAt => dateTime().nullable()();
}
