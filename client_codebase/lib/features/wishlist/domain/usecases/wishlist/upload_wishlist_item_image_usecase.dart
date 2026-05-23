import 'package:injectable/injectable.dart';
import 'package:scope/features/wishlist/domain/repository/wishlist_item_repository.dart';
import 'package:scope/features/wishlist/domain/usecases/dto/upload_wishlist_item_image_dto.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/image_storage/image_storage_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/api_error_code.dart';
import 'package:scope_core/utils/result.dart';

// Two-phase commit: upload to signed URL, then confirm with backend.
@injectable
class UploadWishlistItemImageUseCase
    implements UseCase<String, UploadWishlistItemImageDto> {
  UploadWishlistItemImageUseCase(
    this._imageStorageRepository,
    this._remoteDataSource,
    this._authRepository,
    this._wishlistItemRepository,
  );
  final ImageStorageRepository _imageStorageRepository;
  final RemoteDbDataSource _remoteDataSource;
  final AuthRepository _authRepository;
  final WishlistItemRepository _wishlistItemRepository;

  @override
  Future<Result<String>> call(UploadWishlistItemImageDto params) async {
    LoggerService.logDebug(
      'UploadWishlistItemImageUseCase: uploading image '
      'wishlistItemId=${params.wishlistItemId} '
      'contentType=${params.contentType} '
      'imageBytes=${params.imageData.length}',
    );
    if (_authRepository.isCurrentUserAnonymous()) {
      return const Failure(
        'Uploading wishlist item image requires an account',
      );
    }

    try {
      final uploadUrlResult = await _imageStorageRepository
          .getWishlistItemImageUploadUrl(
            params.wishlistItemId,
            params.contentType,
          );

      switch (uploadUrlResult) {
        case Failure(:final message):
          return Failure(message);
        case Success(:final value):
          {
            if (params.imageData.length > value.maxFileSizeBytes) {
              return const Failure(
                'Image size exceeds maximum allowed (5MB)',
                errorCode: ApiErrorCode.fileTooLarge,
              );
            }

            final uploadResult = await _imageStorageRepository.uploadImage(
              value.signedUrl,
              params.imageData,
              params.contentType,
            );

            switch (uploadResult) {
              case Failure(:final message):
                return Failure(message);
              case Success():
                // Phase 2: backend updates imageFilename and deletes the old blob.
                final confirmResult = await _remoteDataSource
                    .confirmWishlistItemImageUpload(
                      params.wishlistItemId,
                      value.filename,
                    );

                switch (confirmResult) {
                  case Failure(:final message):
                    return Failure(
                      'Upload succeeded but confirmation failed: $message',
                    );
                  case Success():
                    // Mirror the filename locally so the reactive stream emits right away.
                    final localResult = await _wishlistItemRepository.getById(
                      params.wishlistItemId,
                    );
                    switch (localResult) {
                      case Success(value: final localItem):
                        await _wishlistItemRepository.update(
                          localItem.copyWith(imageFilename: value.filename),
                        );
                      case Failure(:final message):
                        LoggerService.logError(
                          'Wishlist image uploaded but local row not found',
                          message,
                        );
                    }

                    return Success(value.filename);
                }
            }
          }
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to upload wishlist item image';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }
}
