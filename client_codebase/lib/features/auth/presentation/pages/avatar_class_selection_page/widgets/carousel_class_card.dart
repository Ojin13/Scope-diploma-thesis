import 'package:flutter/material.dart';
import 'package:scope/app/services/bottom_sheet_service.dart';
import 'package:scope/features/auth/presentation/pages/avatar_class_selection_page/widgets/class_detail_bottom_sheet.dart';
import 'package:scope/features/auth/presentation/pages/avatar_class_selection_page/widgets/class_option.dart';
import 'package:scope_core/layers/domain/services/avatar_stats_service.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class CarouselClassCard extends StatelessWidget {
  const CarouselClassCard({
    required this.option,
    required this.isCentered,
    super.key,
  });

  final ClassOption option;
  final bool isCentered;

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>()!;
    final accentColor = appColors.getColor(option.color);
    final highlightPerks = option.perks.take(3).toList();

    return AnimatedScale(
      scale: isCentered ? 1.0 : 0.9,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      child: AnimatedOpacity(
        opacity: isCentered ? 1.0 : 0.6,
        duration: const Duration(milliseconds: 300),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xs,
            vertical: AppSpacing.sm,
          ),
          child: AppContainer(
            showBorder: true,
            borderColor: isCentered ? option.color : AppColorType.containerDark,
            backgroundColor: AppColorType.container,
            largeRadius: true,
            onTap: () => _showClassDetail(context),
            child: Stack(
              children: [
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.baseRadius),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          accentColor.withValues(alpha: 0.18),
                          accentColor.withValues(alpha: 0),
                        ],
                      ),
                    ),
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          AppRadius.baseRadius,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: accentColor.withValues(alpha: 0.45),
                            blurRadius: 28,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: AppImage.asset(
                        assetPath: option.imagePath,
                        height: 180,
                        roundBR: true,
                        roundBL: true,
                        roundTR: true,
                        roundTL: true,
                        largeRadius: true,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppText.title(
                      option.label,
                      textAlign: TextAlign.center,
                      boldText: true,
                      colorType: isCentered
                          ? option.color
                          : AppColorType.textPrimary,
                      noPadding: true,
                      fontFamily: AppFontFamily.eightBitDragon,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    AppChip(
                      label: option.archetype,
                      color: option.color,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.xl,
                      ),
                      child: AppText.medium(
                        option.irlTagline,
                        textAlign: TextAlign.center,
                        colorType: AppColorType.textPrimary,
                        boldText: true,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (var i = 0; i < highlightPerks.length; i++) ...[
                          if (i > 0) const SizedBox(width: AppSpacing.sm),
                          _PerkBadge(
                            icon: highlightPerks[i].icon,
                            color: option.color,
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppButton.text(
                      text: 'View Details',
                      icon: Icons.info_outline_rounded,
                      textColor: option.color,
                      iconColor: option.color,
                      boldText: true,
                      smallText: true,
                      iconPadding: const EdgeInsetsGeometry.only(
                        right: AppSpacing.xs,
                      ),
                      onPressed: () => _showClassDetail(context),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showClassDetail(BuildContext context) {
    final stats = AvatarStatsService.getInitialStats(option.avatarClass);
    BottomSheetService.showBottomSheet<void>(
      sheetExtend: 0.85,
      scrollableContent: true,
      child: ClassDetailBottomSheet(option: option, stats: stats),
    );
  }
}

class _PerkBadge extends StatelessWidget {
  const _PerkBadge({required this.icon, required this.color});

  final IconData icon;
  final AppColorType color;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      width: 44,
      height: 44,
      customRadius: 22,
      backgroundColor: color,
      backgroundOpacity: 0.15,
      showBorder: true,
      borderColor: color,
      child: Center(
        child: AppIcon(icon: icon, color: color, size: 22),
      ),
    );
  }
}
