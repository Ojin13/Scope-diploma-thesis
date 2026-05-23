import 'package:flutter/material.dart';

import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class AppChip extends StatelessWidget {
  const AppChip({required this.label, super.key, this.color});

  final String label;
  final AppColorType? color;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>();

    return Chip(
      visualDensity: VisualDensity.compact,
      padding: EdgeInsets.zero,
      label: AppText.small(label, colorType: color ?? AppColorType.primary),
      backgroundColor: Colors.transparent,
      side: BorderSide(
        color:
            colors?.getColor(color ?? AppColorType.primary) ??
            Colors.transparent,
      ),
    );
  }
}
