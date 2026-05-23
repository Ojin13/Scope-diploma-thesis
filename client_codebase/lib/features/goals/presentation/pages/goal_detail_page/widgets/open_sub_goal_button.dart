import 'package:flutter/material.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';

class OpenSubGoalButton extends StatelessWidget {
  const OpenSubGoalButton({required this.subGoal, super.key});

  final Goal subGoal;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: AppButton.largePrimary(
        text: 'Open sub-goal',
        icon: Icons.arrow_forward_rounded,
        fullWidth: true,
        onPressed: () {
          GoalDetailRoute(goalId: subGoal.id).push<void>(context);
        },
      ),
    );
  }
}
