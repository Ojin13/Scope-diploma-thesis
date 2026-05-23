import 'package:flutter/material.dart';

import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class AppRadioListTile extends StatelessWidget {
  const AppRadioListTile({
    required this.label,
    required this.value,
    super.key,
    this.enabled = true,
  });
  final String label;
  final bool value;
  final bool enabled;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;

    return RadioListTile<bool>(
      title: AppText.body(label, colorType: AppColorType.textLight),
      value: value,
      enabled: enabled,
      contentPadding: EdgeInsets.zero,
      dense: true,
      enableFeedback: true,
      visualDensity: VisualDensity.compact,
      fillColor: WidgetStateProperty.all(colors.getColor(AppColorType.primary)),
      activeColor: colors.getColor(AppColorType.primary),
    );
  }
}
