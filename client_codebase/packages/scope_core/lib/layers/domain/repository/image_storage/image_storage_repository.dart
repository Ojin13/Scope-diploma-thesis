import 'dart:typed_data';

import 'package:scope_core/layers/domain/models/image_storage/download_url_result.dart';
import 'package:scope_core/layers/domain/models/image_storage/upload_url_result.dart';
import 'package:scope_core/utils/result.dart';

// Signed URL flow for image uploads and downloads.
abstract class ImageStorageRepository {
  Future<Result<UploadUrlResult>> getProfilePictureUploadUrl(
    String contentType,
  );

  Future<Result<UploadUrlResult>> getHabitBannerUploadUrl(
    String habitId,
    String contentType,
  );

  Future<Result<DownloadUrlResult>> getProfilePictureDownloadUrl(
    String userId,
    String filename,
  );

  Future<Result<DownloadUrlResult>> getHabitBannerDownloadUrl(
    String habitId,
    String filename,
  );

  Future<Result<UploadUrlResult>> getWishlistItemImageUploadUrl(
    String wishlistItemId,
    String contentType,
  );

  Future<Result<DownloadUrlResult>> getWishlistItemImageDownloadUrl(
    String userId,
    String filename,
  );

  // contentType must match what was sent to the matching getUploadUrl call.
  Future<Result<void>> uploadImage(
    String signedUrl,
    Uint8List imageData,
    String contentType,
  );
}
