import 'package:scope/features/shop/data/mappers/daily_shop_item_mapper.dart';
import 'package:scope/features/shop/domain/models/daily_shop_item.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/inventory/daily_shop_items_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/inventory/daily_shop_items_table.dart';

class DailyShopItemSourceFactory {
  static String dataSourceKey = 'daily_shop_item';

  static LocalDbDataSource<DailyShopItem, DailyShopItemsTableData> createSource(
    DailyShopItemsDao dailyShopItemsDao,
  ) {
    return LocalDbDataSource<DailyShopItem, DailyShopItemsTableData>(
      localSourceDao:
          dailyShopItemsDao
              as BaseDao<DailyShopItemsTable, DailyShopItemsTableData>,
      toEntity: DailyShopItemMapper.toEntity,
      toDomain: DailyShopItemMapper.toDomain,
      decryptFunction: (value) async => value,
      encryptFunction: (value) async => value,
      entityName: 'daily_shop_item',
    );
  }
}
