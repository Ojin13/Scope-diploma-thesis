import 'package:scope/features/shop/domain/models/daily_shop_item.dart';
import 'package:scope_core/scope_core.dart';

abstract class DailyShopItemRepository extends BaseRepository<DailyShopItem> {
  Future<int> hardDeleteOlderThan(DateTime cutoff);
}
