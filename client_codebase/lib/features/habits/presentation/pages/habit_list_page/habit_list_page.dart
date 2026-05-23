import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/checklist/presentation/widgets/checklist_progress_banner.dart';
import 'package:scope/features/habits/domain/models/habit_status.dart';
import 'package:scope/features/habits/domain/models/habit_with_status.dart';
import 'package:scope/features/habits/presentation/pages/habit_list_page/bloc/habit_timeline_bloc.dart';
import 'package:scope/features/habits/presentation/widgets/habit_card.dart';
import 'package:scope/features/habits/presentation/widgets/no_habit_placeholder.dart';
import 'package:scope/features/timeline/presentation/global_bloc/timeline_bloc.dart';
import 'package:scope/features/timeline/presentation/widgets/day_pager.dart';
import 'package:scope/features/wishlist/presentation/widgets/silver_amount.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class HabitListPage extends StatefulWidget {
  const HabitListPage({super.key});

  @override
  State<HabitListPage> createState() => _HabitListPageState();
}

class _HabitListPageState extends State<HabitListPage> {
  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: 'Habit list',
      includePadding: false,
      actions: _buildAppbarActions(context),
      body: BlocBuilder<HabitTimelineBloc, HabitTimelineBlocState>(
        builder: (context, timelineState) {
          return _buildBody(timelineState);
        },
      ),
    );
  }

  Widget _buildBody(HabitTimelineBlocState timelineState) {
    return Column(
      children: [
        const ChecklistProgressBanner(),
        switch (timelineState.blocStatus) {
          HabitTimelineBlocStatus.loading => _buildLoadingBody(),
          HabitTimelineBlocStatus.loaded => _buildHabitListing(timelineState),
          HabitTimelineBlocStatus.error => _buildErrorBody(),
        },
      ],
    );
  }

  Widget _buildLoadingBody() {
    return _buildCenterWrapper(const AppLoader());
  }

  Widget _buildErrorBody() {
    return _buildCenterWrapper(
      TryAgainPlaceholder(
        message: 'Error loading habits',
        onTryAgain: () {
          context.read<HabitTimelineBloc>().add(
            const HabitTimelineBlocEvent.watchHabits(),
          );
        },
      ),
    );
  }

  Widget _buildCenterWrapper(Widget child) {
    return Expanded(child: Center(child: child));
  }

  Widget _buildNoHabitsPlaceholder(bool hasAnyHabits) {
    return _buildCenterWrapper(NoHabitPlaceholder(hasAnyHabits: hasAnyHabits));
  }

  Widget _buildHabitListing(HabitTimelineBlocState state) {
    final habitSections = [
      GoalIntervalType.perDay,
      GoalIntervalType.perWeek,
      GoalIntervalType.perMonth,
    ];

    final habitsInTime = state.habitsForDate;
    final isSearching = state.searchQuery.isNotEmpty;
    final searchResults = state.searchResults;

    if (state.allHabits.isEmpty) {
      return _buildNoHabitsPlaceholder(false);
    }

    return Expanded(
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.xs),
          _buildSearchBar(),
          if (isSearching) ...[
            if (searchResults.isEmpty)
              _buildNoResults()
            else
              _buildSearchResults(searchResults: searchResults),
          ] else ...[
            if (habitsInTime.isNotEmpty) ...[
              _buildHabitSections(
                habitSections: habitSections,
                habitsInTime: habitsInTime,
              ),
            ] else ...[
              _buildNoHabitsPlaceholder(state.allHabits.isNotEmpty),
            ],

            _buildNavigationControl(),
          ],
        ],
      ),
    );
  }

  Widget _buildNavigationControl() {
    return AppContainer(
      largeRadius: true,
      roundBL: false,
      roundBR: false,
      child: DayPager(initialDate: MockableDate.localNow()),
    );
  }

  Widget _buildSearchResults({required List<HabitWithStatus> searchResults}) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: AppSpacing.md,
              right: AppSpacing.md,
              top: AppSpacing.md,
            ),
            child: AppText.medium(
              'Found ${searchResults.length} result${searchResults.length == 1 ? '' : 's'}:',
              boldText: true,
              colorType: AppColorType.textLight,
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: searchResults.length,
              itemBuilder: (context, index) {
                final habit = searchResults[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: HabitCard(
                    key: ValueKey(habit.habit.id),
                    logTime: context
                        .read<TimelineBloc>()
                        .state
                        .timelineData
                        .selectedDate,
                    habitInTime: habit,
                    showCompletionButton: false,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHabitSections({
    required List<GoalIntervalType> habitSections,
    required List<HabitWithStatus> habitsInTime,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(
          left: AppSpacing.md,
          right: AppSpacing.md,
        ),
        child: ListView.builder(
          padding: const EdgeInsets.only(top: AppSpacing.sm),
          itemCount: habitSections.length,
          itemBuilder: (context, index) {
            // Filter habits by interval type
            final intervalType = habitSections[index];
            final habitsForInterval = habitsInTime
                .where(
                  (habitInTime) =>
                      habitInTime.habit
                          .getCurrentInterval()
                          ?.goalIntervalType ==
                      intervalType,
                )
                .toList();

            return AppDropdown(
              titleColor: AppColorType.textLight,
              arrowOnLeft: true,
              dropdownTitle: _getIntervalTypeName(intervalType),
              customLeading: _buildDropdownLeadingStats(
                habits: habitsForInterval,
              ),
              initiallyExpanded: habitsForInterval.isNotEmpty,
              children: [
                if (habitsForInterval.isEmpty)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: AppButton.text(
                        overlayColor: AppColorType.containerDecoration,
                        text: 'Add new habit',
                        icon: Icons.add,
                        iconColor: AppColorType.textLight,
                        textColor: AppColorType.textLight,

                        borderColor: AppColorType.containerDecoration,
                        showBorder: true,
                        onPressed: () {
                          ModifyHabitRoute(
                            selectedIntervalType: intervalType,
                          ).push<void>(context);
                        },
                      ),
                    ),
                  )
                else
                  Column(
                    children: habitsForInterval
                        .map(
                          (habitInTime) => Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpacing.sm,
                            ),
                            child: HabitCard(
                              key: ValueKey(habitInTime.habit.id),
                              logTime: context
                                  .read<TimelineBloc>()
                                  .state
                                  .timelineData
                                  .selectedDate,
                              habitInTime: habitInTime,
                            ),
                          ),
                        )
                        .toList(),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: AppTextField(
        showSearchIcon: true,
        labelText: 'Search your habits',
        customFillColorType: AppColorType.inputColor,
        showConstantBorder: true,
        constantBorderColor: AppColorType.containerDecoration,
        onChanged: (value) {
          context.read<HabitTimelineBloc>().add(
            HabitTimelineBlocEvent.searchHabits(value),
          );
        },
      ),
    );
  }

  Widget _buildDropdownLeadingStats({required List<HabitWithStatus> habits}) {
    final totalHabits = habits.length;

    final doneHabits = habits
        .where(
          (habit) =>
              habit.habitStatus.status == HabitCompletionStatus.completed ||
              habit.habitStatus.status == HabitCompletionStatus.badHabitFree,
        )
        .length;

    final allHabitsDone = doneHabits >= totalHabits;
    return Row(
      children: [
        Row(
          children: [
            AppText.body(
              totalHabits == 0 ? 'No habits' : '$doneHabits / $totalHabits',
              colorType: AppColorType.textDark,
            ),
          ],
        ),

        if (totalHabits > 0) ...[
          const SizedBox(width: AppSpacing.xs),
          AppIcon(
            icon: allHabitsDone
                ? Icons.emoji_events
                : Icons.emoji_events_outlined,
            color: allHabitsDone
                ? AppColorType.secondary
                : AppColorType.containerDecoration,
            size: 20,
          ),
        ],
      ],
    );
  }

  String _getIntervalTypeName(GoalIntervalType intervalType) {
    switch (intervalType) {
      case GoalIntervalType.perDay:
        return 'Daily Habits';
      case GoalIntervalType.perWeek:
        return 'Weekly Habits';
      case GoalIntervalType.perMonth:
        return 'Monthly Habits';
    }
  }

  Widget _buildNoResults() {
    return _buildCenterWrapper(
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const AppIcon(
            icon: Icons.search_off,
            size: 64,
            color: AppColorType.textLight,
          ),
          const SizedBox(height: AppSpacing.md),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: AppText.body(
              'No habits found matching your search.',
              colorType: AppColorType.textLight,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildAppbarActions(BuildContext context) {
    return [
      const Padding(
        padding: EdgeInsetsGeometry.only(right: AppSpacing.md),
        child: SilverAmount(),
      ),
      AppIconButton(
        iconColor: AppColorType.primary,
        icon: Icons.add,
        onPressed: () {
          const PremadeHabitListRoute().push<void>(context);
        },
      ),
    ];
  }
}
