import 'package:injectable/injectable.dart';
import 'package:scope/features/wishlist/domain/models/wishlist_item.dart';
import 'package:scope/features/wishlist/domain/repository/wishlist_item_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetWishlistItemsStreamUseCase
    implements UseCase<Stream<List<WishlistItem>>, NoParams> {
  GetWishlistItemsStreamUseCase(this._wishlistItemRepository);

  final WishlistItemRepository _wishlistItemRepository;

  @override
  Future<Result<Stream<List<WishlistItem>>>> call(NoParams params) async {
    try {
      return _wishlistItemRepository.getStream();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch wishlist items';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
