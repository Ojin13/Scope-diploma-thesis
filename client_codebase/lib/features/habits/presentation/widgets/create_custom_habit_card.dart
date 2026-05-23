import 'package:flutter/material.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class CreateCustomHabitCard extends StatelessWidget {
  const CreateCustomHabitCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      onTap: () {
        const ModifyHabitRoute().push<void>(context);
      },
      backgroundColor: AppColorType.containerDark,
      largeRadius: true,
      useDashedBorder: true,
      showBorder: true,
      borderColor: AppColorType.primaryDeep,
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const AppIcon(
            icon: Icons.dashboard_customize_rounded,
            size: 64,
            color: AppColorType.primary,
          ),
          const SizedBox(height: AppSpacing.sm),
          AppText.body(
            'Create custom Habit',
            colorType: AppColorType.textPrimary,
            textAlign: TextAlign.center,
            boldText: true,
          ),
          const SizedBox(height: AppSpacing.xs),
          AppText.medium(
            'No premade habit fits your needs? Design your own habit from scratch.',
            colorType: AppColorType.textLight,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
