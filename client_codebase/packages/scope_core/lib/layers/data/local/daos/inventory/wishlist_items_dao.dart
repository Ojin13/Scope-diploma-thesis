import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/inventory/wishlist_items_table.dart';

part 'wishlist_items_dao.g.dart';

@DriftAccessor(tables: [WishlistItemsTable])
@lazySingleton
class WishlistItemsDao
    extends BaseDao<WishlistItemsTable, WishlistItemsTableData>
    with _$WishlistItemsDaoMixin {
  WishlistItemsDao(AppDatabase db) : super(db, db.wishlistItemsTable);
}
