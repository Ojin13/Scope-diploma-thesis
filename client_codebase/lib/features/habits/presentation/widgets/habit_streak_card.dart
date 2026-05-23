import 'package:flutter/material.dart';
import 'package:scope/features/habits/domain/models/habit_with_status.dart';
import 'package:scope_core/extensions/double_extensions.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/dropdowns/app_dropdown.dart';
import 'package:scope_design/widgets/panels/app_container_divided.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class HabitStreakCard extends StatelessWidget {
  const HabitStreakCard({
    required this.habitInTime,
    required this.totalCompletions,
    required this.currentStreak,
    required this.longestStreak,
    super.key,
    this.longestStreakIntervalType,
  });

  final HabitWithStatus habitInTime;
  final double totalCompletions;
  final int currentStreak;
  final int longestStreak;
  final GoalIntervalType? longestStreakIntervalType;

  @override
  Widget build(BuildContext context) {
    return AppDropdown(
      dropdownTitle: 'Streaks',
      bigTitle: true,
      children: [
        AppContainerDivided(
          compact: true,
          items: !habitInTime.habit.isBadHabit
              ? [
                  _buildItem(
                    '🔥 Current Streak',
                    habitInTime.getCurrentStreakText(),
                  ),
                  _buildItem('🔥 Longest Streak', _getLongestStreakText()),
                  _buildItem(
                    '🔥 Total Completions',
                    _getTotalCompletionsText(),
                  ),
                ]
              : [
                  _buildItem(
                    '🔥 Current Abstinence',
                    getCurrentAbstinenceText(),
                  ),
                  _buildItem('🔥 Longest Abstinence', _getLongestStreakText()),
                  _buildItem('🔥 Total violations', _getTotalCompletionsText()),
                ],
        ),
      ],
    );
  }

  String getCurrentAbstinenceText() {
    final days = habitInTime.habit.getDaysSinceLastCompletion();
    if (days <= 0) {
      return 'Today';
    }
    return '$days ${days == 1 ? 'day' : 'days'}';
  }

  String _getLongestStreakText() {
    // Use the interval type the longest streak was accumulated under
    return '$longestStreak ${_getLongestStreakUnit(longestStreak)}';
  }

  String _getLongestStreakUnit(int streakValue) {
    // Use the stored interval type for longest streak, fall back to current
    final intervalType =
        longestStreakIntervalType ??
        habitInTime.habit.getCurrentInterval()?.goalIntervalType ??
        GoalIntervalType.perDay;

    return _getUnitLabel(intervalType, streakValue);
  }

  String _getUnitLabel(GoalIntervalType intervalType, int value) {
    switch (intervalType) {
      case GoalIntervalType.perDay:
        return value == 1 ? 'day' : 'days';
      case GoalIntervalType.perWeek:
        return value == 1 ? 'week' : 'weeks';
      case GoalIntervalType.perMonth:
        return value == 1 ? 'month' : 'months';
    }
  }

  String _getTotalCompletionsText() {
    final showHabitUnit =
        habitInTime.habit.habitUnit.id != DefaultDbData.unitTimesId;
    return totalCompletions.toDisplayStringWithUnit(
      habitInTime.habit.habitUnit.name,
      showUnit: showHabitUnit,
      unitId: habitInTime.habit.habitUnit.id,
    );
  }

  Widget _buildItem(String title, String value) {
    return Container(
      constraints: const BoxConstraints(minHeight: 25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: AppSpacing.xs),
              child: AppText.body(title),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.xs),
            child: AppText.body(value, colorType: AppColorType.primary),
          ),
        ],
      ),
    );
  }
}
