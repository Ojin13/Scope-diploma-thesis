import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart';
import 'package:scope/features/wishlist/domain/models/wishlist_item.dart';
import 'package:scope/features/wishlist/domain/repository/wishlist_item_repository.dart';
import 'package:scope/features/wishlist/domain/usecases/dto/wishlist_item_creation_dto.dart';
import 'package:scope_core/layers/data/local/tables/inventory/wishlist_item_status.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class CreateWishlistItemUseCase
    implements UseCase<WishlistItem, WishlistItemCreationDto> {
  CreateWishlistItemUseCase(
    this._wishlistItemRepository,
    this._completeChecklistItemUseCase,
  );

  final WishlistItemRepository _wishlistItemRepository;
  final CompleteChecklistItemUseCase _completeChecklistItemUseCase;

  @override
  Future<Result<WishlistItem>> call(WishlistItemCreationDto dto) async {
    LoggerService.logDebug(
      'CreateWishlistItemUseCase: creating wishlist item '
      'silverPrice=${dto.silverPrice} hasDescription=${dto.description != null}',
    );
    try {
      final item = WishlistItem(
        id: createUuid(),
        name: dto.name,
        silverPrice: dto.silverPrice,
        status: WishlistItemStatus.active,
        isDeleted: false,
        description: dto.description,
      );

      final result = await _wishlistItemRepository.create(item);
      switch (result) {
        case Failure(:final message):
          LoggerService.logError('Failed to create wishlist item', message);
          return Failure(message);
        case Success():
          unawaited(
            _completeChecklistItemUseCase(ChecklistItemType.addWishlistItem),
          );
          return Success(item);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to create wishlist item';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
