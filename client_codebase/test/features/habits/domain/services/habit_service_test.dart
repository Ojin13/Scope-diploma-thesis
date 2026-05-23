import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_status.dart';
import 'package:scope/features/habits/domain/services/habit_service.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../helpers/builders/habit_builder.dart';
import '../../../../helpers/builders/habit_completion_log_builder.dart';
import '../../../../helpers/builders/habit_interval_builder.dart';

void main() {
  late HabitService habitService;

  // wednesday in week Mon June 16 to Sun June 22
  final testDate = DateTime(2025, 6, 18);

  setUp(() {
    MockableDate.setTestNow(testDate);
    habitService = HabitService();
  });

  tearDown(MockableDate.resetTestNow);

  HabitIntervalBuilder defaultDailyInterval() {
    return HabitIntervalBuilder()
        .withGoalUnitId('unit_times')
        .withGoalIntervalType(GoalIntervalType.perDay)
        .withShowHabitIntervalType(ShowHabitIntervalType.daily)
        .withShowHabitOnDays('1,2,3,4,5,6,7')
        .withStartDate(DateTime(2025, 6))
        .withCreatedAt(DateTime(2025, 6));
  }

  HabitCompletionLogBuilder defaultLog() {
    return HabitCompletionLogBuilder()
        .withUnitId('unit_times')
        .withLogTime(testDate);
  }

  group('HabitService', () {
    group('isHabitCompletedForDay', () {
      test('returns Failure when no interval found for date', () {
        // Arrange
        final interval = defaultDailyInterval()
            .withStartDate(DateTime(2025, 7))
            .withCreatedAt(DateTime(2025, 7))
            .build();
        final habit = HabitBuilder().withIntervals([interval]).build();

        // Act
        final result = habitService.isHabitCompletedForDay(
          habit: habit,
          date: testDate,
        );

        // Assert
        expect(result, isA<Failure<bool>>());
      });

      test('returns true when daily goal of 1 is met with one log', () {
        // Arrange
        final interval = defaultDailyInterval().withCompletionGoal(1).build();
        final log = defaultLog().withLogValue(1).build();
        final habit = HabitBuilder()
            .withIntervals([interval])
            .withCompletionLogs([log])
            .build();

        // Act
        final result = habitService.isHabitCompletedForDay(
          habit: habit,
          date: testDate,
        );

        // Assert
        expect(result, isA<Success<bool>>());
        expect((result as Success<bool>).value, isTrue);
      });

      test('returns false when daily goal of 2 is not met with one log', () {
        // Arrange
        final interval = defaultDailyInterval().withCompletionGoal(2).build();
        final log = defaultLog().withLogValue(1).build();
        final habit = HabitBuilder()
            .withIntervals([interval])
            .withCompletionLogs([log])
            .build();

        // Act
        final result = habitService.isHabitCompletedForDay(
          habit: habit,
          date: testDate,
        );

        // Assert
        expect(result, isA<Success<bool>>());
        expect((result as Success<bool>).value, isFalse);
      });

      test(
        'returns true when daily goal of 3 is met with multiple logs summing to 3',
        () {
          // Arrange
          final interval = defaultDailyInterval().withCompletionGoal(3).build();
          final log1 = defaultLog().withId('log-1').withLogValue(1).build();
          final log2 = defaultLog().withId('log-2').withLogValue(1).build();
          final log3 = defaultLog().withId('log-3').withLogValue(1).build();
          final habit = HabitBuilder()
              .withIntervals([interval])
              .withCompletionLogs([log1, log2, log3])
              .build();

          // Act
          final result = habitService.isHabitCompletedForDay(
            habit: habit,
            date: testDate,
          );

          // Assert
          expect(result, isA<Success<bool>>());
          expect((result as Success<bool>).value, isTrue);
        },
      );

      test('weekly interval: logs from different days in same week sum up', () {
        // Arrange
        final interval = HabitIntervalBuilder()
            .withGoalUnitId('unit_times')
            .withGoalIntervalType(GoalIntervalType.perWeek)
            .withShowHabitIntervalType(ShowHabitIntervalType.daily)
            .withShowHabitOnDays('1,2,3,4,5,6,7')
            .withCompletionGoal(3)
            .withStartDate(DateTime(2025, 6))
            .withCreatedAt(DateTime(2025, 6))
            .build();

        final log1 = defaultLog()
            .withId('log-1')
            .withLogTime(DateTime(2025, 6, 16))
            .withLogValue(1)
            .build();
        final log2 = defaultLog()
            .withId('log-2')
            .withLogTime(DateTime(2025, 6, 17))
            .withLogValue(1)
            .build();
        final log3 = defaultLog()
            .withId('log-3')
            .withLogTime(DateTime(2025, 6, 18))
            .withLogValue(1)
            .build();

        final habit = HabitBuilder()
            .withIntervals([interval])
            .withCompletionLogs([log1, log2, log3])
            .build();

        // Act
        final result = habitService.isHabitCompletedForDay(
          habit: habit,
          date: testDate,
        );

        // Assert
        expect(result, isA<Success<bool>>());
        expect((result as Success<bool>).value, isTrue);
      });

      test(
        'monthly interval: logs from different days in same month sum up',
        () {
          // Arrange
          final interval = HabitIntervalBuilder()
              .withGoalUnitId('unit_times')
              .withGoalIntervalType(GoalIntervalType.perMonth)
              .withShowHabitIntervalType(ShowHabitIntervalType.daily)
              .withShowHabitOnDays('1,2,3,4,5,6,7')
              .withCompletionGoal(3)
              .withStartDate(DateTime(2025, 6))
              .withCreatedAt(DateTime(2025, 6))
              .build();

          final log1 = defaultLog()
              .withId('log-1')
              .withLogTime(DateTime(2025, 6, 5))
              .withLogValue(1)
              .build();
          final log2 = defaultLog()
              .withId('log-2')
              .withLogTime(DateTime(2025, 6, 10))
              .withLogValue(1)
              .build();
          final log3 = defaultLog()
              .withId('log-3')
              .withLogTime(DateTime(2025, 6, 18))
              .withLogValue(1)
              .build();

          final habit = HabitBuilder()
              .withIntervals([interval])
              .withCompletionLogs([log1, log2, log3])
              .build();

          // Act
          final result = habitService.isHabitCompletedForDay(
            habit: habit,
            date: testDate,
          );

          // Assert
          expect(result, isA<Success<bool>>());
          expect((result as Success<bool>).value, isTrue);
        },
      );

      test('bad habit: returns true when any completions exist', () {
        // Arrange
        final interval = defaultDailyInterval().withCompletionGoal(1).build();
        final log = defaultLog().withLogValue(1).build();
        final habit = HabitBuilder()
            .asBadHabit()
            .withIntervals([interval])
            .withCompletionLogs([log])
            .build();

        // Act
        final result = habitService.isHabitCompletedForDay(
          habit: habit,
          date: testDate,
        );

        // Assert
        expect(result, isA<Success<bool>>());
        expect((result as Success<bool>).value, isTrue);
      });

      test('bad habit: returns false when no completions exist', () {
        // Arrange
        final interval = defaultDailyInterval().withCompletionGoal(1).build();
        final habit = HabitBuilder()
            .asBadHabit()
            .withIntervals([interval])
            .withCompletionLogs([])
            .build();

        // Act
        final result = habitService.isHabitCompletedForDay(
          habit: habit,
          date: testDate,
        );

        // Assert
        expect(result, isA<Success<bool>>());
        expect((result as Success<bool>).value, isFalse);
      });

      test('uses customIntervalOnDay parameter instead of habit interval', () {
        // Arrange, custom interval covers the date even though the habit has none
        final habitInterval = defaultDailyInterval()
            .withStartDate(DateTime(2025, 7))
            .withCreatedAt(DateTime(2025, 7))
            .build();

        final customInterval = defaultDailyInterval()
            .withCompletionGoal(1)
            .build();

        final log = defaultLog().withLogValue(1).build();
        final habit = HabitBuilder()
            .withIntervals([habitInterval])
            .withCompletionLogs([log])
            .build();

        // Act
        final result = habitService.isHabitCompletedForDay(
          habit: habit,
          date: testDate,
          customIntervalOnDay: customInterval,
        );

        // Assert
        expect(result, isA<Success<bool>>());
        expect((result as Success<bool>).value, isTrue);
      });

      test('weight unit conversion: goal 1kg, log 500g returns false', () {
        // Arrange
        final interval = defaultDailyInterval()
            .withGoalUnitId('unit_kg')
            .withCompletionGoal(1)
            .build();
        final log = defaultLog()
            .withUnitId('unit_gram')
            .withLogValue(500)
            .build();
        final habit = HabitBuilder()
            .withIntervals([interval])
            .withCompletionLogs([log])
            .build();

        // Act
        final result = habitService.isHabitCompletedForDay(
          habit: habit,
          date: testDate,
        );

        // Assert
        expect(result, isA<Success<bool>>());
        expect((result as Success<bool>).value, isFalse);
      });

      test('weight unit conversion: goal 1kg, log 1000g returns true', () {
        // Arrange
        final interval = defaultDailyInterval()
            .withGoalUnitId('unit_kg')
            .withCompletionGoal(1)
            .build();
        final log = defaultLog()
            .withUnitId('unit_gram')
            .withLogValue(1000)
            .build();
        final habit = HabitBuilder()
            .withIntervals([interval])
            .withCompletionLogs([log])
            .build();

        // Act
        final result = habitService.isHabitCompletedForDay(
          habit: habit,
          date: testDate,
        );

        // Assert
        expect(result, isA<Success<bool>>());
        expect((result as Success<bool>).value, isTrue);
      });

      test('daily interval only counts logs from the same day', () {
        // Arrange
        final interval = defaultDailyInterval().withCompletionGoal(2).build();
        final logToday = defaultLog()
            .withId('log-today')
            .withLogValue(1)
            .build();
        final logYesterday = defaultLog()
            .withId('log-yesterday')
            .withLogTime(DateTime(2025, 6, 17))
            .withLogValue(1)
            .build();

        final habit = HabitBuilder()
            .withIntervals([interval])
            .withCompletionLogs([logToday, logYesterday])
            .build();

        // Act
        final result = habitService.isHabitCompletedForDay(
          habit: habit,
          date: testDate,
        );

        // Assert
        expect(result, isA<Success<bool>>());
        expect((result as Success<bool>).value, isFalse);
      });
    });

    group('getHabitsForDay', () {
      test(
        'returns habits matching weekday in showHabitOnDays (daily type)',
        () {
          // Arrange
          final interval = defaultDailyInterval()
              .withShowHabitOnDays('3') // Wednesday only
              .build();
          final habit = HabitBuilder().withIntervals([interval]).build();

          // Act
          final result = habitService.getHabitsForDay(
            allHabits: [habit],
            date: testDate,
          );

          // Assert
          expect(result, isA<Success<List<Habit>>>());
          expect((result as Success).value, hasLength(1));
        },
      );

      test('excludes habits not matching weekday', () {
        // Arrange, habit only on Monday but testDate is Wednesday
        final interval = defaultDailyInterval()
            .withShowHabitOnDays('1') // Monday only
            .build();
        final habit = HabitBuilder().withIntervals([interval]).build();

        // Act
        final result = habitService.getHabitsForDay(
          allHabits: [habit],
          date: testDate,
        );

        // Assert
        expect(result, isA<Success<List<Habit>>>());
        expect((result as Success).value, isEmpty);
      });

      test('excludes habits after endDate', () {
        // Arrange
        final interval = defaultDailyInterval().build();
        final habit = HabitBuilder()
            .withIntervals([interval])
            .withEndDate(DateTime(2025, 6, 17)) // ended yesterday
            .build();

        // Act
        final result = habitService.getHabitsForDay(
          allHabits: [habit],
          date: testDate,
        );

        // Assert
        expect(result, isA<Success<List<Habit>>>());
        expect((result as Success).value, isEmpty);
      });

      test('excludes habits before interval startDate', () {
        // Arrange
        final interval = defaultDailyInterval()
            .withStartDate(DateTime(2025, 6, 20))
            .withCreatedAt(DateTime(2025, 6, 20))
            .build();
        final habit = HabitBuilder().withIntervals([interval]).build();

        // Act
        final result = habitService.getHabitsForDay(
          allHabits: [habit],
          date: testDate,
        );

        // Assert
        expect(result, isA<Success<List<Habit>>>());
        expect((result as Success).value, isEmpty);
      });

      test('excludes habits before interval createdAt', () {
        // Arrange, testDate is before createdAt so habit should not show
        final interval = defaultDailyInterval()
            .withStartDate(DateTime(2025, 6, 16))
            .withCreatedAt(DateTime(2025, 6, 19))
            .build();
        final habit = HabitBuilder().withIntervals([interval]).build();

        // Act
        final result = habitService.getHabitsForDay(
          allHabits: [habit],
          date: testDate,
        );

        // Assert
        expect(result, isA<Success<List<Habit>>>());
        expect((result as Success).value, isEmpty);
      });

      test(
        'includes habit when startDate has a time component and date is '
        'start-of-day (regression: selected day chip is normalized to 00:00 '
        'while startDate carries creation-time or UTC-shifted offset)',
        () {
          // Arrange, startDate has a creation time, selected date is local midnight
          final interval = defaultDailyInterval()
              .withStartDate(DateTime(2025, 6, 18, 14, 35))
              .withCreatedAt(DateTime(2025, 6, 18, 14, 35))
              .build();
          final habit = HabitBuilder().withIntervals([interval]).build();

          // Act
          final result = habitService.getHabitsForDay(
            allHabits: [habit],
            date: testDate,
          );

          // Assert
          expect(result, isA<Success<List<Habit>>>());
          expect((result as Success).value, hasLength(1));
        },
      );

      test(
        'includes habit when startDate is a UTC midnight that landed in the '
        'next local day after sync round-trip (e.g. 2025-06-18T00:00Z viewed '
        'from CEST becomes 2025-06-18 02:00 local)',
        () {
          // Arrange, post-sync startDate offset into the day, selected at midnight
          final interval = defaultDailyInterval()
              .withStartDate(DateTime(2025, 6, 18, 2))
              .withCreatedAt(DateTime(2025, 6, 18, 2))
              .build();
          final habit = HabitBuilder().withIntervals([interval]).build();

          // Act
          final result = habitService.getHabitsForDay(
            allHabits: [habit],
            date: testDate,
          );

          // Assert
          expect(result, isA<Success<List<Habit>>>());
          expect((result as Success).value, hasLength(1));
        },
      );

      test('returns empty list when no habits match', () {
        // Arrange
        // Act
        final result = habitService.getHabitsForDay(
          allHabits: [],
          date: testDate,
        );

        // Assert
        expect(result, isA<Success<List<Habit>>>());
        expect((result as Success).value, isEmpty);
      });

      test('monthly show type: includes habit when day-of-month matches', () {
        // Arrange
        final interval = HabitIntervalBuilder()
            .withGoalUnitId('unit_times')
            .withGoalIntervalType(GoalIntervalType.perDay)
            .withShowHabitIntervalType(ShowHabitIntervalType.monthly)
            .withShowHabitOnDays('18') // 18th of each month
            .withStartDate(DateTime(2025, 6))
            .withCreatedAt(DateTime(2025, 6))
            .build();
        final habit = HabitBuilder().withIntervals([interval]).build();

        // Act
        final result = habitService.getHabitsForDay(
          allHabits: [habit],
          date: testDate,
        );

        // Assert
        expect(result, isA<Success<List<Habit>>>());
        expect((result as Success).value, hasLength(1));
      });

      test(
        'monthly show type: excludes habit when day-of-month does not match',
        () {
          // Arrange, habit is on 15th
          final interval = HabitIntervalBuilder()
              .withGoalUnitId('unit_times')
              .withGoalIntervalType(GoalIntervalType.perDay)
              .withShowHabitIntervalType(ShowHabitIntervalType.monthly)
              .withShowHabitOnDays('15') // 15th of each month
              .withStartDate(DateTime(2025, 6))
              .withCreatedAt(DateTime(2025, 6))
              .build();
          final habit = HabitBuilder().withIntervals([interval]).build();

          // Act
          final result = habitService.getHabitsForDay(
            allHabits: [habit],
            date: testDate,
          );

          // Assert
          expect(result, isA<Success<List<Habit>>>());
          expect((result as Success).value, isEmpty);
        },
      );
    });

    group('getHabitStatusForDay', () {
      test('returns Failure when no interval found for date', () {
        // Arrange
        final interval = defaultDailyInterval()
            .withStartDate(DateTime(2025, 7))
            .withCreatedAt(DateTime(2025, 7))
            .build();
        final habit = HabitBuilder().withIntervals([interval]).build();

        // Act
        final result = habitService.getHabitStatusForDay(
          habit: habit,
          date: testDate,
        );

        // Assert
        expect(result, isA<Failure<HabitStatus>>());
      });

      test('returns completed status when daily goal is met', () {
        // Arrange
        final interval = defaultDailyInterval().withCompletionGoal(1).build();
        final log = defaultLog().withLogValue(1).build();
        final habit = HabitBuilder()
            .withIntervals([interval])
            .withCompletionLogs([log])
            .build();

        // Act
        final result = habitService.getHabitStatusForDay(
          habit: habit,
          date: testDate,
        );

        // Assert
        expect(result, isA<Success<HabitStatus>>());
        final status = (result as Success<HabitStatus>).value;
        expect(status.status, HabitCompletionStatus.completed);
        expect(status.currentCompletionsInInterval, 1.0);
        expect(status.habitId, habit.id);
        expect(status.date, testDate);
      });

      test('returns inProgress when goal not met and date is today', () {
        // Arrange
        MockableDate.setTestNow(testDate);
        final interval = defaultDailyInterval().withCompletionGoal(3).build();
        final log = defaultLog().withLogValue(1).build();
        final habit = HabitBuilder()
            .withIntervals([interval])
            .withCompletionLogs([log])
            .build();

        // Act
        final result = habitService.getHabitStatusForDay(
          habit: habit,
          date: testDate,
        );

        // Assert
        expect(result, isA<Success<HabitStatus>>());
        final status = (result as Success<HabitStatus>).value;
        expect(status.status, HabitCompletionStatus.inProgress);
        expect(status.currentCompletionsInInterval, 1.0);
      });

      test('returns missed when goal not met and date is in the past', () {
        // Arrange, today is past the test date
        MockableDate.setTestNow(DateTime(2025, 6, 19, 12));
        final interval = defaultDailyInterval().withCompletionGoal(2).build();
        final habit = HabitBuilder()
            .withIntervals([interval])
            .withCompletionLogs([])
            .build();

        // Act
        final result = habitService.getHabitStatusForDay(
          habit: habit,
          date: testDate,
        );

        // Assert
        expect(result, isA<Success<HabitStatus>>());
        final status = (result as Success<HabitStatus>).value;
        expect(status.status, HabitCompletionStatus.missed);
        expect(status.currentCompletionsInInterval, 0.0);
      });

      test('returns badHabitReset when bad habit has completions', () {
        // Arrange
        final interval = defaultDailyInterval().withCompletionGoal(1).build();
        final log = defaultLog().withLogValue(1).build();
        final habit = HabitBuilder()
            .asBadHabit()
            .withIntervals([interval])
            .withCompletionLogs([log])
            .build();

        // Act
        final result = habitService.getHabitStatusForDay(
          habit: habit,
          date: testDate,
        );

        // Assert
        expect(result, isA<Success<HabitStatus>>());
        final status = (result as Success<HabitStatus>).value;
        expect(status.status, HabitCompletionStatus.badHabitReset);
      });

      test('returns badHabitFree when bad habit has no completions', () {
        // Arrange
        final interval = defaultDailyInterval().withCompletionGoal(1).build();
        final habit = HabitBuilder()
            .asBadHabit()
            .withIntervals([interval])
            .withCompletionLogs([])
            .build();

        // Act
        final result = habitService.getHabitStatusForDay(
          habit: habit,
          date: testDate,
        );

        // Assert
        expect(result, isA<Success<HabitStatus>>());
        final status = (result as Success<HabitStatus>).value;
        expect(status.status, HabitCompletionStatus.badHabitFree);
      });

      test(
        'returns correct currentCompletionsInInterval with multiple logs',
        () {
          // Arrange
          final interval = defaultDailyInterval().withCompletionGoal(5).build();
          final log1 = defaultLog().withId('log-1').withLogValue(1.5).build();
          final log2 = defaultLog().withId('log-2').withLogValue(1).build();
          final log3 = defaultLog().withId('log-3').withLogValue(1).build();
          final habit = HabitBuilder()
              .withIntervals([interval])
              .withCompletionLogs([log1, log2, log3])
              .build();

          // Act
          final result = habitService.getHabitStatusForDay(
            habit: habit,
            date: testDate,
          );

          // Assert
          expect(result, isA<Success<HabitStatus>>());
          final status = (result as Success<HabitStatus>).value;
          expect(status.currentCompletionsInInterval, 3.5);
        },
      );
    });
  });
}
