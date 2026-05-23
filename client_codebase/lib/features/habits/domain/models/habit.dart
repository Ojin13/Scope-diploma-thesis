import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/models/habit_icon.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/services/experience_service.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'habit.freezed.dart';

@freezed
abstract class Habit with _$Habit implements BaseModel {
  factory Habit({
    required String id,
    required String name,
    required String description,
    required bool isBadHabit,
    required String? premadeHabitId,
    required bool isPublished,
    required HabitUnit habitUnit,
    required HabitCategoryType categoryType,
    required List<HabitInterval> habitIntervals,
    required List<HabitCompletionLog> completionLogs,
    required HabitIconKey habitIcon,
    required DateTime startDate,
    required bool isDeleted,
    DateTime? endDate,
    int? statStrength,
    int? statIntelligence,
    int? statSocial,
    int? statVitality,
    int? statClarity,
    int? statCharisma,
    int? statWillpower,
    int? reminderMinuteOfDay,
    @Default(0)
    int hpPercentage, // This is domain-model only, not stored in the database
    Soldier? soldier, // Hydrated from SoldierRepository, not stored in DB
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _Habit;
  // Provide default values for dynamic fields
  Habit._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;

  HabitInterval? getCurrentInterval() {
    return habitIntervals.firstWhereOrNull(
      (interval) => interval.endDate == null,
    );
  }

  // Historic or current interval that was/is active on the given date.
  HabitInterval? getIntervalForDate(DateTime date) {
    {
      // Compare at day-granularity. startDate/endDate may carry a time
      // component (creation-time clock, or UTC midnight after a sync round
      // trip that shifts into local time), so strict DateTime comparisons
      // would hide the habit on its own start day.
      final normalizedDate = date.getStartOfDay();
      final intervals = habitIntervals.where((interval) {
        final normalizedStart = interval.startDate.getStartOfDay();
        final isAfterStart = !normalizedDate.isBefore(normalizedStart);

        if (interval.endDate == null) {
          return isAfterStart;
        }

        final normalizedEnd = interval.endDate!.getStartOfDay();
        final isBeforeEnd = !normalizedDate.isAfter(normalizedEnd);

        return isAfterStart && isBeforeEnd;
      }).toList();

      if (intervals.isEmpty) {
        return null;
      } else if (intervals.length > 1) {
        // If we have multiple overlapping intervals for the selected date,
        // then if the selected date is after or on the same day as the creation
        // date of the newest interval, return the active interval. If the selected
        // date is before the creation date of the newest interval, then return
        // the newest interval, that is not active anymore. This allows us to to
        // inspect interval history, while respecting order of changes.

        // PO 14
        // UT 15
        // ST 16
        // CT 17
        // PA 18
        // SO 19
        // NE 20
        // PO 21
        // UT 22
        // ST 23
        // CT 24
        // PA 25
        // SO 26
        // NE 27

        // --------------------- Example 1 ---------------------
        // E.g.: Days 1-31.
        // On day 1 I create a habit with monthly interval -> Interval A (1-31)
        // On day 18 I change it to weekly -> Interval B
        // On day 25 I change it to daily -> Interval C
        // -----
        // After those changes the intervals will start and end like this:
        // Interval A: 1 - 31
        // Interval B: 14 - 27  (14, because that is when the week starts, and 27, because that is when the week ends)
        // Interval C: 25 - null (active)
        // -----
        // If I select day 1 - 17, I should see Interval A
        // If I select day 18 - 24, I should see Interval B
        // If I select day 25 - infinite, I should see Interval C
        // This allows me to see the history of intervals, while they still
        // have enough time to complete even if they are not active anymore.
        // e.g. Interval A can be completed until day 31, even when I changed
        // the interval of the habit on day 18 and 25.

        // --------------------- Example 2 ---------------------
        // E.g.: Days 1-31.
        // On day 1 I create a habit with daily interval -> Interval A
        // On day 15 I change it to weekly -> Interval B
        // On day 22 I change it to monthly -> Interval C
        // -----
        // After those changes the intervals will start and end like this:
        // Interval A: 1 - 14
        // Interval B: 14 - 27  (14, because that is when the week starts, and 27, because that is when the week ends)
        // Interval C: 1 - null (active)
        // -----
        // If I select day 1 - 14, I should see Interval A
        // If I select day 15 - 21, I should see Interval B
        // If I select day 22 - infinite, I should see Interval C
        // --------------------- End of examples ---------------------

        // Sort newest to oldest
        intervals.sort((a, b) => b.createdAt.compareTo(a.createdAt));

        // If selected date is after the creation date of the newest interval, or the same day
        if (date.getStartOfDay().isAfter(
              intervals.first.createdAt.getStartOfDay(),
            ) ||
            date.getStartOfDay().isSameDay(
              intervals.first.createdAt.getStartOfDay(),
            )) {
          return intervals.first;
        }

        // If selected date is before the creation date of the newest interval
        // then return the newest interval that is not active anymore.
        for (final interval in intervals) {
          if (interval.endDate != null) {
            return interval;
          }
        }
      }

      return intervals.first;
    }
  }

  int getHabitLevel() {
    return ExperienceService.calculateLevelFromExperience(getTotalExperience());
  }

  int getTotalExperience() {
    return completionLogs.fold(
      0,
      (previousValue, log) => previousValue + log.gainedExperience,
    );
  }

  List<HabitInterval> getSortedIntervals() {
    // Sort intervals from newest to oldest by creation date
    final sorted = List<HabitInterval>.from(habitIntervals)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted;
  }

  bool hasSimpleCompletion() {
    // Habit is marked as simple completion if its completion goal is "1x"
    final hasTimesUnit = habitUnit.id == DefaultDbData.unitTimesId;
    final hasSingleCompletionGoal =
        getCurrentInterval()?.completionGoal.toInt() == 1;

    return hasTimesUnit && hasSingleCompletionGoal;
  }

  String getFormattedPerIntervalText() {
    // TODO(dev): Don't convert to int if we have fractional completions (eg adding grams to kg goal)
    final completionAmount = getCurrentInterval()?.completionGoal.toInt() ?? 1;
    final unitName = habitUnit.name;
    final intervalName = getCurrentInterval()!.getIntervalReadableName();
    return '$completionAmount $unitName per $intervalName';
  }

  // Days since the last completion. For bad habits, days the user has been
  // free from it. No logs: days since start (inclusive of start and today),
  // or -1 if started today. The completion day itself doesn't count as free.
  int getDaysSinceLastCompletion() {
    // Filter out deleted logs
    final activeLogs = completionLogs.where((log) => !log.isDeleted).toList();

    final now = MockableDate.localNow();

    if (activeLogs.isEmpty) {
      // No completions yet - return days since habit start
      // If we have no completions and the start date is today, return -1 to indicate
      // that the user has been free from the bad habit since they started tracking it today.
      if (startDate.isSameDay(now)) {
        return -1;
      }

      // Count inclusively: if start is 12.1 and today is 16.1, that's 5 days (12, 13, 14, 15, 16)
      return now.difference(startDate).inDays + 1;
    }

    // Find the most recent completion log
    final mostRecentLog = activeLogs.reduce(
      (a, b) => a.logTime.isAfter(b.logTime) ? a : b,
    );

    // If the last completion was today, return 0 (they completed today, so 0 days free)
    if (mostRecentLog.logTime.isSameDay(now)) {
      return 0;
    }

    // Calculate days since last completion
    // If last completion was on 12.1 and today is 16.1, that's 4 days free (13, 14, 15, 16)
    // We don't add 1 because the completion day itself doesn't count as "free"
    return now.difference(mostRecentLog.logTime).inDays;
  }

  bool hasCompletionOn(DateTime day) {
    return completionLogs.any(
      (log) => !log.isDeleted && log.logTime.isSameDay(day),
    );
  }
}
