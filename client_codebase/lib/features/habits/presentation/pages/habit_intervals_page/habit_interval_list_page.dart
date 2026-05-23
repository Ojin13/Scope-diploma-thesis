import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/habits/presentation/pages/habit_intervals_page/bloc/habit_interval_list_bloc.dart';
import 'package:scope/features/habits/presentation/widgets/interval_card/habit_interval_card.dart';
import 'package:scope/features/habits/presentation/widgets/unit_selector/bloc/habit_units_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class HabitIntervalListPage extends StatelessWidget {
  const HabitIntervalListPage({required this.habitId, super.key});

  final String habitId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (blocContext) =>
              getIt<HabitIntervalListBloc>()
                ..add(HabitIntervalListBlocEvent.watchHabit(habitId)),
        ),
        BlocProvider(create: (blocContext) => getIt<HabitUnitsBloc>()),
      ],
      child: BlocBuilder<HabitIntervalListBloc, HabitIntervalListBlocState>(
        builder: (context, state) {
          return PageRoot(
            title: 'Interval history',
            smallAppBarSubTitle: state.habit?.name ?? '',
            smallAppBar: true,
            body: _buildPageBlocStateTree(state, context),
          );
        },
      ),
    );
  }

  Widget _buildPageBlocStateTree(
    HabitIntervalListBlocState state,
    BuildContext context,
  ) {
    switch (state.blocStatus) {
      case HabitIntervalListBlocStatus.loading:
        return _buildLoadingBody();
      case HabitIntervalListBlocStatus.error:
        return _buildErrorBody(context);
      case HabitIntervalListBlocStatus.loaded:
        return _buildIntervalListPage(state, context);
    }
  }

  Widget _buildIntervalListPage(
    HabitIntervalListBlocState state,
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.sm),
        if (state.intervals.isEmpty) ...[
          _buildNoIntervalsFound(),
        ] else ...[
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              const AppIcon(icon: Icons.calendar_today_rounded),
              const SizedBox(width: AppSpacing.sm),
              AppText.body(
                'What is a habit interval?',
                boldText: true,
                bigBody: true,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          AppText.body(
            "Everytime you edit the habit's settings related to its frequency, schedule or goal, a new interval is created. This allows to preserve the habit evolution over-time and the habit streaks accurately.",
            colorType: AppColorType.textLight,
          ),
          const SizedBox(height: AppSpacing.lg),
          Expanded(
            child: ListView.builder(
              itemCount: state.intervals.length,
              itemBuilder: (context, index) {
                final interval = state.intervals[index];
                return HabitIntervalCard(
                  key: ValueKey(interval.id),
                  interval: interval,
                  habitUnit: state.habit!.habitUnit,
                );
              },
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildNoIntervalsFound() {
    return Expanded(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AppIcon(
              icon: Icons.calendar_today,
              size: 64,
              color: AppColorType.textLight,
            ),
            const SizedBox(height: AppSpacing.md),
            AppText.body(
              'No intervals found.',
              colorType: AppColorType.textLight,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorBody(BuildContext context) {
    return Center(
      child: TryAgainPlaceholder(
        message: 'Error loading habit intervals',
        onTryAgain: () {
          context.read<HabitIntervalListBloc>().add(
            HabitIntervalListBlocEvent.watchHabit(habitId),
          );
        },
      ),
    );
  }

  Widget _buildLoadingBody() {
    return const Center(
      child: AppLoader(loadingMessage: 'Loading habit intervals'),
    );
  }
}
