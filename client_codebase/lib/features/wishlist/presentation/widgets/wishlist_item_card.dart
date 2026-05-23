import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/wishlist/domain/models/wishlist_item.dart';
import 'package:scope/features/wishlist/presentation/widgets/silver_amount.dart';
import 'package:scope/features/wishlist/presentation/widgets/wishlist_item_image.dart';
import 'package:scope_design/scope_design.dart';

class WishlistItemCard extends StatelessWidget {
  const WishlistItemCard({
    required this.item,
    required this.isPurchased,
    required this.onTap,
    required this.onBuy,
    super.key,
  });

  final WishlistItem item;
  final bool isPurchased;
  final VoidCallback onTap;
  final VoidCallback onBuy;

  @override
  Widget build(BuildContext context) {
    final currentSilver =
        context.watch<AuthBloc>().state.currentUser?.silverAmount ?? 0;
    final canAfford = currentSilver >= item.silverPrice;

    return Opacity(
      opacity: isPurchased ? 0.5 : 1.0,
      child: AppContainer(
        backgroundColor: AppColorType.containerDark,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xs,
          vertical: AppSpacing.xs,
        ),
        onTap: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImageWithBorder(),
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
                        if (isPurchased) ...[
                          AppText.small(
                            'Purchased',
                            colorType: AppColorType.progressGreen,
                            fontFamily: AppFontFamily.eightBitDragon,
                          ),
                        ] else ...[
                          AppText.small(
                            'Saving up',
                            colorType: AppColorType.ternaryDeep,
                            fontFamily: AppFontFamily.eightBitDragon,
                          ),
                        ],
                        const Spacer(),
                        SilverAmount(
                          customLabel: AppText.small(
                            '${item.silverPrice}',
                            colorType: AppColorType.textLight,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    AppText.medium(
                      item.name,
                      boldText: true,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      fontFamily: AppFontFamily.eightBitDragon,
                      colorType: isPurchased
                          ? AppColorType.textLight
                          : AppColorType.textPrimary,
                    ),
                    if (item.description != null &&
                        item.description!.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.xs),
                      AppText.small(
                        item.description ?? '',
                        colorType: AppColorType.textLight,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    if (!isPurchased) ...[
                      const SizedBox(height: AppSpacing.xs),
                      _buildProgressBar(
                        context,
                        canAfford: canAfford,
                        currentSilver: currentSilver.toDouble(),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      AppButton.smallPrimary(
                        text: canAfford ? 'Buy' : 'Not enough silver',
                        icon: Icons.shopping_cart_rounded,
                        iconPadding: const EdgeInsetsGeometry.only(
                          right: AppSpacing.sm,
                        ),
                        onPressed: onBuy,
                        disabled: !canAfford,
                        smallText: true,
                        fullWidth: true,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageWithBorder() {
    return AppContainer(
      width: 64,
      height: 64,
      showBorder: true,
      borderColor: AppColorType.textLight,
      borderWidth: 2,
      child: WishlistItemImage(
        itemId: item.id,
        imageFilename: item.imageFilename,
        size: 64,
        isPurchased: isPurchased,
      ),
    );
  }

  Widget _buildProgressBar(
    BuildContext context, {
    required double currentSilver,
    required bool canAfford,
  }) {
    return AppProgressBar(
      value: currentSilver,
      maxValue: item.silverPrice.toDouble(),
      height: AppSpacing.smx,
      foregroundColor: canAfford
          ? AppColorType.progressGreen
          : AppColorType.ternary,
      trailingValue: true,
      trailingValueAsPercentage: true,
      labelAbove: true,
    );
  }
}
