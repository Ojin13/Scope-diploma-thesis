import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_completion_dto.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope_design/scope_design.dart';

class GoalCheckbox extends StatelessWidget {
  const GoalCheckbox({
    required this.goal,
    super.key,
    this.largeCheckbox = false,
  });

  final Goal goal;
  final bool largeCheckbox;

  @override
  Widget build(BuildContext context) {
    return AppCheckbox(
      value: goal.isCompleted,
      largeCheckbox: largeCheckbox,
      onChanged: (value) {
        final isCompleted = value ?? false;

        context.read<GoalBloc>().add(
          GoalBlocEvent.triggerGoalCompletion(
            GoalCompletionDto(
              goal: goal,
              isCompleted: isCompleted,
            ),
          ),
        );
      },
    );
  }
}
