import 'package:flutter/material.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/text/app_text.dart';

// One stat row inside a StatsSummarySection.
class StatEntry {
  const StatEntry({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final int value;
}

// List of stat rows with icon, label, a divider and the value.
// Pass in only non-zero stats.
class StatsSummarySection extends StatelessWidget {
  const StatsSummarySection({
    required this.title,
    required this.stats,
    this.titleIcon,
    this.valueColor = AppColorType.ternary,
    super.key,
  });

  final String title;

  final IconData? titleIcon;

  final List<StatEntry> stats;

  final AppColorType valueColor;

  @override
  Widget build(BuildContext context) {
    if (stats.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (titleIcon != null) ...[
              AppIcon(
                icon: titleIcon!,
                color: AppColorType.primary,
                size: AppSpacing.mdx,
              ),
              const SizedBox(width: AppSpacing.smx),
            ],
            AppText.body(
              title,
              boldText: true,
              colorType: AppColorType.textPrimary,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        ...stats.asMap().entries.map((entry) {
          final index = entry.key;
          final stat = entry.value;
          return _buildStatRow(
            icon: stat.icon,
            label: stat.label,
            value: stat.value,
            isLast: index == stats.length - 1,
            context: context,
          );
        }),
      ],
    );
  }

  Widget _buildStatRow({
    required IconData icon,
    required String label,
    required int value,
    required bool isLast,
    required BuildContext context,
  }) {
    return Column(
      children: [
        Row(
          children: [
            Row(
              children: [
                AppIcon(icon: icon),
                const SizedBox(width: AppSpacing.sm),
                AppText.medium(
                  '$label:',
                  boldText: true,
                  colorType: AppColorType.textLight,
                ),
              ],
            ),
            Flexible(
              child: Divider(
                color: Theme.of(
                  context,
                ).extension<AppColors>()!.getColor(AppColorType.containerDark),
                thickness: 1,
                endIndent: AppSpacing.md,
                indent: AppSpacing.md,
              ),
            ),
            AppText.body(
              boldText: true,
              "${value > 0 ? '+' : ''}$value",
              colorType: valueColor,
            ),
          ],
        ),
        if (!isLast) const SizedBox(height: AppSpacing.sm),
      ],
    );
  }
}
