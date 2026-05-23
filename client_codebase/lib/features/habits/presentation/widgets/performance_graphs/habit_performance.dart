import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/habits/presentation/widgets/performance_graphs/bloc/habit_performance_bloc.dart';
import 'package:scope/features/habits/presentation/widgets/performance_graphs/habit_performance_page_view.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';

class HabitPerformance extends StatelessWidget {
  const HabitPerformance({required this.habitId, super.key});
  final String habitId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<HabitPerformanceBloc>()
            ..add(HabitPerformanceBlocEvent.initialize(habitId)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppText.body('Habit Performance', boldText: true, bigBody: true),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          BlocBuilder<HabitPerformanceBloc, HabitPerformanceBlocState>(
            builder: (context, state) {
              return AppTabBar(
                hasContent: false,
                bellowContent: Column(
                  children: [
                    const SizedBox(height: AppSpacing.sm),
                    SizedBox(
                      width: double.infinity,
                      child: _buildPerformanceControls(state),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _buildContent(state),
                  ],
                ),
                onTabChanged: (index) {
                  final periodType = switch (index) {
                    0 => TimePeriodType.week,
                    1 => TimePeriodType.month,
                    2 => TimePeriodType.year,
                    _ => TimePeriodType.week,
                  };
                  context.read<HabitPerformanceBloc>().add(
                    HabitPerformanceBlocEvent.changePeriodType(periodType),
                  );
                },
                tabs: [
                  AppTabBarData(title: 'Week'),
                  AppTabBarData(title: 'Month'),
                  AppTabBarData(title: 'Year'),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildContent(HabitPerformanceBlocState state) {
    if (state.blocStatus == HabitPerformanceBlocStatus.loading) {
      return const Center(child: AppLoader());
    }

    if (state.blocStatus == HabitPerformanceBlocStatus.error) {
      return Center(
        child: AppText.body(
          'Failed to load performance data',
          colorType: AppColorType.error,
        ),
      );
    }

    switch (state.chartType) {
      case HabitPerformanceChartType.line:
        return HabitPerformancePageView(
          key: ValueKey(state.selectedPeriodType),
          periodType: state.selectedPeriodType,
          pageIndex: state.activePageIndex,
          maxY: state.activeSharedMaxY,
          habitUnitName: state.unitName ?? '',
        );
      case HabitPerformanceChartType.bar:
        return const SizedBox.shrink();
    }
  }

  Widget _buildPerformanceControls(HabitPerformanceBlocState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.medium(
          state.periodLabel.isEmpty ? 'Loading...' : state.periodLabel,
          colorType: AppColorType.textPrimary,
          maxLines: 1,
          overflow: TextOverflow.fade,
          softWrap: false,
          boldText: true,
        ),
        _buildPerformanceStatistics(state),
      ],
    );
  }

  Widget _buildPerformanceStatistics(HabitPerformanceBlocState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (state.blocStatus == HabitPerformanceBlocStatus.loaded) ...[
          const SizedBox(height: AppSpacing.xs),
          AppText.medium(
            '${_formatNumber(state.totalCompletions)} ${state.unitName ?? ''} in total',
            colorType: AppColorType.textLight,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.xs),
          AppText.medium(
            '${_formatNumber(state.averagePerDay)} ${state.unitName ?? ''} / day on Average',
            colorType: AppColorType.textLight,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ],
    );
  }

  String _formatNumber(double value) {
    if (value == value.toInt()) {
      return value.toInt().toString();
    }
    return value.toStringAsFixed(1);
  }
}
