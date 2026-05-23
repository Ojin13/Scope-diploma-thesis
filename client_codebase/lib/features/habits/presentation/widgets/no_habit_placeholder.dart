import 'package:flutter/material.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class NoHabitPlaceholder extends StatelessWidget {
  const NoHabitPlaceholder({required this.hasAnyHabits, super.key});

  final bool hasAnyHabits;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const AppIcon(
          icon: Icons.filter_center_focus,
          size: 64,
          color: AppColorType.primaryDeep,
        ),
        const SizedBox(height: AppSpacing.md),
        AppText.body(
          hasAnyHabits
              ? 'No habits for the selected date'
              : 'You have no habits yet.\nLets setup you routine!',
          colorType: AppColorType.textLight,
        ),
        const SizedBox(height: AppSpacing.sm),
        AppButton.largePrimary(
          text: hasAnyHabits ? 'Create new habit' : 'Add your first habit',
          onPressed: () {
            const PremadeHabitListRoute().push<void>(context);
          },
        ),
      ],
    );
  }
}
