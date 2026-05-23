import 'package:flutter/material.dart';

import 'package:scope_design/colors/app_colors.dart';

class AppSwitch extends StatelessWidget {
  const AppSwitch({required this.value, required this.onChanged, super.key});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>();
    return Switch(
      value: value,
      onChanged: onChanged,
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return appColors!.getColor(AppColorType.primary);
        }
        return appColors!.getColor(AppColorType.textLight);
      }),
      activeThumbColor: appColors!.getColor(AppColorType.primaryDeep),
      inactiveTrackColor: appColors.getColor(AppColorType.inputColor),
      trackOutlineColor: WidgetStateProperty.resolveWith((states) {
        if (!states.contains(WidgetState.selected)) {
          return appColors.getColor(AppColorType.containerDecoration);
        }
        return null;
      }),
    );
  }
}
