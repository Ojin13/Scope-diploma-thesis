import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:scope_design/constants/app_spacing.dart';

enum AppImageType { asset, network, memory }

class AppImage extends StatelessWidget {
  factory AppImage.asset({
    required String assetPath,
    Key? key,
    double? width,
    double? height,
    BoxFit? fit,
    bool roundTL = false,
    bool roundTR = false,
    bool roundBL = false,
    bool roundBR = false,
    bool largeRadius = false,
    bool isCircular = false,
    double? customRadius,
  }) => AppImage._(
    key: key,
    type: AppImageType.asset,
    assetPath: assetPath,
    width: width,
    height: height,
    fit: fit,
    roundTL: roundTL,
    roundTR: roundTR,
    roundBL: roundBL,
    roundBR: roundBR,
    largeRadius: largeRadius,
    isCircular: isCircular,
    customRadius: customRadius,
  );

  factory AppImage.memory({
    required Uint8List imageData,
    Key? key,
    double? width,
    double? height,
    BoxFit? fit,
    bool roundTL = false,
    bool roundTR = false,
    bool roundBL = false,
    bool roundBR = false,
    bool largeRadius = false,
    bool isCircular = false,
    double? customRadius,
  }) => AppImage._(
    key: key,
    type: AppImageType.memory,
    imageData: imageData,
    width: width,
    height: height,
    fit: fit,
    roundTL: roundTL,
    roundTR: roundTR,
    roundBL: roundBL,
    roundBR: roundBR,
    largeRadius: largeRadius,
    isCircular: isCircular,
    customRadius: customRadius,
  );

  factory AppImage.network({
    required String networkPath,
    Key? key,
    String? cacheKey,
    BaseCacheManager? cacheManager,
    double? width,
    double? height,
    BoxFit? fit,
    bool roundTL = false,
    bool roundTR = false,
    bool roundBL = false,
    bool roundBR = false,
    bool largeRadius = false,
    bool isCircular = false,
    double? customRadius,
    Widget Function(BuildContext, String)? placeholder,
    Widget Function(BuildContext, String, Object)? errorWidget,
  }) => AppImage._(
    key: key,
    type: AppImageType.network,
    networkPath: networkPath,
    cacheKey: cacheKey,
    cacheManager: cacheManager,
    width: width,
    height: height,
    fit: fit,
    roundTL: roundTL,
    roundTR: roundTR,
    roundBL: roundBL,
    roundBR: roundBR,
    largeRadius: largeRadius,
    isCircular: isCircular,
    customRadius: customRadius,
    placeholder: placeholder,
    errorWidget: errorWidget,
  );
  const AppImage._({
    required this.type,
    super.key,
    this.assetPath,
    this.networkPath,
    this.imageData,
    this.cacheKey,
    this.cacheManager,
    this.width,
    this.height,
    this.fit,
    this.roundBL = false,
    this.roundBR = false,
    this.roundTL = false,
    this.roundTR = false,
    this.largeRadius = false,
    this.isCircular = false,
    this.customRadius,
    this.placeholder,
    this.errorWidget,
  });

  final AppImageType type;
  final String? assetPath;
  final String? networkPath;
  final Uint8List? imageData;
  final String? cacheKey;
  final BaseCacheManager? cacheManager;
  final double? width;
  final double? height;
  final BoxFit? fit;
  final bool roundTR;
  final bool roundTL;
  final bool roundBR;
  final bool roundBL;
  final bool largeRadius;
  final bool isCircular;
  final double? customRadius;
  final Widget Function(BuildContext, String)? placeholder;
  final Widget Function(BuildContext, String, Object)? errorWidget;

  @override
  Widget build(BuildContext context) {
    final borderRadius = isCircular
        ? BorderRadius.circular(_radiusValue)
        : BorderRadius.only(
            topLeft: roundTL ? Radius.circular(_radiusValue) : Radius.zero,
            topRight: roundTR ? Radius.circular(_radiusValue) : Radius.zero,
            bottomLeft: roundBL ? Radius.circular(_radiusValue) : Radius.zero,
            bottomRight: roundBR ? Radius.circular(_radiusValue) : Radius.zero,
          );

    switch (type) {
      case AppImageType.asset:
        return ClipRRect(
          borderRadius: borderRadius,
          child: Image.asset(
            assetPath!,
            width: width,
            height: height,
            fit: fit ?? BoxFit.fitWidth,
          ),
        );
      case AppImageType.network:
        return ClipRRect(
          borderRadius: borderRadius,
          child: CachedNetworkImage(
            imageUrl: networkPath ?? '',
            cacheKey: cacheKey,
            cacheManager: cacheManager,
            width: width,
            height: height,
            fit: fit ?? BoxFit.fitWidth,
            placeholder: placeholder,
            errorWidget: errorWidget,
            fadeInDuration: Duration.zero,
            fadeOutDuration: Duration.zero,
            placeholderFadeInDuration: Duration.zero,
          ),
        );
      case AppImageType.memory:
        return ClipRRect(
          borderRadius: borderRadius,
          child: Image.memory(
            imageData!,
            width: width,
            height: height,
            fit: fit ?? BoxFit.fitWidth,
          ),
        );
    }
  }

  double get _radiusValue {
    if (customRadius != null) {
      return customRadius!;
    }
    if (isCircular) {
      return 1000;
    }

    return largeRadius ? AppRadius.baseRadius : AppRadius.smallRadius;
  }
}
