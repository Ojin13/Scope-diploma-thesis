import 'package:injectable/injectable.dart';
import 'package:scope/features/shop/domain/services/daily_shop_service.dart';
import 'package:scope/features/shop/domain/usecases/crud/buy_shop_item_usecase.dart';
import 'package:scope/features/shop/domain/usecases/crud/reroll_shop_items_usecase.dart';

@injectable
class ShopFacade {
  ShopFacade(
    this.dailyShopService,
    this.buyShopItemUseCase,
    this.rerollShopItemsUseCase,
  );

  final DailyShopService dailyShopService;
  final BuyShopItemUseCase buyShopItemUseCase;
  final RerollShopItemsUseCase rerollShopItemsUseCase;
}
