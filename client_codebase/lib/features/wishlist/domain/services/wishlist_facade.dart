import 'package:injectable/injectable.dart';
import 'package:scope/features/wishlist/domain/usecases/wishlist/buy_wishlist_item_usecase.dart';
import 'package:scope/features/wishlist/domain/usecases/wishlist/create_wishlist_item_usecase.dart';
import 'package:scope/features/wishlist/domain/usecases/wishlist/delete_wishlist_item_usecase.dart';
import 'package:scope/features/wishlist/domain/usecases/wishlist/get_wishlist_items_stream_usecase.dart';
import 'package:scope/features/wishlist/domain/usecases/wishlist/update_wishlist_item_usecase.dart';
import 'package:scope/features/wishlist/domain/usecases/wishlist/upload_wishlist_item_image_usecase.dart';

@injectable
class WishlistFacade {
  WishlistFacade(
    this.createWishlistItemUseCase,
    this.updateWishlistItemUseCase,
    this.deleteWishlistItemUseCase,
    this.buyWishlistItemUseCase,
    this.getWishlistItemsStreamUseCase,
    this.uploadWishlistItemImageUseCase,
  );

  final CreateWishlistItemUseCase createWishlistItemUseCase;
  final UpdateWishlistItemUseCase updateWishlistItemUseCase;
  final DeleteWishlistItemUseCase deleteWishlistItemUseCase;
  final BuyWishlistItemUseCase buyWishlistItemUseCase;
  final GetWishlistItemsStreamUseCase getWishlistItemsStreamUseCase;
  final UploadWishlistItemImageUseCase uploadWishlistItemImageUseCase;
}
