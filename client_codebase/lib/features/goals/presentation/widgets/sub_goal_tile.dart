import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_completion_dto.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/checkbox/app_checkbox.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class SubGoalTile extends StatelessWidget {
  const SubGoalTile({
    required this.subGoal,
    required this.siblingSubGoals,
    super.key,
  });

  final Goal subGoal;
  final List<Goal> siblingSubGoals;

  @override
  Widget build(BuildContext context) {
    final isAccessible = subGoal.isAccessible(siblingSubGoals);
    final isLocked = !isAccessible;

    return Opacity(
      opacity: isLocked ? 0.5 : 1.0,
      child: AppContainer(
        onTap: isAccessible
            ? () {
                GoalDetailRoute(goalId: subGoal.id).push<void>(context);
              }
            : null,
        backgroundColor: AppColorType.inputColor,
        child: Row(
          children: [
            _buildCheckbox(context, isLocked),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isLocked) ...[
                      const Padding(
                        padding: EdgeInsets.only(bottom: AppSpacing.xs),
                        child: AppIcon(
                          icon: Icons.lock_outline_rounded,
                          size: 14,
                          color: AppColorType.textDark,
                        ),
                      ),
                    ],
                    AppText.medium(
                      subGoal.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(right: AppSpacing.xs),
              child: AppIcon(
                icon: Icons.chevron_right_rounded,
                size: 20,
                color: AppColorType.textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCheckbox(BuildContext context, bool isLocked) {
    return AbsorbPointer(
      absorbing: isLocked,
      child: AppCheckbox(
        value: subGoal.isCompleted,
        onChanged: (value) {
          if (isLocked) return;
          final isCompleted = value ?? false;
          context.read<GoalBloc>().add(
            GoalBlocEvent.triggerGoalCompletion(
              GoalCompletionDto(
                goal: subGoal,
                isCompleted: isCompleted,
              ),
            ),
          );
        },
      ),
    );
  }
}
