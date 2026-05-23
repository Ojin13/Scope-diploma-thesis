import 'package:injectable/injectable.dart';
import 'package:scope/features/wishlist/domain/models/wishlist_item.dart';
import 'package:scope/features/wishlist/domain/repository/wishlist_item_repository.dart';
import 'package:scope/features/wishlist/domain/usecases/dto/wishlist_item_modification_dto.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class UpdateWishlistItemUseCase
    implements UseCase<WishlistItem, WishlistItemModificationDto> {
  UpdateWishlistItemUseCase(this._wishlistItemRepository);

  final WishlistItemRepository _wishlistItemRepository;

  @override
  Future<Result<WishlistItem>> call(WishlistItemModificationDto dto) async {
    LoggerService.logDebug(
      'UpdateWishlistItemUseCase: updating wishlist item itemId=${dto.itemId} '
      'updateName=${dto.name != null} '
      'updateDescription=${dto.description != null} '
      'updateSilverPrice=${dto.silverPrice != null}',
    );
    try {
      final getResult = await _wishlistItemRepository.getById(dto.itemId);
      WishlistItem existing;
      switch (getResult) {
        case Failure(:final message):
          return Failure(message);
        case Success(:final value):
          existing = value;
      }

      final updated = existing.copyWith(
        name: dto.name ?? existing.name,
        description: dto.description ?? existing.description,
        silverPrice: dto.silverPrice ?? existing.silverPrice,
      );

      final result = await _wishlistItemRepository.update(updated);
      switch (result) {
        case Failure(:final message):
          LoggerService.logError('Failed to update wishlist item', message);
          return Failure(message);
        case Success():
          return Success(updated);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to update wishlist item';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
