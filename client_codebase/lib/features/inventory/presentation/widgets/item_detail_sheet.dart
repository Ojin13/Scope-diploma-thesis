import 'package:flutter/material.dart';
import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope/features/inventory/presentation/extensions/inventory_presentation_extensions.dart';
import 'package:scope/features/inventory/presentation/widgets/game_stat_card.dart';
import 'package:scope/features/inventory/presentation/widgets/item_image_with_fallback.dart';
import 'package:scope/features/tasks/presentation/widgets/gold_amount.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_design/scope_design.dart';

enum ItemDetailSheetMode { inventory, shop }

class ItemDetailSheet extends StatelessWidget {
  const ItemDetailSheet({
    required this.mode,
    required this.name,
    required this.description,
    required this.imagePath,
    required this.itemTypeLabel,
    required this.itemLevel,
    required this.totalStats,
    required this.rarity,
    this.primaryActionLabel,
    super.key,
    this.imageUrl,
    this.buyPrice,
    this.isPrimaryActionLoading = false,
    this.onPrimaryActionPressed,
  });

  final ItemDetailSheetMode mode;
  final String name;
  final String description;
  final String imagePath;
  final String? imageUrl;
  final String itemTypeLabel;
  final int itemLevel;
  final Map<GameStatKey, int> totalStats;
  final int? buyPrice;
  final String? primaryActionLabel;
  final bool isPrimaryActionLoading;
  final ItemRarity rarity;
  final Future<void> Function(BuildContext context)? onPrimaryActionPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ItemImageWithFallback(
                    imagePath: imagePath,
                    imageUrl: imageUrl,
                    size: 150,
                    rarity: rarity,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Column(
              children: [
                AppText.title(
                  name,
                  boldText: true,
                  maxLines: 2,
                  fontFamily: AppFontFamily.eightBitDragon,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: AppSpacing.sm),

                AppText.body(
                  description,
                  colorType: AppColorType.textLight,
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppText.medium(
                        itemTypeLabel,
                        colorType: AppColorType.secondary,
                        fontFamily: AppFontFamily.eightBitDragon,
                      ),

                      const SizedBox(
                        width: 20,
                        child: Divider(
                          indent: AppSpacing.xs,
                          endIndent: AppSpacing.xs,
                        ),
                      ),

                      AppText.medium(
                        'Level $itemLevel',
                        colorType: AppColorType.secondary,
                        fontFamily: AppFontFamily.eightBitDragon,
                      ),

                      const SizedBox(
                        width: 20,
                        child: Divider(
                          indent: AppSpacing.xs,
                          endIndent: AppSpacing.xs,
                        ),
                      ),

                      AppText.medium(
                        rarity.displayName,
                        colorType: rarity.rarityColor,
                        fontFamily: AppFontFamily.eightBitDragon,
                      ),
                    ],
                  ),
                ),

                if (buyPrice != null && mode == ItemDetailSheetMode.shop) ...[
                  const Divider(
                    thickness: 0,
                    indent: AppSpacing.lg,
                    endIndent: AppSpacing.lg,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppText.body(
                        'Price:',
                        colorType: AppColorType.textPrimary,
                        boldText: true,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      GoldAmount(
                        customGoldAmount: buyPrice,
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.md),

        if (totalStats.isEmpty) ...[
          AppText.medium(
            'This item does not grant any stats',
            colorType: AppColorType.textLight,
          ),
        ] else ...[
          GameStatCard(stats: totalStats),
        ],
        if (primaryActionLabel != null) ...[
          const SizedBox(height: AppSpacing.lg),
          AppButton.largePrimary(
            text: primaryActionLabel!,
            fullWidth: true,
            isLoading: isPrimaryActionLoading,
            backgroundColor: mode == ItemDetailSheetMode.inventory
                ? AppColorType.errorTransparent
                : AppColorType.primaryTransparent,
            textColor: mode == ItemDetailSheetMode.inventory
                ? AppColorType.errorLight
                : AppColorType.primary,
            onPressed: () async {
              if (onPrimaryActionPressed != null) {
                await onPrimaryActionPressed!(context);
              }
            },
          ),
        ],
      ],
    );
  }
}
