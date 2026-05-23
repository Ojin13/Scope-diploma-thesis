import 'package:injectable/injectable.dart';
import 'package:scope/features/wishlist/data/data_source_factories/wishlist_item_source_factory.dart';
import 'package:scope/features/wishlist/domain/models/wishlist_item.dart';
import 'package:scope/features/wishlist/domain/repository/wishlist_item_repository.dart';
import 'package:scope_core/layers/data/local/daos/inventory/wishlist_items_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';

@LazySingleton(as: WishlistItemRepository)
class WishlistItemRepositoryImpl
    extends MultiSourceRepository<WishlistItem, WishlistItemsTableData>
    implements WishlistItemRepository {
  WishlistItemRepositoryImpl(WishlistItemsDao wishlistItemsDao)
    : super(
        localDbDataSource: WishlistItemSourceFactory.createSource(
          wishlistItemsDao,
        ),
      );
}
