import 'package:flutter/material.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';

class AppCheckbox extends StatelessWidget {
  const AppCheckbox({
    required this.value,
    required this.onChanged,
    super.key,
    this.largeCheckbox = false,
  });
  final bool value;
  final ValueChanged<bool?> onChanged;
  final bool largeCheckbox;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>();

    return Transform.scale(
      scale: largeCheckbox ? 1.5 : 1.0,
      child: Checkbox(
        splashRadius: 0,
        materialTapTargetSize: largeCheckbox
            ? MaterialTapTargetSize.shrinkWrap
            : null,
        activeColor: colors?.getColor(AppColorType.primary),
        checkColor: colors?.getColor(AppColorType.primaryDark),
        fillColor: WidgetStateProperty.resolveWith<Color?>((
          Set<WidgetState> states,
        ) {
          if (states.contains(WidgetState.selected)) {
            return colors?.getColor(AppColorType.primary);
          }
          return colors?.getColor(AppColorType.container);
        }),
        side: WidgetStateBorderSide.resolveWith((Set<WidgetState> states) {
          if (states.contains(WidgetState.selected)) {
            return null;
          }

          return BorderSide(
            color:
                colors?.getColor(AppColorType.secondaryDeep) ??
                Colors.transparent,
            width: 2,
          );
        }),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.checkboxRadius),
        ),
        visualDensity: VisualDensity.compact,
        value: value,
        onChanged: onChanged,
      ),
    );
  }
}
