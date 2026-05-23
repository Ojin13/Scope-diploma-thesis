import 'package:flutter/material.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope/features/soldiers/domain/services/soldier_class_service.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class SoldierSelectionCard extends StatelessWidget {
  const SoldierSelectionCard({
    required this.soldier,
    required this.isSelected,
    required this.onTap,
    this.isRequired = false,
    super.key,
  });

  final Soldier soldier;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: AppContainer(
        onTap: onTap,
        backgroundColor: isSelected
            ? AppColorType.primaryTransparent
            : AppColorType.container,
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: Row(
          children: [
            AppContainer(
              width: 75,
              height: 75,
              backgroundColor: AppColorType.inputColor,
              child: soldier.imagePath.isNotEmpty
                  ? Image.asset(
                      soldier.imagePath,
                      fit: BoxFit.cover,
                    )
                  : const AppIcon(
                      icon: Icons.person_rounded,
                      color: AppColorType.textLight,
                      size: 28,
                    ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: AppText.body(
                          soldier.name,
                          boldText: true,
                          colorType: isSelected
                              ? AppColorType.primary
                              : AppColorType.textPrimary,
                        ),
                      ),
                      AppIcon(
                        icon: isSelected
                            ? Icons.check_circle_rounded
                            : Icons.add_rounded,
                        color: isSelected
                            ? AppColorType.primary
                            : AppColorType.textDark,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Row(
                    children: [
                      AppText.small(
                        '${SoldierClassService.getName(soldier.soldierClass)}  Level ${soldier.level}',
                        colorType: AppColorType.textLight,
                      ),
                      if (isRequired) ...[
                        const SizedBox(width: AppSpacing.sm),
                        AppText.small(
                          'Required',
                          colorType: AppColorType.ternary,
                          boldText: true,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  AppProgressBar(
                    value: soldier.maxHp > 0
                        ? (soldier.currentHp / soldier.maxHp * 100)
                        : 0,
                    maxValue: 100,
                    height: 10,
                    useHpLikeColors: true,
                    backgroundColor: AppColorType.black,
                    borderColor: AppColorType.containerDark,
                    numberOfDividers: 4,
                    labelAbove: true,
                    customLabel: Row(
                      children: [
                        const AppIcon(
                          icon: Icons.favorite_rounded,
                          size: 14,
                          color: AppColorType.error,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        AppText.small(
                          '${soldier.currentHp} / ${soldier.maxHp} HP',
                          colorType: AppColorType.textLight,
                          boldText: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
