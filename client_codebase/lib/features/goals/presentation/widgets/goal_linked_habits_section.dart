import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal_search.dart';
import 'package:scope/features/goals/domain/services/goal_habit_status_service.dart';
import 'package:scope/features/goals/domain/usecases/dto/activate_goal_linked_habit_dto.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/services/habit_icon_service.dart';
import 'package:scope/features/habits/presentation/extensions/habit_category_type_extensions.dart';
import 'package:scope/features/habits/presentation/global_bloc/habit_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

// only shows habits on this goal, not on sub-goals
class GoalLinkedHabitsSection extends StatelessWidget {
  const GoalLinkedHabitsSection({required this.goal, super.key});

  final Goal goal;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GoalBloc, GoalBlocState>(
      builder: (context, goalState) {
        return BlocBuilder<HabitBloc, HabitBlocState>(
          builder: (context, habitState) {
            return _buildContent(context, goalState, habitState);
          },
        );
      },
    );
  }

  Widget _buildContent(
    BuildContext context,
    GoalBlocState goalState,
    HabitBlocState habitState,
  ) {
    final premadeGoal = _findMatchingPremadeGoal(goalState);
    if (premadeGoal == null) {
      return const SizedBox.shrink();
    }

    final connectedHabitIds = goal.connectedHabits.map((h) => h.id).toSet();

    final habitEntries = <_HabitEntry>[];
    for (final premadeHabit in premadeGoal.connectedHabits) {
      final status = GoalHabitStatusService.determineStatus(
        premadeHabit: premadeHabit,
        userHabits: habitState.habits,
        connectedHabitIds: connectedHabitIds,
      );

      final userHabit = habitState.habits.firstWhereOrNull(
        (h) => h.premadeHabitId == premadeHabit.id && !h.isDeleted,
      );

      habitEntries.add(
        _HabitEntry(
          premadeHabit: premadeHabit,
          goalId: goal.id,
          status: status,
          userHabitId: userHabit?.id,
        ),
      );
    }

    if (habitEntries.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const AppIcon(
              icon: Icons.link_rounded,
              color: AppColorType.primary,
              size: AppSpacing.mdx,
            ),
            const SizedBox(width: AppSpacing.xs),
            AppText.medium(
              'New habits to adopt',
              boldText: true,
              colorType: AppColorType.textLight,
            ),
            const SizedBox(width: AppSpacing.xxs),
            const AppTooltip(
              message:
                  'Some goals contain so called dungeons. Dungeons are premade battles where you can fight only along side habit companions that are directly tied to the specific goal. So make sure to focus on the required goal habits, to increase you changes of beating the goal dungeons.',
              iconColor: AppColorType.textLight,
            ),
          ],
        ),
        const SizedBox(width: AppSpacing.xs),
        AppText.medium(
          'This goal requires you to setup the following habits to increase your chances for success. You will need these required habits in the goal dungeons so to progress so dont ignore them!',
          colorType: AppColorType.textDark,
        ),
        const SizedBox(height: AppSpacing.sm),
        ...habitEntries.map((entry) => _buildHabitTile(context, entry)),
      ],
    );
  }

  PremadeGoal? _findMatchingPremadeGoal(GoalBlocState state) {
    if (goal.premadeGoalId == null) return null;
    return state.premadeGoals.findById(goal.premadeGoalId!);
  }

  Widget _buildHabitTile(BuildContext context, _HabitEntry entry) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: AppContainer(
        padding: const EdgeInsets.all(AppSpacing.sm),
        onTap: () => _onTileTapped(context, entry),
        child: Row(
          children: [
            AppIcon(
              icon: HabitIconService.getIconData(
                entry.premadeHabit.habitIcon,
              ),
              size: 32,
              color: AppColorType.ternary,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.body(
                    entry.premadeHabit.name,
                    boldText: true,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  AppText.small(
                    entry.premadeHabit.categoryType.displayName,
                    colorType: AppColorType.textLight,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            _buildStatusAction(context, entry),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusAction(BuildContext context, _HabitEntry entry) {
    switch (entry.status) {
      case GoalHabitStatus.activeForGoal:
        return AppContainer(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.smx,
            vertical: AppSpacing.xs,
          ),
          backgroundColor: AppColorType.primaryTransparent,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppIcon(
                icon: Icons.check_rounded,
                size: 14,
                color: AppColorType.primary,
              ),
              const SizedBox(width: AppSpacing.xs),
              AppText.small(
                'Active',
                colorType: AppColorType.primary,
                boldText: true,
              ),
            ],
          ),
        );
      case GoalHabitStatus.alreadyHaveHabit:
        return AppButton.smallPrimary(
          text: 'Link',
          icon: Icons.link_rounded,
          smallText: true,
          onPressed: () => _linkExistingHabit(context, entry),
        );
      case GoalHabitStatus.notActivated:
        return AppButton.smallPrimary(
          text: 'Set Up',
          icon: Icons.add_rounded,
          smallText: true,
          onPressed: () => _onTileTapped(context, entry),
        );
    }
  }

  // owned habit jumps to detail, unowned goes to the premade detail to clone
  void _onTileTapped(BuildContext context, _HabitEntry entry) {
    if (entry.userHabitId != null) {
      HabitDetailRoute(habitId: entry.userHabitId!).push<void>(context);
      return;
    }
    PremadeHabitDetailRoute(
      premadeHabitId: entry.premadeHabit.id,
      isFromCache: false,
      linkToGoalId: entry.goalId,
    ).push<void>(context);
  }

  void _linkExistingHabit(BuildContext context, _HabitEntry entry) {
    context.read<GoalBloc>().add(
      GoalBlocEvent.activateLinkedHabit(
        ActivateGoalLinkedHabitDto(
          goalId: entry.goalId,
          premadeHabitId: entry.premadeHabit.id,
        ),
      ),
    );
  }
}

class _HabitEntry {
  const _HabitEntry({
    required this.premadeHabit,
    required this.goalId,
    required this.status,
    required this.userHabitId,
  });
  final PremadeHabit premadeHabit;
  final String goalId;
  final GoalHabitStatus status;

  // null when the user has not adopted the habit yet
  final String? userHabitId;
}
