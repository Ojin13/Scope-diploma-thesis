import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';

// Picks the transparent logo variant based on theme brightness.
class BrandLogo extends StatelessWidget {
  const BrandLogo({
    this.width,
    this.height,
    super.key,
  });

  static const String _darkModeAsset =
      'lib/app/assets/images/brand/logo_transparent.png';
  static const String _lightModeAsset =
      'lib/app/assets/images/brand/logo_transparent_lightmode.png';

  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return AppImage.asset(
      assetPath: isDark ? _darkModeAsset : _lightModeAsset,
      width: width,
      height: height,
    );
  }
}
