import 'package:flutter_cache_manager/flutter_cache_manager.dart';

import 'package:scope_core/layers/domain/repository/image_cache/image_data.dart';
import 'package:scope_core/layers/domain/repository/image_cache/image_key.dart';
import 'package:scope_core/utils/result.dart';

// Two layers: signed URLs cached in memory with expiry, and image bytes
// on disk via CachedNetworkImage.
abstract class ImageCacheRepository {
  // Returns the cached URL if still valid, otherwise fetches a new one.
  Future<Result<ImageData>> getImage(ImageKey key);

  // Call on logout or when clearing app data.
  Future<void> clearAll();

  BaseCacheManager get cacheManager;
}
