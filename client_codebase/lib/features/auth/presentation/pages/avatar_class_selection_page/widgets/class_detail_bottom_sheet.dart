import 'package:flutter/material.dart';
import 'package:scope/features/auth/presentation/pages/avatar_class_selection_page/widgets/class_option.dart';
import 'package:scope/features/inventory/presentation/extensions/inventory_presentation_extensions.dart';
import 'package:scope_core/layers/domain/models/identity_attributes/identity_attributes.dart';
import 'package:scope_core/layers/domain/models/identity_attributes/identity_attributes_container.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class ClassDetailBottomSheet extends StatelessWidget {
  const ClassDetailBottomSheet({
    required this.option,
    required this.stats,
    super.key,
  });

  // max initial stat across all classes, used so bars scale the same way
  static const _maxInitialStat = 9;

  final ClassOption option;
  final IdentityAttributesContainer stats;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Column(
            children: [
              AppImage.asset(
                assetPath: option.imagePath,
                height: 120,
                roundBR: true,
                roundBL: true,
                roundTR: true,
                roundTL: true,
                largeRadius: true,
              ),
              const SizedBox(height: AppSpacing.mdx),
              AppText.title(
                option.label,
                boldText: true,
                colorType: option.color,
                noPadding: true,
                fontFamily: AppFontFamily.eightBitDragon,
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.lg),

        AppContainer(
          padding: const EdgeInsets.all(AppSpacing.smx),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.medium(
                'Starting Attributes',
                boldText: true,
                noPadding: true,
                fontFamily: AppFontFamily.eightBitDragon,
              ),
              const SizedBox(height: AppSpacing.smx),
              ...IdentityAttributes.values.map(
                (statType) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.smx),
                  child: Row(
                    children: [
                      AppIcon(
                        icon: statType.icon,
                        color: option.color,
                        size: 20,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      SizedBox(
                        width: 100,
                        child: AppText.small(
                          statType.displayName,
                          boldText: true,
                          noPadding: true,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: AppProgressBar(
                          value: stats.valueOf(statType).toDouble(),
                          maxValue: _maxInitialStat.toDouble(),
                          height: 18,
                          foregroundColor: option.color,
                          showLabel: false,
                          showProgressDividers: false,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      SizedBox(
                        width: 24,
                        child: AppText.small(
                          '${stats.valueOf(statType)}',
                          boldText: true,
                          colorType: option.color,
                          noPadding: true,
                          textAlign: TextAlign.end,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.md),

        AppContainer(
          padding: const EdgeInsets.all(AppSpacing.smx),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.medium(
                'Class Perks',
                boldText: true,
                noPadding: true,
                fontFamily: AppFontFamily.eightBitDragon,
              ),
              const SizedBox(height: AppSpacing.smx),
              ...option.perks.map(
                (perk) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Row(
                    children: [
                      AppIcon(
                        icon: perk.icon,
                        color: option.color,
                        size: 20,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: AppText.small(
                          perk.text,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.lg),

        AppText.body(
          'Who Picks This Class?',
          boldText: true,
          noPadding: true,
          fontFamily: AppFontFamily.eightBitDragon,
        ),
        const SizedBox(height: AppSpacing.smx),
        AppText.medium(
          option.irlDescription,
          colorType: AppColorType.textLight,
          noPadding: true,
        ),

        const SizedBox(height: AppSpacing.md),
      ],
    );
  }
}
