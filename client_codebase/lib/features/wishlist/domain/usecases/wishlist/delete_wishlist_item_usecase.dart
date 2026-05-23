import 'package:injectable/injectable.dart';
import 'package:scope/features/wishlist/domain/repository/wishlist_item_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class DeleteWishlistItemUseCase implements UseCase<int, String> {
  DeleteWishlistItemUseCase(this._wishlistItemRepository);

  final WishlistItemRepository _wishlistItemRepository;

  @override
  Future<Result<int>> call(String itemId) async {
    LoggerService.logDebug(
      'DeleteWishlistItemUseCase: deleting wishlist item itemId=$itemId',
    );
    try {
      return _wishlistItemRepository.delete(itemId);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete wishlist item';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
