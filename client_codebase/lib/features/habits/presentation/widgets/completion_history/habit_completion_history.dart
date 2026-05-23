import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/habits/presentation/widgets/completion_history/bloc/habit_completion_history_bloc.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';
import 'package:scope_design/widgets/loaders/app_loader.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/tab_bars/app_tab_bar.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class HabitCompletionHistory extends StatelessWidget {
  const HabitCompletionHistory({
    required this.habitId,
    required this.isBadHabit,
    super.key,
  });
  final String habitId;

  final bool isBadHabit;

  double get monthTileSize => 42;
  double get yearTileSize => 8;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<HabitCompletionHistoryBloc>()
            ..add(HabitCompletionHistoryBlocEvent.initialize(habitId)),
      child:
          BlocBuilder<
            HabitCompletionHistoryBloc,
            HabitCompletionHistoryBlocState
          >(
            builder: (context, state) {
              final bloc = context.read<HabitCompletionHistoryBloc>();

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: AppText.body(
                          state.habit?.isBadHabit ?? false
                              ? 'Violation history'
                              : 'Completion history',
                          boldText: true,
                          bigBody: true,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.lg),
                      Expanded(
                        child: AppTabBar(
                          isShort: true,
                          hasContent: false,
                          onTabChanged: (index) {
                            final periodType = switch (index) {
                              0 => TimePeriodType.month,
                              1 => TimePeriodType.year,
                              _ => TimePeriodType.month,
                            };
                            bloc.add(
                              HabitCompletionHistoryBlocEvent.changePeriodType(
                                periodType,
                              ),
                            );
                          },
                          tabs: [
                            AppTabBarData(
                              title: 'Month',
                              tabContent: const SizedBox.shrink(),
                            ),
                            AppTabBarData(
                              title: 'Year',
                              tabContent: const SizedBox.shrink(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  _buildNavigationControls(
                    context,
                    context.watch<HabitCompletionHistoryBloc>().state,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _buildCompletionIndicators(context),
                ],
              );
            },
          ),
    );
  }

  Widget _buildCompletionIndicators(BuildContext context) {
    final state = context.watch<HabitCompletionHistoryBloc>().state;

    if (state.habit == null ||
        state.blocStatus == HabitCompletionHistoryBlocStatus.loading) {
      return const AppLoader();
    }

    if (state.blocStatus == HabitCompletionHistoryBlocStatus.error) {
      return AppText.body('Failed to load completion history');
    }

    // Set fixed height to prevent jumping when changing month/year mode
    return SizedBox(height: 270, child: _buildCompletionGrid(context, state));
  }

  Widget _buildCompletionGrid(
    BuildContext context,
    HabitCompletionHistoryBlocState state,
  ) {
    final periodType = state.selectedPeriodType;
    final selectedDate = periodType == TimePeriodType.month
        ? state.selectedDateForMonth
        : state.selectedDateForYear;
    final completionMap = state.completionMap;

    if (periodType == TimePeriodType.month) {
      return _buildMonthCompletionGrid(selectedDate, completionMap);
    } else if (periodType == TimePeriodType.year) {
      return _buildYearCompletionGrid(selectedDate, completionMap);
    }

    return const SizedBox.shrink();
  }

  Widget _buildMonthCompletionGrid(
    DateTime selectedDate,
    Map<String, bool> completionMap,
  ) {
    // Get the number of days in the selected month
    final daysInMonth = DateTime(
      selectedDate.year,
      selectedDate.month + 1,
      0,
    ).day;
    const itemsPerRow = 7;
    final remainingItems = daysInMonth % itemsPerRow;
    final spacersNeeded = remainingItems > 0 ? itemsPerRow - remainingItems : 0;

    return AppContainer(
      padding: const EdgeInsets.all(AppSpacing.xs),
      child: SizedBox(
        width: double.infinity,
        child: Center(
          child: Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              ...List.generate(daysInMonth, (index) {
                final day = index + 1;
                final date = DateTime(
                  selectedDate.year,
                  selectedDate.month,
                  day,
                );
                final dateKey = _getDateKey(date);
                final isCompleted = completionMap[dateKey] ?? false;

                return _buildDayTile(
                  day: day,
                  isCompleted: isCompleted,
                  isBadHabit: isBadHabit,
                );
              }),
              // Add invisible spacers to fill the last row to prevent
              // uneven alignment
              ...List.generate(
                spacersNeeded,
                (index) =>
                    SizedBox(width: monthTileSize, height: monthTileSize),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildYearCompletionGrid(
    DateTime selectedDate,
    Map<String, bool> completionMap,
  ) {
    final year = selectedDate.year;

    // Calculate total days in the year (handles leap years)
    final yearStart = DateTime(year);
    final nextYearStart = DateTime(year + 1);
    final daysInYear = nextYearStart.difference(yearStart).inDays;

    const itemsPerRow = 7;
    final remainingItems = daysInYear % itemsPerRow;
    final spacersNeeded = remainingItems > 0 ? itemsPerRow - remainingItems : 0;

    return SizedBox(
      width: double.infinity,
      child: Wrap(
        runSpacing: AppSpacing.xs,
        spacing: AppSpacing.xs,
        children: [
          ...List.generate(daysInYear, (index) {
            final date = yearStart.add(Duration(days: index));
            final dateKey = _getDateKey(date);
            final isCompleted = completionMap[dateKey] ?? false;

            return _buildYearDayTile(
              isCompleted: isCompleted,
              isBadHabit: isBadHabit,
            );
          }),
          // Add invisible spacers to fill the last row to prevent
          // uneven alignment
          ...List.generate(
            spacersNeeded,
            (index) => SizedBox(width: yearTileSize, height: yearTileSize),
          ),
        ],
      ),
    );
  }

  String _getDateKey(DateTime date) {
    // Use ISO format (YYYY-MM-DD) as key for consistent date comparison
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  Widget _buildDayTile({
    required int day,
    required bool isCompleted,
    required bool isBadHabit,
  }) {
    return AppContainer(
      backgroundColor: isCompleted
          ? isBadHabit
                ? AppColorType.errorTransparent
                : AppColorType.primaryTransparent
          : AppColorType.containerDark,
      width: monthTileSize,
      height: monthTileSize,
      showBorder: true,
      borderWidth: 1,
      borderColor: isCompleted
          ? isBadHabit
                ? AppColorType.errorLight
                : AppColorType.primary
          : AppColorType.containerDecoration,
      child: Center(
        child: AppText.medium(
          day.toString(),
          colorType: isCompleted
              ? isBadHabit
                    ? AppColorType.errorLight
                    : AppColorType.primary
              : AppColorType.textLight,
          boldText: true,
        ),
      ),
    );
  }

  Widget _buildYearDayTile({
    required bool isCompleted,
    required bool isBadHabit,
  }) {
    return AppContainer(
      backgroundColor: isCompleted
          ? isBadHabit
                ? AppColorType.errorTransparent
                : AppColorType.primaryTransparent
          : AppColorType.secondaryTransparent,
      width: yearTileSize,
      height: yearTileSize,
      showBorder: isCompleted,
      borderWidth: 1,
      customRadius: 2,
      borderColor: isCompleted
          ? isBadHabit
                ? AppColorType.errorLight
                : AppColorType.primary
          : AppColorType.containerDecoration,
    );
  }

  Widget _buildNavigationControls(
    BuildContext context,
    HabitCompletionHistoryBlocState state,
  ) {
    final bloc = context.read<HabitCompletionHistoryBloc>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: AppText.body(
            state.periodLabel.isEmpty ? 'Loading...' : state.periodLabel,
            colorType: AppColorType.primary,
            maxLines: 1,
            overflow: TextOverflow.fade,
            softWrap: false,
            boldText: true,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Row(
          children: [
            AppButton.text(
              text: 'Previous',
              textColor: AppColorType.textLight,
              iconColor: AppColorType.textLight,
              overlayColor: AppColorType.textDark,
              icon: Icons.chevron_left_rounded,
              smallText: true,
              boldText: true,
              disabled: !state.canNavigatePrev,
              onPressed: () {
                bloc.add(
                  const HabitCompletionHistoryBlocEvent.navigateToPrevious(),
                );
              },
            ),
            const SizedBox(width: AppSpacing.sm),
            AppButton.text(
              text: 'Next',
              textColor: AppColorType.textLight,
              iconColor: AppColorType.textLight,
              overlayColor: AppColorType.textDark,
              boldText: true,
              icon: Icons.chevron_right_rounded,
              iconOnRight: true,
              smallText: true,
              disabled: !state.canNavigateNext,
              onPressed: () {
                bloc.add(
                  const HabitCompletionHistoryBlocEvent.navigateToNext(),
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}
