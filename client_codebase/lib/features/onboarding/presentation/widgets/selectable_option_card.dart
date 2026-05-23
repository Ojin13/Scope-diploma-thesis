import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:scope_design/scope_design.dart';

class SelectableOptionCard extends StatelessWidget {
  const SelectableOptionCard({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    super.key,
    this.description,
    this.iconColor = AppColorType.primary,
    this.selectedColor = AppColorType.primaryTransparent,
  });

  final IconData icon;
  final String label;
  final String? description;
  final bool isSelected;
  final VoidCallback onTap;
  final AppColorType iconColor;
  final AppColorType selectedColor;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
          backgroundColor: isSelected ? selectedColor : AppColorType.container,
          showBorder: true,
          borderColor: isSelected
              ? AppColorType.primary
              : AppColorType.containerDark,
          largeRadius: true,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.smx,
          ),
          onTap: onTap,
          child: Row(
            children: [
              Icon(
                icon,
                color: Theme.of(context).extension<AppColors>()!.getColor(
                  isSelected ? AppColorType.primary : iconColor,
                ),
                size: 28,
              ),
              const SizedBox(width: AppSpacing.smx),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.body(
                      label,
                      boldText: isSelected,
                      colorType: isSelected
                          ? AppColorType.primary
                          : AppColorType.textPrimary,
                      noPadding: true,
                    ),
                    if (description != null) ...[
                      const SizedBox(height: AppSpacing.xxs),
                      AppText.medium(
                        description,
                        colorType: AppColorType.textLight,
                      ),
                    ],
                  ],
                ),
              ),
              if (isSelected)
                Icon(
                      Icons.check_circle_rounded,
                      color: Theme.of(
                        context,
                      ).extension<AppColors>()!.getColor(AppColorType.primary),
                      size: 24,
                    )
                    .animate()
                    .scale(
                      duration: 300.ms,
                      curve: Curves.elasticOut,
                      begin: Offset.zero,
                      end: const Offset(1, 1),
                    )
                    .fade(duration: 200.ms),
            ],
          ),
        )
        .animate(target: isSelected ? 1.0 : 0.0)
        .scaleXY(
          end: 1.02,
          duration: 200.ms,
          curve: Curves.easeInOut,
        );
  }
}
