import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/inventory/daily_shop_items_table.dart';

part 'daily_shop_items_dao.g.dart';

@DriftAccessor(tables: [DailyShopItemsTable])
@lazySingleton
class DailyShopItemsDao
    extends BaseDao<DailyShopItemsTable, DailyShopItemsTableData>
    with _$DailyShopItemsDaoMixin {
  DailyShopItemsDao(AppDatabase db) : super(db, db.dailyShopItemsTable);
}
