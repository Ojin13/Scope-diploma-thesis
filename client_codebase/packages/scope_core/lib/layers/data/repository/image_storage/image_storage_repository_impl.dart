import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/models/image_storage/download_url_result.dart';
import 'package:scope_core/layers/domain/models/image_storage/upload_url_result.dart';
import 'package:scope_core/layers/domain/repository/image_storage/image_storage_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@LazySingleton(as: ImageStorageRepository)
class ImageStorageRepositoryImpl implements ImageStorageRepository {
  ImageStorageRepositoryImpl(this._remoteDataSource);
  final RemoteDbDataSource _remoteDataSource;

  // Separate Dio so GCS uploads don't go through our auth interceptors.
  static final Dio _uploadClient = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(minutes: 2),
    ),
  );

  @override
  Future<Result<UploadUrlResult>> getProfilePictureUploadUrl(
    String contentType,
  ) async {
    final result = await _remoteDataSource.getProfilePictureUploadUrl(
      contentType,
    );

    return switch (result) {
      Failure(:final message, :final errorCode) => Failure(
        message,
        errorCode: errorCode,
      ),
      Success(:final value) => Success(
        UploadUrlResult(
          signedUrl: value.signedUrl,
          filename: value.filename,
          expiresAt: value.expiresAt,
          maxFileSizeBytes: value.maxFileSizeBytes,
        ),
      ),
    };
  }

  @override
  Future<Result<UploadUrlResult>> getHabitBannerUploadUrl(
    String habitId,
    String contentType,
  ) async {
    final result = await _remoteDataSource.getHabitBannerUploadUrl(
      habitId,
      contentType,
    );

    return switch (result) {
      Failure(:final message, :final errorCode) => Failure(
        message,
        errorCode: errorCode,
      ),
      Success(:final value) => Success(
        UploadUrlResult(
          signedUrl: value.signedUrl,
          filename: value.filename,
          expiresAt: value.expiresAt,
          maxFileSizeBytes: value.maxFileSizeBytes,
        ),
      ),
    };
  }

  @override
  Future<Result<DownloadUrlResult>> getProfilePictureDownloadUrl(
    String userId,
    String filename,
  ) async {
    final result = await _remoteDataSource.getProfilePictureDownloadUrl(
      userId,
      filename,
    );

    return switch (result) {
      Failure(:final message, :final errorCode) => Failure(
        message,
        errorCode: errorCode,
      ),
      Success(:final value) => Success(
        DownloadUrlResult(
          signedUrl: value.signedUrl,
          expiresAt: value.expiresAt,
        ),
      ),
    };
  }

  @override
  Future<Result<DownloadUrlResult>> getHabitBannerDownloadUrl(
    String habitId,
    String filename,
  ) async {
    final result = await _remoteDataSource.getHabitBannerDownloadUrl(
      habitId,
      filename,
    );

    return switch (result) {
      Failure(:final message, :final errorCode) => Failure(
        message,
        errorCode: errorCode,
      ),
      Success(:final value) => Success(
        DownloadUrlResult(
          signedUrl: value.signedUrl,
          expiresAt: value.expiresAt,
        ),
      ),
    };
  }

  @override
  Future<Result<UploadUrlResult>> getWishlistItemImageUploadUrl(
    String wishlistItemId,
    String contentType,
  ) async {
    final result = await _remoteDataSource.getWishlistItemImageUploadUrl(
      wishlistItemId,
      contentType,
    );

    return switch (result) {
      Failure(:final message, :final errorCode) => Failure(
        message,
        errorCode: errorCode,
      ),
      Success(:final value) => Success(
        UploadUrlResult(
          signedUrl: value.signedUrl,
          filename: value.filename,
          expiresAt: value.expiresAt,
          maxFileSizeBytes: value.maxFileSizeBytes,
        ),
      ),
    };
  }

  @override
  Future<Result<DownloadUrlResult>> getWishlistItemImageDownloadUrl(
    String userId,
    String filename,
  ) async {
    final result = await _remoteDataSource.getWishlistItemImageDownloadUrl(
      userId,
      filename,
    );

    return switch (result) {
      Failure(:final message, :final errorCode) => Failure(
        message,
        errorCode: errorCode,
      ),
      Success(:final value) => Success(
        DownloadUrlResult(
          signedUrl: value.signedUrl,
          expiresAt: value.expiresAt,
        ),
      ),
    };
  }

  @override
  Future<Result<void>> uploadImage(
    String signedUrl,
    Uint8List imageData,
    String contentType,
  ) async {
    try {
      // Direct PUT to the GCS signed URL. We don't use ApiClient here
      // because GCS isn't our backend, doesn't want our auth tokens,
      // and the body is a raw binary stream.
      await _uploadClient.put<void>(
        signedUrl,
        data: Stream.fromIterable([imageData]),
        options: Options(
          headers: {
            'Content-Type': contentType,
            'Content-Length': imageData.length,
          },
        ),
      );

      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to upload image to storage';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
