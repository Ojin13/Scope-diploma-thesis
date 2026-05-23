import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class BattleStatRow extends StatelessWidget {
  const BattleStatRow({
    required this.label,
    required this.value,
    this.suffix = '',
    this.modifier = 0,
    super.key,
  });

  final String label;
  final int value;
  final String suffix;

  final double modifier;

  @override
  Widget build(BuildContext context) {
    final isBuff = modifier > 0;
    final isDebuff = modifier < 0;
    final valueColor = isBuff
        ? AppColorType.secondary
        : isDebuff
        ? AppColorType.errorLight
        : AppColorType.primary;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxs),
      child: Row(
        children: [
          AppText.small(
            label,
            colorType: AppColorType.textLight,
            boldText: true,
          ),
          const Expanded(
            child: Divider(
              indent: 10,
              endIndent: 10,
              thickness: 0,
            ),
          ),
          if (isBuff || isDebuff) ...[
            AppIcon(
              icon: isBuff
                  ? Icons.keyboard_arrow_up_rounded
                  : Icons.arrow_drop_down,
              color: valueColor,
              size: AppSpacing.md,
            ),
          ],
          AppText.mini(
            '$value$suffix',
            boldText: true,
            colorType: valueColor,
          ),
        ],
      ),
    );
  }
}
