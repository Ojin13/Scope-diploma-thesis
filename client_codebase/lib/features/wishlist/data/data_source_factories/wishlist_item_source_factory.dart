import 'package:scope/features/wishlist/data/mappers/wishlist_item_mapper.dart';
import 'package:scope/features/wishlist/domain/models/wishlist_item.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/inventory/wishlist_items_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/inventory/wishlist_items_table.dart';

class WishlistItemSourceFactory {
  static String dataSourceKey = 'wishlist_item';

  static LocalDbDataSource<WishlistItem, WishlistItemsTableData> createSource(
    WishlistItemsDao wishlistItemsDao,
  ) {
    return LocalDbDataSource<WishlistItem, WishlistItemsTableData>(
      localSourceDao:
          wishlistItemsDao
              as BaseDao<WishlistItemsTable, WishlistItemsTableData>,
      toEntity: WishlistItemMapper.toEntity,
      toDomain: WishlistItemMapper.toDomain,
      decryptFunction: (value) async => value,
      encryptFunction: (value) async => value,
      entityName: 'wishlist_item',
    );
  }
}
