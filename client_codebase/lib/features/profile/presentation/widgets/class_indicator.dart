import 'package:flutter/material.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_design/scope_design.dart';

class ClassIndicator extends StatelessWidget {
  const ClassIndicator({required this.avatarClass, super.key});

  final AvatarClass avatarClass;

  static const _assetBasePath = 'lib/app/assets/images/avatar_classes';

  static const Map<AvatarClass, _ClassDisplayData> _classData = {
    AvatarClass.knight: _ClassDisplayData(
      label: 'Knight',
      color: AppColorType.primary,
      imagePath: '$_assetBasePath/knight_class.png',
      perks: [
        '20% physical damage reduction floor',
        'Highest HP of all classes',
      ],
    ),
    AvatarClass.wizard: _ClassDisplayData(
      label: 'Wizard',
      color: AppColorType.secondary,
      imagePath: '$_assetBasePath/mage_class.png',
      perks: [
        '20% magic damage reduction floor',
        '1.2x magic damage multiplier',
      ],
    ),
    AvatarClass.archer: _ClassDisplayData(
      label: 'Archer',
      color: AppColorType.ternary,
      imagePath: '$_assetBasePath/archer_class.png',
      perks: [
        'Arrows ignore 30% of enemy armor',
        '2.5x critical hit damage',
      ],
    ),
    AvatarClass.rogue: _ClassDisplayData(
      label: 'Rogue',
      color: AppColorType.ternaryDeep,
      imagePath: '$_assetBasePath/rogue_class.png',
      perks: [
        '20% dodge chance from level 1',
        '1.75x critical hit damage',
      ],
    ),
  };

  @override
  Widget build(BuildContext context) {
    final data = _classData[avatarClass]!;

    return AppContainer(
      backgroundColor: AppColorType.container,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppImage.asset(
                assetPath: data.imagePath,
                height: 48,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: AppText.title(
                  data.label,
                  boldText: true,
                  colorType: data.color,
                  noPadding: true,
                  fontFamily: AppFontFamily.eightBitDragon,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ...data.perks.map(
            (perk) => Padding(
              padding: const EdgeInsets.only(
                top: AppSpacing.xs,
                left: AppSpacing.xxs,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.small(
                    '\u2022 ',
                    colorType: data.color,
                    noPadding: true,
                    boldText: true,
                  ),
                  Expanded(
                    child: AppText.small(
                      perk,
                      colorType: AppColorType.textLight,
                      noPadding: true,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ClassDisplayData {
  const _ClassDisplayData({
    required this.label,
    required this.color,
    required this.imagePath,
    required this.perks,
  });

  final String label;
  final AppColorType color;
  final String imagePath;
  final List<String> perks;
}
