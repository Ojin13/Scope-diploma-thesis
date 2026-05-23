import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/habits/domain/models/streak_info.dart';
import 'package:scope/features/habits/domain/services/streak_service.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../helpers/builders/habit_builder.dart';
import '../../../../helpers/builders/habit_completion_log_builder.dart';
import '../../../../helpers/builders/habit_interval_builder.dart';
import '../../../../helpers/builders/habit_unit_builder.dart';

void main() {
  late StreakService streakService;

  // wednesday in week Mon June 16 to Sun June 22
  final testDate = DateTime(2025, 6, 18);

  setUp(() {
    MockableDate.setTestNow(testDate);
    streakService = StreakService();
  });

  tearDown(MockableDate.resetTestNow);

  HabitIntervalBuilder dailyInterval({
    required DateTime startDate,
    DateTime? endDate,
    DateTime? createdAt,
    String showOnDays = '1,2,3,4,5,6,7',
    double completionGoal = 1.0,
  }) {
    return HabitIntervalBuilder()
        .withGoalUnitId(DefaultDbData.unitTimesId)
        .withHabitUnitId(DefaultDbData.unitTimesId)
        .withGoalIntervalType(GoalIntervalType.perDay)
        .withShowHabitIntervalType(ShowHabitIntervalType.daily)
        .withShowHabitOnDays(showOnDays)
        .withCompletionGoal(completionGoal)
        .withStartDate(startDate)
        .withCreatedAt(createdAt ?? startDate);
  }

  HabitIntervalBuilder weeklyInterval({
    required DateTime startDate,
    DateTime? endDate,
    DateTime? createdAt,
    double completionGoal = 1.0,
  }) {
    final builder = HabitIntervalBuilder()
        .withGoalUnitId(DefaultDbData.unitTimesId)
        .withHabitUnitId(DefaultDbData.unitTimesId)
        .withGoalIntervalType(GoalIntervalType.perWeek)
        .withShowHabitIntervalType(ShowHabitIntervalType.daily)
        .withShowHabitOnDays('1,2,3,4,5,6,7')
        .withCompletionGoal(completionGoal)
        .withStartDate(startDate)
        .withCreatedAt(createdAt ?? startDate);
    if (endDate != null) {
      builder.withEndDate(endDate);
    }
    return builder;
  }

  HabitIntervalBuilder monthlyInterval({
    required DateTime startDate,
    DateTime? endDate,
    DateTime? createdAt,
    double completionGoal = 1.0,
  }) {
    final builder = HabitIntervalBuilder()
        .withGoalUnitId(DefaultDbData.unitTimesId)
        .withHabitUnitId(DefaultDbData.unitTimesId)
        .withGoalIntervalType(GoalIntervalType.perMonth)
        .withShowHabitIntervalType(ShowHabitIntervalType.daily)
        .withShowHabitOnDays('1,2,3,4,5,6,7')
        .withCompletionGoal(completionGoal)
        .withStartDate(startDate)
        .withCreatedAt(createdAt ?? startDate);
    if (endDate != null) {
      builder.withEndDate(endDate);
    }
    return builder;
  }

  HabitCompletionLogBuilder logOn(
    DateTime date, {
    String id = 'log',
    double logValue = 1.0,
    String intervalId = 'interval-1',
    bool isDeleted = false,
  }) {
    final builder = HabitCompletionLogBuilder()
        .withId(id)
        .withUnitId(DefaultDbData.unitTimesId)
        .withIntervalId(intervalId)
        .withLogValue(logValue)
        .withLogTime(date)
        .withCreatedAt(date);
    if (isDeleted) {
      builder.deleted();
    }
    return builder;
  }

  HabitBuilder habitWithUnit() {
    return HabitBuilder().withHabitUnit(
      HabitUnitBuilder()
          .withId(DefaultDbData.unitTimesId)
          .withName('times')
          .build(),
    );
  }

  group('getCurrentStreak - daily', () {
    test('returns Success(0) when habit has no intervals', () {
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([])
          .build();

      final result = streakService.getCurrentStreak(habit);

      expect(result, isA<Success<int>>());
      expect((result as Success<int>).value, equals(0));
    });

    test('returns 3 for 3 consecutive completed days', () {
      // Today is June 18, logs on June 16, 17, 18
      final interval = dailyInterval(startDate: DateTime(2025, 6)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 6, 16), id: 'log-1').build(),
            logOn(DateTime(2025, 6, 17), id: 'log-2').build(),
            logOn(DateTime(2025, 6, 18), id: 'log-3').build(),
          ])
          .build();

      final result = streakService.getCurrentStreak(habit);

      expect(result, isA<Success<int>>());
      expect((result as Success<int>).value, equals(3));
    });

    test('grace period: today incomplete does not break streak', () {
      // Today is June 18 with no log, but June 16 and 17 have logs.
      // Grace period means today doesn't break the streak.
      final interval = dailyInterval(startDate: DateTime(2025, 6)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 6, 16), id: 'log-1').build(),
            logOn(DateTime(2025, 6, 17), id: 'log-2').build(),
          ])
          .build();

      final result = streakService.getCurrentStreak(habit);

      expect(result, isA<Success<int>>());
      expect((result as Success<int>).value, equals(2));
    });

    test('gap on past day breaks streak', () {
      // Today June 18 with log, June 17 NO log, June 16 with log
      // Streak should be 1 (only today)
      final interval = dailyInterval(startDate: DateTime(2025, 6)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 6, 16), id: 'log-1').build(),
            logOn(DateTime(2025, 6, 18), id: 'log-3').build(),
          ])
          .build();

      final result = streakService.getCurrentStreak(habit);

      expect(result, isA<Success<int>>());
      expect((result as Success<int>).value, equals(1));
    });

    test('today completed counts in streak', () {
      final interval = dailyInterval(startDate: DateTime(2025, 6)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 6, 18), id: 'log-1').build(),
          ])
          .build();

      final result = streakService.getCurrentStreak(habit);

      expect(result, isA<Success<int>>());
      expect((result as Success<int>).value, equals(1));
    });

    test('returns 0 when no completions at all', () {
      final interval = dailyInterval(startDate: DateTime(2025, 6)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .withCompletionLogs([])
          .build();

      final result = streakService.getCurrentStreak(habit);

      expect(result, isA<Success<int>>());
      expect((result as Success<int>).value, equals(0));
    });
  });

  group('getCurrentStreak - weekly', () {
    test('returns 3 for 3 consecutive completed weeks', () {
      // Today is Wed June 18, 2025.
      // Current week: June 16-22 (week 3)
      // Previous week: June 9-15 (week 2)
      // Week before: June 2-8 (week 1)
      final interval = weeklyInterval(startDate: DateTime(2025, 6)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .withCompletionLogs([
            // Week 1: June 2-8
            logOn(DateTime(2025, 6, 3), id: 'log-1').build(),
            // Week 2: June 9-15
            logOn(DateTime(2025, 6, 10), id: 'log-2').build(),
            // Week 3: June 16-22 (current)
            logOn(DateTime(2025, 6, 18), id: 'log-3').build(),
          ])
          .build();

      final result = streakService.getCurrentStreak(habit);

      expect(result, isA<Success<int>>());
      expect((result as Success<int>).value, equals(3));
    });

    test('grace period: current week incomplete does not break streak', () {
      // Today is Wed June 18, 2025. Current week has no log yet.
      // Previous 2 weeks have logs.
      final interval = weeklyInterval(startDate: DateTime(2025, 6)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .withCompletionLogs([
            // Week 1: June 2-8
            logOn(DateTime(2025, 6, 3), id: 'log-1').build(),
            // Week 2: June 9-15
            logOn(DateTime(2025, 6, 10), id: 'log-2').build(),
          ])
          .build();

      final result = streakService.getCurrentStreak(habit);

      expect(result, isA<Success<int>>());
      expect((result as Success<int>).value, equals(2));
    });

    test('gap in past week breaks streak', () {
      // Today is Wed June 18, 2025 with log in current week.
      // Week 2 (June 9-15) has NO log.
      // Week 1 (June 2-8) has log.
      // Streak should be 1 (only current week).
      final interval = weeklyInterval(startDate: DateTime(2025, 6)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 6, 3), id: 'log-1').build(),
            logOn(DateTime(2025, 6, 18), id: 'log-3').build(),
          ])
          .build();

      final result = streakService.getCurrentStreak(habit);

      expect(result, isA<Success<int>>());
      expect((result as Success<int>).value, equals(1));
    });
  });

  group('getCurrentStreak - monthly', () {
    test('returns 3 for 3 consecutive completed months', () {
      // Today is June 18, 2025. Logs in April, May, June.
      final interval = monthlyInterval(startDate: DateTime(2025, 4)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 4))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 4, 10), id: 'log-1').build(),
            logOn(DateTime(2025, 5, 10), id: 'log-2').build(),
            logOn(DateTime(2025, 6, 10), id: 'log-3').build(),
          ])
          .build();

      final result = streakService.getCurrentStreak(habit);

      expect(result, isA<Success<int>>());
      expect((result as Success<int>).value, equals(3));
    });

    test('grace period: current month incomplete does not break streak', () {
      // Today is June 18, 2025. No log in June. Logs in April and May.
      final interval = monthlyInterval(startDate: DateTime(2025, 4)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 4))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 4, 10), id: 'log-1').build(),
            logOn(DateTime(2025, 5, 10), id: 'log-2').build(),
          ])
          .build();

      final result = streakService.getCurrentStreak(habit);

      expect(result, isA<Success<int>>());
      expect((result as Success<int>).value, equals(2));
    });
  });

  group('getCurrentStreak - interval changes', () {
    test('multiple intervals same type: streak spans intervals', () {
      // Two daily intervals with same goal type.
      // Second interval (historic) ended, first is current.
      // Today June 18. Current interval starts June 16.
      // Historic interval: June 1 - June 15.
      final historicInterval =
          dailyInterval(
                startDate: DateTime(2025, 6),
                createdAt: DateTime(2025, 6),
              )
              .withId('interval-old')
              .withEndDate(DateTime(2025, 6, 15, 23, 59, 59))
              .build();

      final currentInterval = dailyInterval(
        startDate: DateTime(2025, 6, 16),
        createdAt: DateTime(2025, 6, 16),
      ).withId('interval-new').build();

      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([currentInterval, historicInterval])
          .withCompletionLogs([
            // Historic interval days
            logOn(
              DateTime(2025, 6, 14),
              id: 'log-1',
              intervalId: 'interval-old',
            ).build(),
            logOn(
              DateTime(2025, 6, 15),
              id: 'log-2',
              intervalId: 'interval-old',
            ).build(),
            // Current interval days
            logOn(
              DateTime(2025, 6, 16),
              id: 'log-3',
              intervalId: 'interval-new',
            ).build(),
            logOn(
              DateTime(2025, 6, 17),
              id: 'log-4',
              intervalId: 'interval-new',
            ).build(),
            logOn(
              DateTime(2025, 6, 18),
              id: 'log-5',
              intervalId: 'interval-new',
            ).build(),
          ])
          .build();

      final result = streakService.getCurrentStreak(habit);

      expect(result, isA<Success<int>>());
      expect((result as Success<int>).value, equals(5));
    });

    test('multiple intervals different types: streak resets at type change', () {
      // Current interval is daily, historic was weekly.
      // Even if weekly was completed, daily streak should only count from current interval.
      final historicInterval = weeklyInterval(
        startDate: DateTime(2025, 6),
        createdAt: DateTime(2025, 6),
        endDate: DateTime(2025, 6, 15, 23, 59, 59),
      ).withId('interval-old').build();

      final currentInterval = dailyInterval(
        startDate: DateTime(2025, 6, 16),
        createdAt: DateTime(2025, 6, 16),
      ).withId('interval-new').build();

      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([currentInterval, historicInterval])
          .withCompletionLogs([
            // Weekly interval completion
            logOn(
              DateTime(2025, 6, 5),
              id: 'log-1',
              intervalId: 'interval-old',
            ).build(),
            // Daily interval completions
            logOn(
              DateTime(2025, 6, 17),
              id: 'log-2',
              intervalId: 'interval-new',
            ).build(),
            logOn(
              DateTime(2025, 6, 18),
              id: 'log-3',
              intervalId: 'interval-new',
            ).build(),
          ])
          .build();

      final result = streakService.getCurrentStreak(habit);

      expect(result, isA<Success<int>>());
      // Should only count daily streak: June 17, 18 = 2
      expect((result as Success<int>).value, equals(2));
    });

    test('historic interval with null endDate returns Failure', () {
      // a non-current interval needs endDate, this one is missing it
      final invalidHistoricInterval = dailyInterval(
        startDate: DateTime(2025, 6),
        createdAt: DateTime(2025, 6),
      ).withId('interval-old').build();

      final currentInterval = dailyInterval(
        startDate: DateTime(2025, 6, 16),
        createdAt: DateTime(2025, 6, 16),
      ).withId('interval-new').build();

      // fill all days in current interval so streak survives into the historic one
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([currentInterval, invalidHistoricInterval])
          .withCompletionLogs([
            logOn(
              DateTime(2025, 6, 16),
              id: 'log-1',
              intervalId: 'interval-new',
            ).build(),
            logOn(
              DateTime(2025, 6, 17),
              id: 'log-2',
              intervalId: 'interval-new',
            ).build(),
            logOn(
              DateTime(2025, 6, 18),
              id: 'log-3',
              intervalId: 'interval-new',
            ).build(),
          ])
          .build();

      final result = streakService.getCurrentStreak(habit);

      expect(result, isA<Failure<int>>());
    });
  });

  group('getLongestStreak', () {
    test('returns StreakInfo(count: 0) when no completions', () {
      final interval = dailyInterval(startDate: DateTime(2025, 6)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .withCompletionLogs([])
          .build();

      final result = streakService.getLongestStreak(habit);

      expect(result, isA<Success<StreakInfo>>());
      final info = (result as Success<StreakInfo>).value;
      expect(info.count, equals(0));
    });

    test('all days completed returns total days', () {
      // Habit started June 16, today June 18. Logs on 16, 17, 18.
      final interval = dailyInterval(startDate: DateTime(2025, 6, 16)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6, 16))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 6, 16), id: 'log-1').build(),
            logOn(DateTime(2025, 6, 17), id: 'log-2').build(),
            logOn(DateTime(2025, 6, 18), id: 'log-3').build(),
          ])
          .build();

      final result = streakService.getLongestStreak(habit);

      expect(result, isA<Success<StreakInfo>>());
      final info = (result as Success<StreakInfo>).value;
      expect(info.count, equals(3));
    });

    test('gap in middle returns longest consecutive run', () {
      // Habit started June 13, today June 18.
      // Logs on: 13, 14, (gap 15), 16, 17, 18
      // Longest streak = 3 (June 16-18)
      final interval = dailyInterval(startDate: DateTime(2025, 6, 13)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6, 13))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 6, 13), id: 'log-1').build(),
            logOn(DateTime(2025, 6, 14), id: 'log-2').build(),
            // gap on June 15
            logOn(DateTime(2025, 6, 16), id: 'log-3').build(),
            logOn(DateTime(2025, 6, 17), id: 'log-4').build(),
            logOn(DateTime(2025, 6, 18), id: 'log-5').build(),
          ])
          .build();

      final result = streakService.getLongestStreak(habit);

      expect(result, isA<Success<StreakInfo>>());
      final info = (result as Success<StreakInfo>).value;
      expect(info.count, equals(3));
    });

    test('grace period on current period does not break streak', () {
      // Today is June 18 with no log. Logs on June 16 and 17.
      // Current day is grace period, so streak of 2 is not broken.
      // Longest streak should be 2.
      final interval = dailyInterval(startDate: DateTime(2025, 6, 16)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6, 16))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 6, 16), id: 'log-1').build(),
            logOn(DateTime(2025, 6, 17), id: 'log-2').build(),
          ])
          .build();

      final result = streakService.getLongestStreak(habit);

      expect(result, isA<Success<StreakInfo>>());
      final info = (result as Success<StreakInfo>).value;
      expect(info.count, equals(2));
    });

    test('returns correct intervalType in StreakInfo', () {
      final interval = weeklyInterval(startDate: DateTime(2025, 6)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 6, 3), id: 'log-1').build(),
            logOn(DateTime(2025, 6, 10), id: 'log-2').build(),
          ])
          .build();

      final result = streakService.getLongestStreak(habit);

      expect(result, isA<Success<StreakInfo>>());
      final info = (result as Success<StreakInfo>).value;
      expect(info.intervalType, equals(GoalIntervalType.perWeek));
    });

    test('multiple intervals same type: streak spans intervals', () {
      final historicInterval =
          dailyInterval(
                startDate: DateTime(2025, 6, 14),
                createdAt: DateTime(2025, 6, 14),
              )
              .withId('interval-old')
              .withEndDate(DateTime(2025, 6, 15, 23, 59, 59))
              .build();

      final currentInterval = dailyInterval(
        startDate: DateTime(2025, 6, 16),
        createdAt: DateTime(2025, 6, 16),
      ).withId('interval-new').build();

      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6, 14))
          .withIntervals([currentInterval, historicInterval])
          .withCompletionLogs([
            logOn(
              DateTime(2025, 6, 14),
              id: 'log-1',
              intervalId: 'interval-old',
            ).build(),
            logOn(
              DateTime(2025, 6, 15),
              id: 'log-2',
              intervalId: 'interval-old',
            ).build(),
            logOn(
              DateTime(2025, 6, 16),
              id: 'log-3',
              intervalId: 'interval-new',
            ).build(),
            logOn(
              DateTime(2025, 6, 17),
              id: 'log-4',
              intervalId: 'interval-new',
            ).build(),
            logOn(
              DateTime(2025, 6, 18),
              id: 'log-5',
              intervalId: 'interval-new',
            ).build(),
          ])
          .build();

      final result = streakService.getLongestStreak(habit);

      expect(result, isA<Success<StreakInfo>>());
      final info = (result as Success<StreakInfo>).value;
      expect(info.count, equals(5));
    });

    test('multiple intervals different type: counts separately', () {
      // Historic interval: weekly (2 weeks completed)
      // Current interval: daily (2 days completed)
      // Longest streak should be the larger one.
      final historicInterval = weeklyInterval(
        startDate: DateTime(2025, 5, 26),
        createdAt: DateTime(2025, 5, 26),
        endDate: DateTime(2025, 6, 15, 23, 59, 59),
      ).withId('interval-old').build();

      final currentInterval = dailyInterval(
        startDate: DateTime(2025, 6, 16),
        createdAt: DateTime(2025, 6, 16),
      ).withId('interval-new').build();

      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 5, 26))
          .withIntervals([currentInterval, historicInterval])
          .withCompletionLogs([
            // Weekly: weeks of May 26 and June 2 and June 9
            logOn(
              DateTime(2025, 5, 28),
              id: 'log-w1',
              intervalId: 'interval-old',
            ).build(),
            logOn(
              DateTime(2025, 6, 4),
              id: 'log-w2',
              intervalId: 'interval-old',
            ).build(),
            logOn(
              DateTime(2025, 6, 11),
              id: 'log-w3',
              intervalId: 'interval-old',
            ).build(),
            // Daily: June 17, 18
            logOn(
              DateTime(2025, 6, 17),
              id: 'log-d1',
              intervalId: 'interval-new',
            ).build(),
            logOn(
              DateTime(2025, 6, 18),
              id: 'log-d2',
              intervalId: 'interval-new',
            ).build(),
          ])
          .build();

      final result = streakService.getLongestStreak(habit);

      expect(result, isA<Success<StreakInfo>>());
      final info = (result as Success<StreakInfo>).value;
      // Weekly streak of 3 is greater than daily streak of 2
      expect(info.count, equals(3));
      expect(info.intervalType, equals(GoalIntervalType.perWeek));
    });
  });

  group('getLongestFreeFromBadHabitStreak', () {
    test('bad habit with no logs: streak equals total show periods', () {
      // Habit started June 16, today June 18, 3 days, no logs = 3 free days
      final interval = dailyInterval(startDate: DateTime(2025, 6, 16)).build();
      final habit = habitWithUnit()
          .asBadHabit()
          .withStartDate(DateTime(2025, 6, 16))
          .withIntervals([interval])
          .withCompletionLogs([])
          .build();

      final result = streakService.getLongestFreeFromBadHabitStreak(habit);

      expect(result, isA<Success<StreakInfo>>());
      final info = (result as Success<StreakInfo>).value;
      expect(info.count, equals(3));
    });

    test('bad habit with logs on some days: longest gap without logs', () {
      // Habit started June 13, today June 18.
      // Log on June 15. So: 13 free, 14 free, 15 NOT free, 16 free, 17 free, 18 free
      // Longest free streak = 3 (June 16-18)
      final interval = dailyInterval(startDate: DateTime(2025, 6, 13)).build();
      final habit = habitWithUnit()
          .asBadHabit()
          .withStartDate(DateTime(2025, 6, 13))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 6, 15), id: 'log-1').build(),
          ])
          .build();

      final result = streakService.getLongestFreeFromBadHabitStreak(habit);

      expect(result, isA<Success<StreakInfo>>());
      final info = (result as Success<StreakInfo>).value;
      expect(info.count, equals(3));
    });

    test('deleted logs are ignored (not counted as relapse)', () {
      // Habit started June 16, today June 18.
      // Deleted log on June 17 should be ignored.
      // All 3 days should be free.
      final interval = dailyInterval(startDate: DateTime(2025, 6, 16)).build();
      final habit = habitWithUnit()
          .asBadHabit()
          .withStartDate(DateTime(2025, 6, 16))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 6, 17), id: 'log-1', isDeleted: true).build(),
          ])
          .build();

      final result = streakService.getLongestFreeFromBadHabitStreak(habit);

      expect(result, isA<Success<StreakInfo>>());
      final info = (result as Success<StreakInfo>).value;
      expect(info.count, equals(3));
    });

    test('returns correct StreakInfo with count and intervalType', () {
      final interval = weeklyInterval(startDate: DateTime(2025, 6)).build();
      final habit = habitWithUnit()
          .asBadHabit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .withCompletionLogs([])
          .build();

      final result = streakService.getLongestFreeFromBadHabitStreak(habit);

      expect(result, isA<Success<StreakInfo>>());
      final info = (result as Success<StreakInfo>).value;
      expect(info.intervalType, equals(GoalIntervalType.perWeek));
      expect(info.count, greaterThan(0));
    });
  });

  group('getNumberOfConsecutiveShowDaysWithLogs', () {
    test('counts consecutive show days with logs before startDate', () {
      // Today is June 18. Start from June 18.
      // The method skips the startDate itself and starts from the previous show day.
      // Previous show days: June 17, 16, 15... all with logs.
      final interval = dailyInterval(startDate: DateTime(2025, 6)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 6, 15), id: 'log-1').build(),
            logOn(DateTime(2025, 6, 16), id: 'log-2').build(),
            logOn(DateTime(2025, 6, 17), id: 'log-3').build(),
            logOn(DateTime(2025, 6, 18), id: 'log-4').build(),
          ])
          .build();

      final result = streakService.getNumberOfConsecutiveShowDaysWithLogs(
        habit,
        DateTime(2025, 6, 18),
      );

      expect(result, isA<Success<int>>());
      // Skips June 18 (startDate), counts: June 17 (log), 16 (log), 15 (log) = 3
      expect((result as Success<int>).value, equals(3));
    });

    test('gap on a show day stops counting', () {
      // Start from June 18. Previous show days: 17 (log), 16 (NO log), 15 (log).
      final interval = dailyInterval(startDate: DateTime(2025, 6)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 6, 15), id: 'log-1').build(),
            logOn(DateTime(2025, 6, 17), id: 'log-3').build(),
            logOn(DateTime(2025, 6, 18), id: 'log-4').build(),
          ])
          .build();

      final result = streakService.getNumberOfConsecutiveShowDaysWithLogs(
        habit,
        DateTime(2025, 6, 18),
      );

      expect(result, isA<Success<int>>());
      // Skips June 18, counts: June 17 (log), June 16 (no log -> stop) = 1
      expect((result as Success<int>).value, equals(1));
    });

    test('no previous active day returns 0', () {
      // Habit started June 18 (today). No previous active day.
      final interval = dailyInterval(startDate: DateTime(2025, 6, 18)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6, 18))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 6, 18), id: 'log-1').build(),
          ])
          .build();

      final result = streakService.getNumberOfConsecutiveShowDaysWithLogs(
        habit,
        DateTime(2025, 6, 18),
      );

      expect(result, isA<Success<int>>());
      expect((result as Success<int>).value, equals(0));
    });

    test('start date not a show day: finds previous show day', () {
      // Habit shows on Mon(1), Wed(3), Fri(5) only.
      // Start date is Thursday June 19 (weekday 4, not a show day).
      // Previous show day from Thursday: Wednesday June 18.
      // Method skips to previous show day from Wed: Monday June 16.
      // So it counts from Monday June 16.
      MockableDate.setTestNow(DateTime(2025, 6, 19));

      final interval = dailyInterval(
        startDate: DateTime(2025, 6),
        showOnDays: '1,3,5',
      ).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 6, 13), id: 'log-1').build(), // Fri
            logOn(DateTime(2025, 6, 16), id: 'log-2').build(), // Mon
            logOn(DateTime(2025, 6, 18), id: 'log-3').build(), // Wed
          ])
          .build();

      final result = streakService.getNumberOfConsecutiveShowDaysWithLogs(
        habit,
        DateTime(2025, 6, 19), // Thursday = not a show day
      );

      expect(result, isA<Success<int>>());
      // Finds Wed June 18 as nearest show day, then skips to prev show day Mon June 16.
      // Mon June 16 (log), prev show day Fri June 13 (log), prev show day Wed June 11 (no log) -> stop
      expect((result as Success<int>).value, equals(2));
    });

    test('works for weekly intervals', () {
      final interval = dailyInterval(startDate: DateTime(2025, 6)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 6, 16), id: 'log-1').build(),
            logOn(DateTime(2025, 6, 17), id: 'log-2').build(),
          ])
          .build();

      final result = streakService.getNumberOfConsecutiveShowDaysWithLogs(
        habit,
        DateTime(2025, 6, 18),
      );

      expect(result, isA<Success<int>>());
      // Skips June 18, counts June 17 (log), June 16 (log), June 15 (no log) -> 2
      expect((result as Success<int>).value, equals(2));
    });
  });

  group('Edge cases', () {
    test('habit with endDate respects boundary', () {
      // Habit ended June 17. Today is June 18.
      // Logs on June 16 and 17. The habit interval still covers these days.
      final interval = dailyInterval(startDate: DateTime(2025, 6)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withEndDate(DateTime(2025, 6, 17))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 6, 16), id: 'log-1').build(),
            logOn(DateTime(2025, 6, 17), id: 'log-2').build(),
          ])
          .build();

      // getCurrentStreak starts from today (June 18) and works backwards.
      // June 18 is not completed (grace period, as it's today).
      // June 17 is completed. June 16 is completed.
      final result = streakService.getCurrentStreak(habit);

      expect(result, isA<Success<int>>());
      expect((result as Success<int>).value, equals(2));
    });

    test('empty completion logs list returns 0 streak', () {
      final interval = dailyInterval(startDate: DateTime(2025, 6)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .withCompletionLogs([])
          .build();

      final result = streakService.getCurrentStreak(habit);

      expect(result, isA<Success<int>>());
      expect((result as Success<int>).value, equals(0));
    });

    test('multiple logs on same day still counts as 1 completion', () {
      // Two logs on June 18, one log on June 17.
      // Streak should be 2 (not 3).
      final interval = dailyInterval(startDate: DateTime(2025, 6)).build();
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 6, 17), id: 'log-1').build(),
            logOn(DateTime(2025, 6, 18), id: 'log-2').build(),
            logOn(DateTime(2025, 6, 18), id: 'log-3').build(),
          ])
          .build();

      final result = streakService.getCurrentStreak(habit);

      expect(result, isA<Success<int>>());
      expect((result as Success<int>).value, equals(2));
    });

    test('bad habit getCurrentStreak: inverted completion logic', () {
      // for bad habits, completed means the habit was done (logs exist)
      final interval = dailyInterval(startDate: DateTime(2025, 6)).build();
      final habit = habitWithUnit()
          .asBadHabit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .withCompletionLogs([
            logOn(DateTime(2025, 6, 16), id: 'log-1').build(),
            logOn(DateTime(2025, 6, 17), id: 'log-2').build(),
            logOn(DateTime(2025, 6, 18), id: 'log-3').build(),
          ])
          .build();

      final result = streakService.getCurrentStreak(habit);

      expect(result, isA<Success<int>>());
      // 3 consecutive days where the bad habit was "completed" (done)
      expect((result as Success<int>).value, equals(3));
    });

    test('long streak with many days', () {
      // Habit started June 1, today June 18. All 18 days completed.
      final interval = dailyInterval(startDate: DateTime(2025, 6)).build();
      final logs = List.generate(
        18,
        (i) => logOn(DateTime(2025, 6, i + 1), id: 'log-${i + 1}').build(),
      );
      final habit = habitWithUnit()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .withCompletionLogs(logs)
          .build();

      final result = streakService.getCurrentStreak(habit);

      expect(result, isA<Success<int>>());
      expect((result as Success<int>).value, equals(18));
    });
  });
}
