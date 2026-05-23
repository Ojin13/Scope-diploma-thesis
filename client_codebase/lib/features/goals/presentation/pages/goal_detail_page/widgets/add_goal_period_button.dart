import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/usecases/dto/add_goal_period_dto.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope_design/scope_design.dart';

class AddGoalPeriodButton extends StatelessWidget {
  const AddGoalPeriodButton({required this.goal, super.key});

  final Goal goal;

  @override
  Widget build(BuildContext context) {
    final periodType = goal.isRootParent && goal.subGoals.isNotEmpty
        ? goal.subGoals.first.timePeriod.timePeriodType
        : goal.timePeriod.timePeriodType;

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      child: AppButton.text(
        text: 'Add another ${periodType.name}',
        icon: Icons.add_rounded,
        textColor: AppColorType.textLight,
        iconColor: AppColorType.textLight,
        boldText: true,
        onPressed: () {
          context.read<GoalBloc>().add(
            GoalBlocEvent.addGoalPeriod(AddGoalPeriodDto(rootGoal: goal)),
          );
        },
      ),
    );
  }
}
