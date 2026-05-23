import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/wishlist/domain/models/wishlist_item.dart';
import 'package:scope/features/wishlist/domain/services/wishlist_facade.dart';
import 'package:scope/features/wishlist/domain/usecases/dto/upload_wishlist_item_image_dto.dart';
import 'package:scope/features/wishlist/domain/usecases/dto/wishlist_item_creation_dto.dart';
import 'package:scope/features/wishlist/domain/usecases/dto/wishlist_item_modification_dto.dart';
import 'package:scope_core/scope_core.dart';

part 'wishlist_item_modification_bloc.freezed.dart';
part 'wishlist_item_modification_bloc_event.dart';
part 'wishlist_item_modification_bloc_state.dart';

@injectable
class WishlistItemModificationBloc
    extends
        Bloc<
          WishlistItemModificationBlocEvent,
          WishlistItemModificationBlocState
        > {
  WishlistItemModificationBloc(this._wishlistFacade, this._snackBarService)
    : super(const WishlistItemModificationBlocState()) {
    on<WishlistItemModificationBlocEvent>(_onEvent);
  }

  final WishlistFacade _wishlistFacade;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    WishlistItemModificationBlocEvent event,
    Emitter<WishlistItemModificationBlocState> emit,
  ) async {
    switch (event) {
      case _LoadItem(:final itemId):
        await _onLoadItem(itemId, emit);
      case _SaveItem(
        :final creationDto,
        :final modificationDto,
        :final imageData,
        :final contentType,
      ):
        await _onSaveItem(
          creationDto,
          modificationDto,
          imageData,
          contentType,
          emit,
        );
      case _DeleteItem(:final itemId):
        await _onDeleteItem(itemId, emit);
    }
  }

  Future<void> _onLoadItem(
    String? itemId,
    Emitter<WishlistItemModificationBlocState> emit,
  ) async {
    if (itemId == null) {
      emit(
        state.copyWith(blocStatus: WishlistItemModificationBlocStatus.loaded),
      );
      return;
    }

    emit(
      state.copyWith(
        blocStatus: WishlistItemModificationBlocStatus.loading,
      ),
    );

    final result = await _wishlistFacade.getWishlistItemsStreamUseCase(
      NoParams(),
    );
    switch (result) {
      case Failure():
        emit(
          state.copyWith(
            blocStatus: WishlistItemModificationBlocStatus.error,
          ),
        );
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (List<WishlistItem> items) {
            final item = items
                .where((item) => item.id == itemId && !item.isDeleted)
                .firstOrNull;
            return state.copyWith(
              blocStatus: WishlistItemModificationBlocStatus.loaded,
              existingItem: item,
            );
          },
          onError: (error, stackTrace) {
            return state.copyWith(
              blocStatus: WishlistItemModificationBlocStatus.error,
            );
          },
        );
    }
  }

  Future<void> _onSaveItem(
    WishlistItemCreationDto? creationDto,
    WishlistItemModificationDto? modificationDto,
    Uint8List? imageData,
    String? contentType,
    Emitter<WishlistItemModificationBlocState> emit,
  ) async {
    emit(state.copyWith(isSaving: true, saveCompleted: false));

    String? itemId;
    if (creationDto != null) {
      final result = await _wishlistFacade.createWishlistItemUseCase(
        creationDto,
      );
      switch (result) {
        case Success(:final value):
          itemId = value.id;
        case Failure():
          _snackBarService.showSnackBar(
            message: 'Failed to create wishlist item. Please try again.',
            type: SnackBarType.error,
          );
          emit(state.copyWith(isSaving: false));
          return;
      }
    } else if (modificationDto != null) {
      itemId = modificationDto.itemId;
      final result = await _wishlistFacade.updateWishlistItemUseCase(
        modificationDto,
      );
      if (result is Failure) {
        _snackBarService.showSnackBar(
          message: 'Failed to update wishlist item. Please try again.',
          type: SnackBarType.error,
        );
        emit(state.copyWith(isSaving: false));
        return;
      }
    } else {
      emit(state.copyWith(isSaving: false));
      return;
    }

    if (imageData != null && contentType != null) {
      final uploadResult = await _wishlistFacade.uploadWishlistItemImageUseCase(
        UploadWishlistItemImageDto(
          wishlistItemId: itemId,
          imageData: imageData,
          contentType: contentType,
        ),
      );
      if (uploadResult is Failure) {
        _snackBarService.showSnackBar(
          message:
              'Item saved, but image upload failed. You can retry from the '
              'edit page.',
          type: SnackBarType.error,
        );
        // still mark the save completed so the page can pop
      }
    }

    _snackBarService.showSnackBar(
      message: creationDto != null
          ? 'Wishlist item created.'
          : 'Wishlist item updated.',
      type: SnackBarType.success,
    );
    emit(state.copyWith(isSaving: false, saveCompleted: true));
  }

  Future<void> _onDeleteItem(
    String itemId,
    Emitter<WishlistItemModificationBlocState> emit,
  ) async {
    final result = await _wishlistFacade.deleteWishlistItemUseCase(itemId);
    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Wishlist item deleted.',
          type: SnackBarType.success,
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to delete wishlist item. Please try again.',
          type: SnackBarType.error,
        );
    }
  }
}
