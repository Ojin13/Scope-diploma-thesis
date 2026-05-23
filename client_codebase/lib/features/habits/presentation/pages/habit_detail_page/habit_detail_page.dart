import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_with_status.dart';
import 'package:scope/features/habits/domain/services/habit_icon_service.dart';
import 'package:scope/features/habits/presentation/pages/habit_detail_page/bloc/habit_detail_bloc.dart';
import 'package:scope/features/habits/presentation/widgets/completion_history/habit_completion_history.dart';
import 'package:scope/features/habits/presentation/widgets/habit_completion_card.dart';
import 'package:scope/features/habits/presentation/widgets/habit_metadata_card.dart';
import 'package:scope/features/habits/presentation/widgets/habit_soldier_card.dart';
import 'package:scope/features/habits/presentation/widgets/habit_stats_section.dart';
import 'package:scope/features/habits/presentation/widgets/habit_streak_card.dart';
import 'package:scope/features/habits/presentation/widgets/habit_timer_pill.dart';
import 'package:scope/features/habits/presentation/widgets/performance_graphs/habit_performance.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class HabitDetailPage extends StatelessWidget {
  const HabitDetailPage({required this.habitId, super.key});
  final String habitId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (blocContext) =>
          getIt<HabitDetailBloc>()
            ..add(HabitDetailBlocEvent.watchHabit(habitId)),
      child: BlocConsumer<HabitDetailBloc, HabitDetailBlocState>(
        listenWhen: (previous, current) =>
            previous.blocStatus != HabitDetailBlocStatus.error &&
            current.blocStatus == HabitDetailBlocStatus.error,
        listener: (context, state) {
          if (context.canPop()) {
            context.pop();
          }
        },
        builder: (context, state) {
          return PageRoot(
            title: '',
            smallAppBar: true,
            actions: state.habitForDate != null
                ? _buildAppbarActions(context, state.habitForDate!.habit)
                : [],
            body: _buildPageBlocStateTree(state, context),
          );
        },
      ),
    );
  }

  Widget _buildPageBlocStateTree(
    HabitDetailBlocState state,
    BuildContext context,
  ) {
    switch (state.blocStatus) {
      case HabitDetailBlocStatus.loading:
        return _buildLoadingBody();
      case HabitDetailBlocStatus.error:
        return const SizedBox.shrink();
      case HabitDetailBlocStatus.loaded:
        return _buildHabitDetailPage(state, context);
    }
  }

  Widget _buildHabitDetailPage(
    HabitDetailBlocState state,
    BuildContext context,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHabitDetailHeaderSection(state.habitForDate!),
          const SizedBox(height: AppSpacing.md),
          HabitTimerPill(
            habitId: habitId,
            customBackgroundColor: AppColorType.containerDark,
          ),
          HabitCompletionCard(state: state),
          const SizedBox(height: AppSpacing.lg),
          HabitSoldierCard(habit: state.habitForDate!.habit),
          const SizedBox(height: AppSpacing.sm),
          HabitStreakCard(
            habitInTime: state.habitForDate!,
            totalCompletions: state.totalCompletions ?? 0.0,
            currentStreak: state.currentStreak ?? 0,
            longestStreak: state.longestStreak ?? 0,
            longestStreakIntervalType: state.longestStreakIntervalType,
          ),
          HabitMetadataCard(habitInTime: state.habitForDate!),
          const SizedBox(height: AppSpacing.md),
          HabitStatsSection.fromHabit(state.habitForDate!.habit),

          if (!state.habitForDate!.habit.isBadHabit) ...[
            const SizedBox(height: AppSpacing.md),
            HabitPerformance(habitId: habitId),
          ],
          const SizedBox(height: AppSpacing.mdx),
          HabitCompletionHistory(
            habitId: habitId,
            isBadHabit: state.habitForDate?.habit.isBadHabit ?? false,
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingBody() {
    return const Center(child: AppLoader(loadingMessage: 'Loading habit'));
  }

  Widget _buildHabitDetailHeaderSection(HabitWithStatus habitInTime) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.heading(
          null,
          textSpan: TextSpan(
            children: [
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.sm),
                  child: AppIcon(
                    icon: HabitIconService.getIconData(
                      habitInTime.habit.habitIcon,
                    ),
                    size: 30,
                    color: AppColorType.ternary,
                  ),
                ),
              ),
              TextSpan(text: habitInTime.habit.name),
            ],
          ),
        ),
        if (habitInTime.habit.description.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xs),
          AppText.body(
            habitInTime.habit.description,
            colorType: AppColorType.textLight,
          ),
        ],
      ],
    );
  }

  List<Widget> _buildAppbarActions(BuildContext context, Habit habit) {
    return [
      if (!habit.isBadHabit) ...[
        // Disable intervals for bad habits
        AppIconButton(
          size: AppSpacing.lg,
          iconColor: AppColorType.textPrimary,
          icon: Icons.history_rounded,
          onPressed: () {
            HabitIntervalListRoute(habitId: habit.id).push<void>(context);
          },
        ),
      ],
      AppIconButton(
        size: AppSpacing.lg,
        iconColor: AppColorType.textPrimary,
        icon: Icons.checklist_rounded,
        onPressed: () {
          HabitLogListRoute(habitId: habit.id).push<void>(context);
        },
      ),

      const SizedBox(width: AppSpacing.sm),

      AppIconButton(
        size: AppSpacing.lg,
        iconColor: AppColorType.textPrimary,
        icon: Icons.mode_edit_outline_rounded,
        onPressed: () {
          if (habit.premadeHabitId != null && !habit.isPublished) {
            PremadeHabitDetailRoute(
              premadeHabitId: habit.premadeHabitId!,
              isFromCache: false,
            ).push<void>(context);
          } else {
            ModifyHabitRoute(existingHabitId: habit.id).push<void>(context);
          }
        },
      ),
    ];
  }
}
