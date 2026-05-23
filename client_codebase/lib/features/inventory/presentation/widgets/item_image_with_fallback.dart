import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:scope/features/inventory/presentation/extensions/inventory_presentation_extensions.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class ItemImageWithFallback extends StatelessWidget {
  const ItemImageWithFallback({
    required this.imagePath,
    required this.rarity,
    super.key,
    this.imageUrl,
    this.size = 64,
  });

  final String imagePath;
  final String? imageUrl;
  final double size;
  final ItemRarity rarity;

  @override
  Widget build(BuildContext context) {
    final borderColor = _resolveBorderColor(context);
    final glowConfig = _GlowConfig.fromRarity(rarity);
    final appColors = Theme.of(context).extension<AppColors>();

    final borderWidth = glowConfig != null ? 2.5 : 2.0;
    final borderRadius = BorderRadius.circular(AppRadius.baseRadius);

    Widget imageWidget = SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: rarity == ItemRarity.common
                    ? appColors!.getColor(AppColorType.inputColor)
                    : null,
                borderRadius: borderRadius,
                boxShadow: glowConfig != null
                    ? [
                        BoxShadow(
                          color: borderColor.withValues(
                            alpha: glowConfig.baseAlpha,
                          ),
                          blurRadius: glowConfig.baseBlur,
                          spreadRadius: 1,
                        ),
                      ]
                    : null,
              ),
              child: ClipRRect(
                borderRadius: borderRadius,
                child: _buildImage(),
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: borderRadius,
                border: Border.all(
                  color: borderColor,
                  width: borderWidth,
                ),
              ),
            ),
          ),
        ],
      ),
    );

    if (glowConfig != null) {
      imageWidget = imageWidget
          .animate(
            onPlay: (controller) => controller.repeat(reverse: true),
          )
          .custom(
            duration: glowConfig.pulseDuration,
            builder: (context, value, child) {
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.baseRadius),
                  boxShadow: [
                    BoxShadow(
                      color: borderColor.withValues(
                        alpha:
                            glowConfig.pulseMinAlpha +
                            value * glowConfig.pulseAlphaRange,
                      ),
                      blurRadius:
                          glowConfig.pulseMinBlur +
                          value * glowConfig.pulseBlurRange,
                      spreadRadius: value * glowConfig.pulseSpread,
                    ),
                  ],
                ),
                child: child,
              );
            },
          )
          .shimmer(
            duration: glowConfig.shimmerDuration,
            delay: 500.ms,
            color: Colors.white.withValues(alpha: glowConfig.shimmerAlpha),
          );
    }

    return imageWidget;
  }

  Color _resolveBorderColor(BuildContext context) {
    final colorType = rarity.rarityColor;
    return Theme.of(context).extension<AppColors>()?.getColor(colorType) ??
        Colors.grey;
  }

  Widget _buildImage() {
    final url = imageUrl;
    if (url != null && url.isNotEmpty) {
      return AppImage.network(
        networkPath: url,
        width: size,
        height: size,
        fit: BoxFit.cover,
        placeholder: (context, _) => _buildAssetOrFallback(),
        errorWidget: (context, _, _) => _buildAssetOrFallback(),
      );
    }
    return _buildAssetOrFallback();
  }

  Widget _buildAssetOrFallback() {
    if (imagePath.isEmpty) {
      return _buildFallback();
    }
    return AppImage.asset(
      assetPath: imagePath,
      width: size,
      height: size,
      fit: BoxFit.cover,
    );
  }

  Widget _buildFallback() {
    return AppContainer(
      width: size,
      height: size,
      backgroundColor: AppColorType.containerDark,
      largeRadius: true,
      child: const Center(
        child: AppIcon(
          icon: Icons.inventory_2_rounded,
          color: AppColorType.textLight,
        ),
      ),
    );
  }
}

class _GlowConfig {
  const _GlowConfig({
    required this.baseAlpha,
    required this.baseBlur,
    required this.pulseDuration,
    required this.pulseMinAlpha,
    required this.pulseAlphaRange,
    required this.pulseMinBlur,
    required this.pulseBlurRange,
    required this.pulseSpread,
    required this.shimmerDuration,
    required this.shimmerAlpha,
  });

  final double baseAlpha;
  final double baseBlur;
  final Duration pulseDuration;
  final double pulseMinAlpha;
  final double pulseAlphaRange;
  final double pulseMinBlur;
  final double pulseBlurRange;
  final double pulseSpread;
  final Duration shimmerDuration;
  final double shimmerAlpha;

  static _GlowConfig? fromRarity(ItemRarity? rarity) {
    return switch (rarity) {
      ItemRarity.rare => const _GlowConfig(
        baseAlpha: 0.2,
        baseBlur: 4,
        pulseDuration: Duration(milliseconds: 3000),
        pulseMinAlpha: 0.15,
        pulseAlphaRange: 0.2,
        pulseMinBlur: 3,
        pulseBlurRange: 3,
        pulseSpread: 3,
        shimmerDuration: Duration(milliseconds: 3500),
        shimmerAlpha: 0.15,
      ),
      ItemRarity.epic => const _GlowConfig(
        baseAlpha: 0.45,
        baseBlur: 10,
        pulseDuration: Duration(milliseconds: 2500),
        pulseMinAlpha: 0.2,
        pulseAlphaRange: 0.3,
        pulseMinBlur: 4,
        pulseBlurRange: 5,
        pulseSpread: 3,
        shimmerDuration: Duration(milliseconds: 3000),
        shimmerAlpha: 0.1,
      ),
      ItemRarity.legendary => const _GlowConfig(
        baseAlpha: 0.6,
        baseBlur: 8,
        pulseDuration: Duration(milliseconds: 2000),
        pulseMinAlpha: 0.3,
        pulseAlphaRange: 0.4,
        pulseMinBlur: 6,
        pulseBlurRange: 5,
        pulseSpread: 5,
        shimmerDuration: Duration(milliseconds: 2500),
        shimmerAlpha: 0.2,
      ),
      ItemRarity.common || null => null,
    };
  }
}
