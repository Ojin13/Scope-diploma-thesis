import 'package:flutter/material.dart';
import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope/features/inventory/presentation/extensions/inventory_presentation_extensions.dart';
import 'package:scope/features/inventory/presentation/widgets/item_image_with_fallback.dart';
import 'package:scope/features/tasks/presentation/widgets/gold_amount.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class ItemListCard extends StatelessWidget {
  const ItemListCard({
    required this.imagePath,
    required this.title,
    required this.description,
    required this.itemTypeLabel,
    super.key,
    this.imageUrl,
    this.imageSize,
    this.onTap,
    this.actionInProgress = false,
    this.rarity,
    this.itemLevel,
    this.price,
    this.statDeltas,
  });

  final String imagePath;
  final String? imageUrl;
  final String title;
  final String description;
  final String itemTypeLabel;
  final double? imageSize;
  final VoidCallback? onTap;
  final bool actionInProgress;
  final ItemRarity? rarity;
  final int? itemLevel;
  final int? price;

  final Map<GameStatKey, int>? statDeltas;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      onTap: onTap,
      backgroundColor: AppColorType.containerDark,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.xs,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ItemImageWithFallback(
            imagePath: imagePath,
            imageUrl: imageUrl,
            size: imageSize ?? 64,
            rarity: rarity ?? ItemRarity.common,
          ),
          const SizedBox(width: AppSpacing.smx),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                right: AppSpacing.sm,
                top: AppSpacing.xs,
                bottom: AppSpacing.xs,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      AppText.small(
                        '${rarity?.displayName}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        colorType: rarity?.rarityColor,
                        fontFamily: AppFontFamily.eightBitDragon,
                      ),

                      const SizedBox(
                        width: AppSpacing.sm,
                      ),

                      AppText.small(
                        'Level ${itemLevel ?? '?'}',
                        colorType: AppColorType.ternaryDeep,
                      ),

                      const Spacer(),

                      if (price != null) ...[
                        GoldAmount(
                          customLabel: AppText.small(
                            '$price',
                            colorType: AppColorType.ternary,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  AppText.medium(
                    title,
                    boldText: true,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    fontFamily: AppFontFamily.eightBitDragon,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  AppText.small(
                    description,
                    colorType: AppColorType.textLight,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (_hasNonZeroDeltas) ...[
                    const Divider(
                      thickness: 1,
                    ),
                    _buildStatDeltas(),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool get _hasNonZeroDeltas =>
      statDeltas != null && statDeltas!.values.any((delta) => delta != 0);

  Widget _buildStatDeltas() {
    final nonZeroEntries =
        statDeltas!.entries.where((entry) => entry.value != 0).toList()
          ..sort((a, b) => a.key.index.compareTo(b.key.index));

    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: nonZeroEntries.map((entry) {
        final displayDelta = entry.key.displayValue(entry.value);
        final sign = displayDelta > 0 ? '+' : '';
        final color = displayDelta > 0
            ? AppColorType.primary
            : AppColorType.error;

        return AppContainer(
          backgroundColor: AppColorType.inputColor,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xs,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(
                icon: entry.key.icon,
                size: AppSpacing.md,
                color: color,
              ),
              const SizedBox(width: AppSpacing.xxs),
              AppText.medium(
                '$sign$displayDelta',
                colorType: color,
                boldText: true,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
