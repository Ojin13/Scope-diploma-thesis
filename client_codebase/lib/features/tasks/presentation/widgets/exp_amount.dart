import 'package:flutter/material.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class ExpAmount extends StatelessWidget {
  const ExpAmount({
    super.key,
    this.expSize,
    this.customLabel,
    this.customExpAmount,
  });

  final double? expSize;
  final Widget? customLabel;
  final int? customExpAmount;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        /*
        Padding(
          padding: const EdgeInsets.only(top: 3),
          child: AppImage.asset(
            assetPath: 'lib/app/assets/images/exp_symbol.png',
            width: expSize ?? 40,
          ),
        ),
         */
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: AppText.small(
            'XP',
            boldText: true,
            colorType: AppColorType.progressYellow,
          ),
        ),

        const SizedBox(width: AppSpacing.xs),

        if (customLabel != null) ...[
          customLabel!,
        ] else ...[
          AppText.body(
            '${customExpAmount ?? 0}',
            boldText: true,
          ),
        ],
      ],
    );
  }
}
