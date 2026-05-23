import 'dart:typed_data';

import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/repository/premade_habit_repository.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/repository/image_storage/image_storage_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// two-phase upload, signed URL then confirm
// backend removes the old banner during confirm
@injectable
class UpdateHabitBannerUseCase implements UseCase<void, UpdateHabitBannerDto> {
  UpdateHabitBannerUseCase(
    this._imageStorageRepository,
    this._remoteDbDataSource,
    this._premadeHabitRepository,
  );
  final ImageStorageRepository _imageStorageRepository;
  final RemoteDbDataSource _remoteDbDataSource;
  final PremadeHabitRepository _premadeHabitRepository;

  @override
  Future<Result<void>> call(UpdateHabitBannerDto dto) async {
    try {
      LoggerService.logDebug(
        'Updating banner image for habit ID: ${dto.premadeHabitId}',
      );

      final uploadUrlResult = await _imageStorageRepository
          .getHabitBannerUploadUrl(dto.premadeHabitId, dto.contentType);

      switch (uploadUrlResult) {
        case Failure(:final message):
          return Failure(message);
        case Success(:final value):
          if (dto.imageData.length > value.maxFileSizeBytes) {
            return const Failure(
              'Image size exceeds maximum allowed (5MB)',
              errorCode: ApiErrorCode.fileTooLarge,
            );
          }

          final uploadResult = await _imageStorageRepository.uploadImage(
            value.signedUrl,
            dto.imageData,
            dto.contentType,
          );

          switch (uploadResult) {
            case Failure(:final message):
              return Failure(message);
            case Success():
              final confirmResult = await _remoteDbDataSource
                  .confirmHabitBannerUpload(dto.premadeHabitId, value.filename);

              switch (confirmResult) {
                case Failure(:final message):
                  return Failure(
                    'Upload succeeded but confirmation failed: $message',
                  );
                case Success(:final value):
                  await _updateLocalPremadeHabitBanner(
                    dto.premadeHabitId,
                    value.filename,
                  );

                  return const Success(null);
              }
          }
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to update habit banner image';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return Failure('$msg: $e');
    }
  }

  Future<void> _updateLocalPremadeHabitBanner(
    String premadeHabitId,
    String filename,
  ) async {
    try {
      final getResult = await _premadeHabitRepository.getById(premadeHabitId);

      switch (getResult) {
        case Success(:final value):
          final updatedPremadeHabit = value.copyWith(
            customBannerImageFilename: filename,
          );
          await _premadeHabitRepository.update(updatedPremadeHabit);
          return;
        case Failure():
          return;
      }
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Error updating local premade habit banner filename',
        e,
        stackTrace,
      );
    }
  }
}

class UpdateHabitBannerDto {
  const UpdateHabitBannerDto({
    required this.premadeHabitId,
    required this.imageData,
    required this.contentType,
  });
  final String premadeHabitId;
  final Uint8List imageData;
  final String contentType;
}
