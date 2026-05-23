import 'package:flutter/material.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/battle/presentation/widgets/battle_letter_fallback.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/domain/repository/image_cache/image_cache_repository.dart';
import 'package:scope_design/scope_design.dart';

class BattlePortraitFrame extends StatelessWidget {
  const BattlePortraitFrame({
    required this.size,
    required this.imagePath,
    required this.name,
    required this.isPlayerSide,
    this.avatarClass,
    this.networkImageUrl,
    this.networkImageCacheKey,
    this.flashOpacity = 0,
    this.flashColor = Colors.white,
    super.key,
  });

  final double size;
  final String imagePath;
  final String name;
  final bool isPlayerSide;

  // If non-null, used as the fallback image for avatar units when the primary image (network
  // or asset) is unavailable.
  final AvatarClass? avatarClass;

  final String? networkImageUrl;
  final String? networkImageCacheKey;

  final double flashOpacity;
  final Color flashColor;

  @override
  Widget build(BuildContext context) {
    final cacheManager = getIt<ImageCacheRepository>().cacheManager;

    return AppContainer(
      width: size,
      height: size,
      borderWidth: 2,
      backgroundColor: AppColorType.containerDark,
      child: Stack(
        children: [
          if (networkImageUrl != null && networkImageUrl!.isNotEmpty)
            // Avatar profile picture from network.
            AppImage.network(
              networkPath: networkImageUrl!,
              cacheKey: networkImageCacheKey,
              cacheManager: cacheManager,
              width: size,
              height: size,
              fit: BoxFit.cover,
              roundTL: true,
              roundTR: true,
              roundBL: true,
              roundBR: true,
              placeholder: (_, _) => _buildFallback(),
              errorWidget: (_, _, _) => _buildFallback(),
            )
          else if (imagePath.isNotEmpty)
            // Local asset image (monster or default class avatar).
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.minimumRadius),
              child: Image.asset(
                imagePath,
                width: size,
                height: size,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => _buildFallback(),
              ),
            )
          else
            _buildFallback(),

          if (flashOpacity > 0)
            Positioned.fill(
              child: IgnorePointer(
                child: Container(
                  decoration: BoxDecoration(
                    color: flashColor.withValues(alpha: flashOpacity),
                    borderRadius: BorderRadius.circular(
                      AppRadius.minimumRadius,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // For avatar units, falls back to the default class image. For monsters (no avatarClass),
  // falls back to the first letter of the name.
  Widget _buildFallback() {
    if (avatarClass != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.minimumRadius),
        child: Image.asset(
          avatarClass!.defaultProfileAssetPath,
          width: size,
          height: size,
          fit: BoxFit.cover,
          // Ultimate fallback if even the class asset is missing.
          errorBuilder: (_, _, _) => SizedBox(
            width: size,
            height: size,
            child: BattleLetterFallback(
              name: name,
              textBuilder: (letter, color) =>
                  AppText.heading(letter, color: color),
            ),
          ),
        ),
      );
    }
    return SizedBox(
      width: size,
      height: size,
      child: BattleLetterFallback(
        name: name,
        textBuilder: (letter, color) => AppText.heading(letter, color: color),
      ),
    );
  }
}
