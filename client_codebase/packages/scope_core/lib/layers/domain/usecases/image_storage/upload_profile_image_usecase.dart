import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/image_storage/image_storage_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/layers/domain/usecases/image_storage/dto/upload_profile_image_dto.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/api_error_code.dart';
import 'package:scope_core/utils/result.dart';

// Two-phase commit: get signed URL, upload, then confirm with backend.
// Returns the filename to store for later download.
@injectable
class UploadProfileImageUseCase
    implements UseCase<String, UploadProfileImageDto> {
  UploadProfileImageUseCase(
    this._imageStorageRepository,
    this._remoteDataSource,
    this._authRepository,
  );
  final ImageStorageRepository _imageStorageRepository;
  final RemoteDbDataSource _remoteDataSource;
  final AuthRepository _authRepository;

  @override
  Future<Result<String>> call(UploadProfileImageDto params) async {
    LoggerService.logDebug(
      'UploadProfileImageUseCase: uploading profile image '
      'contentType=${params.contentType} bytes=${params.imageData.length}',
    );
    if (_authRepository.isCurrentUserAnonymous()) {
      return const Failure('Uploading profile image requires an account');
    }

    try {
      final uploadUrlResult = await _imageStorageRepository
          .getProfilePictureUploadUrl(params.contentType);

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
                // Phase 2 of the two-phase commit. Backend updates the
                // user's ProfilePictureFilename and deletes the previous
                // profile picture from GCS.
                final confirmResult = await _remoteDataSource
                    .confirmProfilePictureUpload(value.filename);

                switch (confirmResult) {
                  case Failure(:final message):
                    return Failure(
                      'Upload succeeded but confirmation failed: $message',
                    );
                  case Success():
                    return Success(value.filename);
                }
            }
          }
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to upload profile image';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }
}
