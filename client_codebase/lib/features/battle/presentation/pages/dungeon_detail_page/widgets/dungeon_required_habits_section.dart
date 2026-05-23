import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/battle/presentation/pages/dungeon_detail_page/bloc/dungeon_detail_bloc.dart';
import 'package:scope/features/goals/domain/usecases/dto/activate_goal_linked_habit_dto.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/presentation/global_bloc/habit_bloc.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope/features/soldiers/domain/services/soldier_class_service.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class DungeonRequiredHabitsSection extends StatelessWidget {
  const DungeonRequiredHabitsSection({required this.state, super.key});

  final DungeonDetailState state;

  @override
  Widget build(BuildContext context) {
    if (state.requiredPremadeHabitIds.isEmpty) {
      return const SizedBox.shrink();
    }

    // Read premade habit data from the dungeon bloc state (loaded once). Read user habits
    // reactively from the global HabitBloc.
    return BlocBuilder<HabitBloc, HabitBlocState>(
      builder: _buildContent,
    );
  }

  Widget _buildContent(BuildContext context, HabitBlocState habitState) {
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
              'Required habit companions',
              boldText: true,
              colorType: AppColorType.textLight,
            ),
            const SizedBox(width: AppSpacing.xxs),
            const AppTooltip(
              message:
                  'Dungeons require specific habit companions to fight '
                  'alongside you. Make sure to activate the required habits '
                  'so your companions can join the battle.',
              iconColor: AppColorType.textLight,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        AppText.medium(
          'Dungeons allows you to enter only with specific habit companions. '
          'These habit companions belong to the habits you picked up during '
          'the completion of this goal.',
          colorType: AppColorType.textDark,
        ),
        const SizedBox(height: AppSpacing.sm),
        for (final premadeId in state.requiredPremadeHabitIds)
          _buildHabitTile(context, premadeId, habitState.habits),
      ],
    );
  }

  Widget _buildHabitTile(
    BuildContext context,
    String premadeHabitId,
    List<Habit> userHabits,
  ) {
    final premadeHabit = state.premadeHabits[premadeHabitId];

    if (premadeHabit == null) {
      return Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.xs),
        child: AppContainer(
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: Row(
            children: [
              const AppIcon(
                icon: Icons.hourglass_empty_rounded,
                size: 32,
                color: AppColorType.textLight,
              ),
              const SizedBox(width: AppSpacing.sm),
              AppText.body('Loading...', colorType: AppColorType.textLight),
            ],
          ),
        ),
      );
    }

    final userHabit = userHabits.firstWhereOrNull(
      (h) => h.premadeHabitId == premadeHabitId && !h.isDeleted,
    );
    final isActive = userHabit != null;
    final soldier = userHabit?.soldier;
    final bloc = context.read<DungeonDetailBloc>();

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: AppContainer(
        padding: const EdgeInsets.all(AppSpacing.sm),
        onTap: () {
          // User already has the habit: go straight to its soldier detail. Otherwise route to the
          // premade detail page so they can clone / adopt it first.
          if (userHabit != null) {
            SoldierDetailRoute(habitId: userHabit.id).push<void>(context);
          } else {
            PremadeHabitDetailRoute(
              premadeHabitId: premadeHabitId,
              isFromCache: false,
              linkToGoalId: bloc.goalId,
            ).push<void>(context);
          }
        },
        child: Row(
          children: [
            _buildSoldierImage(soldier),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.body(
                    premadeHabit.name,
                    boldText: true,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  if (soldier != null && !soldier.isDeleted)
                    AppText.small(
                      '${SoldierClassService.getName(soldier.soldierClass)}'
                      ' · Level ${soldier.level}',
                      colorType: AppColorType.textLight,
                    )
                  else
                    AppText.small(
                      'Not activated',
                      colorType: AppColorType.textLight,
                    ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            if (isActive)
              _buildActiveBadge()
            else
              _buildCreateAction(context, premadeHabitId),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveBadge() {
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
  }

  Widget _buildSoldierImage(Soldier? soldier) {
    final hasImage =
        soldier != null && !soldier.isDeleted && soldier.imagePath.isNotEmpty;

    return AppContainer(
      width: 40,
      height: 40,
      backgroundColor: AppColorType.inputColor,
      child: hasImage
          ? ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.smallRadius),
              child: Image.asset(soldier.imagePath, fit: BoxFit.cover),
            )
          : const AppIcon(
              icon: Icons.person_rounded,
              color: AppColorType.textLight,
            ),
    );
  }

  Widget _buildCreateAction(BuildContext context, String premadeHabitId) {
    final bloc = context.read<DungeonDetailBloc>();
    return AppButton.smallPrimary(
      text: 'Create',
      icon: Icons.add_rounded,
      smallText: true,
      onPressed: () {
        context.read<GoalBloc>().add(
          GoalBlocEvent.activateLinkedHabit(
            ActivateGoalLinkedHabitDto(
              goalId: bloc.goalId,
              premadeHabitId: premadeHabitId,
            ),
          ),
        );
      },
    );
  }
}
