import 'package:injectable/injectable.dart';
import 'package:scope/features/shop/data/data_source_factories/daily_shop_item_source_factory.dart';
import 'package:scope/features/shop/domain/models/daily_shop_item.dart';
import 'package:scope/features/shop/domain/repository/daily_shop_item_repository.dart';
import 'package:scope_core/layers/data/local/daos/inventory/daily_shop_items_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';

@LazySingleton(as: DailyShopItemRepository)
class DailyShopItemRepositoryImpl
    extends MultiSourceRepository<DailyShopItem, DailyShopItemsTableData>
    implements DailyShopItemRepository {
  DailyShopItemRepositoryImpl(DailyShopItemsDao dailyShopItemsDao)
    : _dao = dailyShopItemsDao,
      super(
        localDbDataSource: DailyShopItemSourceFactory.createSource(
          dailyShopItemsDao,
        ),
      );

  final DailyShopItemsDao _dao;

  @override
  Future<int> hardDeleteOlderThan(DateTime cutoff) =>
      _dao.hardDeleteOlderThan(cutoff);
}
