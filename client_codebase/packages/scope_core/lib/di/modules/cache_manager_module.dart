import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:injectable/injectable.dart';

const String imageCacheManagerName = 'imageCacheManager';

@module
abstract class CacheManagerModule {
  // Image cache capped at 500 objects and 30 days to keep storage in check.
  // @Named is used so we can register more cache managers later.
  @Named(imageCacheManagerName)
  @lazySingleton
  BaseCacheManager get imageCacheManager => CacheManager(
    Config(
      'image_cache',
      maxNrOfCacheObjects: 500,
      stalePeriod: const Duration(days: 30),
    ),
  );
}
