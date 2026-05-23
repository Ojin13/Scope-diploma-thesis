import 'package:flutter/material.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope_core/layers/domain/repository/image_cache/image_cache_repository.dart';
import 'package:scope_core/layers/domain/repository/image_cache/image_data.dart';
import 'package:scope_core/layers/domain/repository/image_cache/image_key.dart';
import 'package:scope_core/utils/result.dart';
import 'package:scope_design/widgets/images/app_image.dart';

class HabitBannerImage extends StatelessWidget {
  const HabitBannerImage({
    required this.habitId,
    super.key,
    this.customBannerImageFilename,
    this.bannerImageLocalPath,
    this.height,
    this.width,
    this.fit,
    this.roundTL = false,
    this.roundTR = false,
    this.roundBL = false,
    this.roundBR = false,
    this.largeRadius = false,
  });

  static const String defaultAssetPath =
      'lib/app/assets/images/habit_banners/habit_banner.png';

  final String habitId;
  final String? customBannerImageFilename;
  final String? bannerImageLocalPath;
  final double? height;
  final double? width;
  final BoxFit? fit;
  final bool roundTL;
  final bool roundTR;
  final bool roundBL;
  final bool roundBR;
  final bool largeRadius;

  @override
  Widget build(BuildContext context) {
    if (customBannerImageFilename != null &&
        customBannerImageFilename!.isNotEmpty) {
      return _buildCustomImage();
    }

    return _buildAssetImage();
  }

  Widget _buildCustomImage() {
    final imageCacheRepository = getIt<ImageCacheRepository>();
    final cacheManager = imageCacheRepository.cacheManager;

    return LayoutBuilder(
      builder: (context, constraints) {
        return FutureBuilder<Result<ImageData>>(
          future: imageCacheRepository.getImage(
            ImageKey.habitBanner(habitId, customBannerImageFilename!),
          ),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return _buildAssetImage();
            }

            if (snapshot.hasData) {
              final result = snapshot.data!;
              return switch (result) {
                Success(:final value) => AppImage.network(
                  networkPath: value.signedUrl ?? '',
                  cacheKey: value.cacheKey,
                  cacheManager: cacheManager,
                  width: width ?? constraints.maxWidth,
                  height: height ?? constraints.maxHeight,
                  fit: fit ?? BoxFit.cover,
                  roundTL: roundTL,
                  roundTR: roundTR,
                  roundBL: roundBL,
                  roundBR: roundBR,
                  largeRadius: largeRadius,
                  placeholder: (_, _) => _buildAssetImage(),
                  errorWidget: (_, _, _) => _buildAssetImage(),
                ),
                Failure() => _buildAssetImage(),
              };
            }

            return _buildAssetImage();
          },
        );
      },
    );
  }

  Widget _buildAssetImage() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final assetPath = bannerImageLocalPath ?? defaultAssetPath;

        return AppImage.asset(
          assetPath: assetPath,
          width: width ?? constraints.maxWidth,
          height: height ?? constraints.maxHeight,
          fit: fit ?? BoxFit.cover,
          roundTL: roundTL,
          roundTR: roundTR,
          roundBL: roundBL,
          roundBR: roundBR,
          largeRadius: largeRadius,
        );
      },
    );
  }
}
