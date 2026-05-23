import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/services/early_sub_goal_unlock_service.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/cubit/early_unlock_cubit.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/delete_goal_flow.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/add_goal_period_button.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_child_periods_section.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_detail_header.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_dungeon_section.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_period_slot.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_sub_goals_list.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/context_menu/app_context_menu_button.dart';

const String _goalHeroImageAsset =
    'lib/app/assets/images/goals/goal_background.png';

class GoalDetailPage extends StatelessWidget {
  const GoalDetailPage({required this.goalId, super.key});
  final String goalId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => EarlyUnlockCubit(
        earlySubGoalUnlockService: getIt<EarlySubGoalUnlockService>(),
      ),
      child: BlocBuilder<GoalBloc, GoalBlocState>(
        builder: (context, state) {
          final goal = state.allGoals.findById(goalId);

          if (goal == null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (context.mounted && context.canPop()) context.pop();
            });
            return Scaffold(
              body: Center(child: AppText.body('Goal not found')),
            );
          }

          final isCustomGoal = goal.premadeGoalId == null;

          return PageRoot(
            title: goal.name,
            smallAppBar: true,
            smallAppBarSubTitle: 'Goal detail',
            includePadding: false,
            actions: [_buildContextMenu(context, goal, isCustomGoal)],
            body: CustomScrollView(
              slivers: _buildBodySlivers(goal, isCustomGoal),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContextMenu(
    BuildContext context,
    Goal goal,
    bool isCustomGoal,
  ) {
    return AppContextMenuButton(
      buttonIcon: Icons.more_vert_rounded,
      items: [
        if (isCustomGoal)
          AppContextMenuItem(
            value: 'edit',
            icon: Icons.edit_rounded,
            label: 'Edit goal',
          ),
        if (!isCustomGoal && goal.premadeGoalId != null)
          AppContextMenuItem(
            value: 'editSettings',
            icon: Icons.settings_rounded,
            label: 'Edit settings',
          ),
        AppContextMenuItem(
          value: 'newJournalEntry',
          icon: Icons.edit_note_rounded,
          label: 'New journal entry',
        ),
        AppContextMenuItem(
          value: 'delete',
          icon: Icons.delete_outline_rounded,
          label: 'Delete goal',
          labelColor: AppColorType.errorLight,
        ),
      ],
      onItemSelected: (value) {
        switch (value) {
          case 'edit':
            CustomGoalSettingsRoute(goalId: goal.id).push<void>(context);
          case 'editSettings':
            PremadeGoalDetailRoute(
              premadeGoalId: goal.rootGoal.premadeGoalId!,
            ).push<void>(context);
          case 'newJournalEntry':
            CreateJournalEntryRoute.fromTimePeriod(
              timePeriod: goal.timePeriod,
              goalId: goal.id,
            ).push<void>(context);
          case 'delete':
            unawaited(confirmAndDeleteGoal(context, goal));
        }
      },
    );
  }

  // lazy sliver list handles goals with many periods
  List<Widget> _buildBodySlivers(Goal goal, bool isCustomGoal) {
    const pagePadding = EdgeInsets.symmetric(horizontal: AppSpacing.md);

    // unstyled sub-goals inherit the nearest ancestor's image
    final heroAsset = isCustomGoal
        ? _goalHeroImageAsset
        : _resolveInheritedImagePath(goal);

    return [
      if (heroAsset != null)
        SliverToBoxAdapter(child: _buildHeroImage(heroAsset)),
      ..._buildContentSlivers(goal, pagePadding: pagePadding),
      const SliverToBoxAdapter(
        child: SizedBox(height: AppSpacing.xxl * 2),
      ),
    ];
  }

  List<Widget> _buildContentSlivers(
    Goal goal, {
    required EdgeInsets pagePadding,
  }) {
    final childPeriodType = _getCustomChildPeriodType(goal);
    final showChildPeriods = childPeriodType != null;
    final periodSubGoals = showChildPeriods
        ? goal.subGoals
              .where((g) => g.timePeriod.timePeriodType == childPeriodType)
              .toList()
        : const <Goal>[];
    final periodStarts = showChildPeriods
        ? GoalChildPeriodsSection.generatePeriodsFor(goal)
        : const <DateTime>[];

    return [
      SliverToBoxAdapter(
        child: Padding(
          padding: pagePadding,
          child: GoalDetailHeader(
            goal: goal,
            hasChildPeriodList: showChildPeriods,
          ),
        ),
      ),
      if (showChildPeriods && periodStarts.isNotEmpty)
        SliverPadding(
          padding: pagePadding,
          sliver: SliverList.builder(
            itemCount: periodStarts.length,
            itemBuilder: (context, index) {
              final periodStart = periodStarts[index];
              return GoalPeriodSlot(
                key: ValueKey('period-${periodStart.toIso8601String()}'),
                periodStart: periodStart,
                periodType: childPeriodType,
                parentGoal: goal,
                existingSubGoal: GoalChildPeriodsSection.matchSubGoalForPeriod(
                  periodSubGoals,
                  periodStart,
                ),
                siblingSubGoals: periodSubGoals,
              );
            },
          ),
        ),
      SliverToBoxAdapter(
        child: Padding(
          padding: pagePadding,
          child: _buildFooter(goal),
        ),
      ),
    ];
  }

  Widget _buildFooter(Goal goal) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.sm),
        GoalSubGoalsList(goal: goal, mode: GoalSubGoalsListMode.top),
        GoalDungeonSection(goal: goal),
        if (goal.premadeGoalId == null &&
            !goal.isCompleted &&
            goal.parentGoal == null)
          AddGoalPeriodButton(goal: goal),
      ],
    );
  }

  // multi-period roots use their own type, single-period roots step down
  TimePeriodType? _getCustomChildPeriodType(Goal goal) {
    if (goal.premadeGoalId != null) return null;
    if (goal.isRootParent) return goal.timePeriod.timePeriodType;
    return goal.timePeriod.timePeriodType.childPeriodType;
  }

  String? _resolveInheritedImagePath(Goal goal) {
    Goal? current = goal;
    while (current != null) {
      if (current.imagePath != null) return current.imagePath;
      current = current.parentGoal;
    }
    return null;
  }

  Widget _buildHeroImage(String assetPath) {
    return FadingEdge(
      isVertical: true,
      fadeStart: false,
      fadeFraction: 0.5,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return AppImage.asset(
            assetPath: assetPath,
            width: constraints.maxWidth,
            fit: BoxFit.fitWidth,
          );
        },
      ),
    );
  }
}
