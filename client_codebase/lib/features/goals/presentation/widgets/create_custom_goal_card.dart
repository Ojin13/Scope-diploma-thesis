import 'package:flutter/material.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class CreateCustomGoalCard extends StatelessWidget {
  const CreateCustomGoalCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      onTap: () {
        const GoalCreationWizardRoute().push<void>(context);
      },
      backgroundColor: AppColorType.containerDark,
      largeRadius: true,
      useDashedBorder: true,
      showBorder: true,
      borderColor: AppColorType.primaryDeep,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const AppIcon(
            icon: Icons.flag_outlined,
            size: 64,
            color: AppColorType.primary,
          ),
          const SizedBox(height: AppSpacing.sm),
          AppText.body(
            'Create custom Goal',
            textAlign: TextAlign.center,
            boldText: true,
            bigBody: true,
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: AppSpacing.sm,
              right: AppSpacing.xl,
              left: AppSpacing.xl,
              bottom: AppSpacing.smx,
            ),
            child: AppText.medium(
              'No premade goal fits your needs? Design your own goal from scratch.',
              colorType: AppColorType.textLight,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
