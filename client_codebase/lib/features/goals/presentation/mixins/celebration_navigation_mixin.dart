import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';

// host widget drives the overlay and listens to the bloc to pick up the
// pending navigation once the goal appears
mixin CelebrationNavigationMixin<T extends StatefulWidget> on State<T> {
  bool showCelebration = false;
  String? pendingGoalNavigation;

  Future<void> showCelebrationThenNavigate(String goalId) async {
    setState(() => showCelebration = true);
    await Future<void>.delayed(const Duration(milliseconds: 2500));
    if (!mounted) return;

    final goalBloc = context.read<GoalBloc>();
    if (goalBloc.state.allGoals.findById(goalId) != null) {
      GoalDetailRoute(goalId: goalId).pushReplacement(context);
    } else {
      setState(() => pendingGoalNavigation = goalId);
    }
  }

  void navigatePendingGoalIfReady() {
    if (pendingGoalNavigation == null) return;
    final goalId = pendingGoalNavigation!;
    pendingGoalNavigation = null;
    GoalDetailRoute(goalId: goalId).pushReplacement(context);
  }
}
