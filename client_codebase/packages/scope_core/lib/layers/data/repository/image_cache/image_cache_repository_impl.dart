import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/di/modules/cache_manager_module.dart';
import 'package:scope_core/layers/data/repository/image_cache/cached_url.dart';
import 'package:scope_core/layers/data/repository/image_cache/lru_cache.dart';
import 'package:scope_core/layers/domain/repository/image_cache/image_cache_repository.dart';
import 'package:scope_core/layers/domain/repository/image_cache/image_data.dart';
import 'package:scope_core/layers/domain/repository/image_cache/image_key.dart';
import 'package:scope_core/layers/domain/repository/image_storage/image_storage_repository.dart';
import 'package:scope_core/services/current_user_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

// Two-layer cache: in-memory LRU for signed URLs plus the flutter_cache_manager
// disk cache for image bytes.
@LazySingleton(as: ImageCacheRepository)
class ImageCacheRepositoryImpl implements ImageCacheRepository {
  ImageCacheRepositoryImpl(
    this._storageRepository,
    @Named(imageCacheManagerName) this._diskCacheManager,
  );
  final ImageStorageRepository _storageRepository;
  final BaseCacheManager _diskCacheManager;

  // Keeps signed URLs for the 500 most recently viewed images.
  final LruCache<String, CachedUrl> _urlCache = LruCache<String, CachedUrl>(
    500,
  );

  // Refresh 5 minutes before expiry so GCS never 403s us.
  static const _urlRefreshBuffer = Duration(minutes: 5);

  @override
  Future<Result<ImageData>> getImage(ImageKey key) async {
    final cacheKey = key.cacheKey;

    final cached = _urlCache.get(cacheKey);
    if (cached != null && !cached.isExpiringSoon(_urlRefreshBuffer)) {
      return Success(
        ImageData(
          signedUrl: cached.url,
          cacheKey: cacheKey,
          expiresAt: cached.expiresAt,
        ),
      );
    }

    try {
      final result = switch (key.type) {
        ImageType.profilePicture =>
          await _storageRepository.getProfilePictureDownloadUrl(
            key.id, // userId
            key.filename,
          ),
        ImageType.habitBanner =>
          await _storageRepository.getHabitBannerDownloadUrl(
            key.id,
            key.filename,
          ),
        ImageType.wishlistItem =>
          // key.id is the wishlist item id, but the download endpoint
          // wants the owner's user id (GCS path is
          // users/{userId}/wishlistItems/{filename}).
          await _storageRepository.getWishlistItemImageDownloadUrl(
            CurrentUserService.getCurrentUserOrThrow().uid,
            key.filename,
          ),
      };

      return switch (result) {
        Failure(:final message, :final errorCode) => () {
          // Likely offline. Return no URL but keep the cache key so
          // CachedNetworkImage can still hit the disk cache.
          LoggerService.logDebug(
            'URL fetch failed for $cacheKey (${errorCode?.name ?? "unknown error"}): $message. '
            'Returning cacheKey for offline disk cache fallback',
          );

          return Success(
            ImageData(
              signedUrl: null,
              cacheKey: cacheKey,
              expiresAt: DateTime.now().add(const Duration(minutes: 1)),
            ),
          );
        }(),
        Success(:final value) => () {
          _urlCache.put(cacheKey, CachedUrl(value.signedUrl, value.expiresAt));

          return Success(
            ImageData(
              signedUrl: value.signedUrl,
              cacheKey: cacheKey,
              expiresAt: value.expiresAt,
            ),
          );
        }(),
      };
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get image URL';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  // Call on logout.
  @override
  Future<void> clearAll() async {
    _urlCache.clear();

    try {
      await _diskCacheManager.emptyCache();
    } on Exception catch (e, stackTrace) {
      LoggerService.logError('Failed to clear disk cache', e, stackTrace);
    }
  }

  @override
  BaseCacheManager get cacheManager => _diskCacheManager;
}
