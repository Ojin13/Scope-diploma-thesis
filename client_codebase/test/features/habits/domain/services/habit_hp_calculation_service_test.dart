import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/services/habit_hp_calculation_service.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../../helpers/builders/habit_builder.dart';
import '../../../../helpers/builders/habit_completion_log_builder.dart';
import '../../../../helpers/builders/habit_interval_builder.dart';
import '../../../../helpers/builders/habit_unit_builder.dart';

void main() {
  // Pin date: Friday, June 20, 2025
  final testToday = DateTime(2025, 6, 20);

  setUp(() {
    MockableDate.setTestNow(testToday);
  });

  tearDown(MockableDate.resetTestNow);

  ({Habit habit, List<HabitCompletionLog> logs}) buildGoodHabit({
    required DateTime startDate,
    List<DateTime> logDates = const [],
    double completionGoal = 1.0,
    double logValue = 1.0,
    String showHabitOnDays = '1,2,3,4,5,6,7',
  }) {
    final habitUnit = HabitUnitBuilder()
        .withId(DefaultDbData.unitTimesId)
        .withName('times')
        .build();

    final interval = HabitIntervalBuilder()
        .withStartDate(startDate)
        .withCreatedAt(startDate)
        .withGoalIntervalType(GoalIntervalType.perDay)
        .withShowHabitIntervalType(ShowHabitIntervalType.daily)
        .withShowHabitOnDays(showHabitOnDays)
        .withCompletionGoal(completionGoal)
        .withHabitUnitId(DefaultDbData.unitTimesId)
        .withGoalUnitId(DefaultDbData.unitTimesId)
        .build();

    final completionLogs = <HabitCompletionLog>[];
    for (var i = 0; i < logDates.length; i++) {
      final log = HabitCompletionLogBuilder()
          .withId('log-$i')
          .withLogTime(logDates[i])
          .withLogValue(logValue)
          .withUnitId(DefaultDbData.unitTimesId)
          .withIntervalId('test-interval-id')
          .build();
      completionLogs.add(log);
    }

    final habit = HabitBuilder()
        .withStartDate(startDate)
        .withCreatedAt(startDate)
        .withHabitUnit(habitUnit)
        .withIntervals([interval])
        .withCompletionLogs(completionLogs)
        .build();

    return (habit: habit, logs: completionLogs);
  }

  ({Habit habit, List<HabitCompletionLog> logs}) buildBadHabit({
    required DateTime startDate,
    List<DateTime> logDates = const [],
    double logValue = 1.0,
    String showHabitOnDays = '1,2,3,4,5,6,7',
  }) {
    final habitUnit = HabitUnitBuilder()
        .withId(DefaultDbData.unitTimesId)
        .withName('times')
        .build();

    final interval = HabitIntervalBuilder()
        .withStartDate(startDate)
        .withCreatedAt(startDate)
        .withGoalIntervalType(GoalIntervalType.perDay)
        .withShowHabitIntervalType(ShowHabitIntervalType.daily)
        .withShowHabitOnDays(showHabitOnDays)
        .withCompletionGoal(1)
        .withHabitUnitId(DefaultDbData.unitTimesId)
        .withGoalUnitId(DefaultDbData.unitTimesId)
        .build();

    final completionLogs = <HabitCompletionLog>[];
    for (var i = 0; i < logDates.length; i++) {
      final log = HabitCompletionLogBuilder()
          .withId('log-$i')
          .withLogTime(logDates[i])
          .withLogValue(logValue)
          .withUnitId(DefaultDbData.unitTimesId)
          .withIntervalId('test-interval-id')
          .build();
      completionLogs.add(log);
    }

    final habit = HabitBuilder()
        .withStartDate(startDate)
        .withCreatedAt(startDate)
        .asBadHabit()
        .withHabitUnit(habitUnit)
        .withIntervals([interval])
        .withCompletionLogs(completionLogs)
        .build();

    return (habit: habit, logs: completionLogs);
  }

  group('HabitHpCalculationService', () {
    group('Good habit scenarios', () {
      test(
        'returns initial HP of 85 when habit started today with no logs',
        () {
          // Arrange
          final setup = buildGoodHabit(startDate: testToday);

          // Act
          final result = HabitHpCalculationService.calculateHabitHp(
            habit: setup.habit,
            completionLogs: setup.logs,
          );

          // Assert
          expect(result, 85);
        },
      );

      test('adds completionHeal (+5) for a past show day with logs', () {
        // Arrange
        final yesterday = DateTime(2025, 6, 19);
        final setup = buildGoodHabit(
          startDate: yesterday,
          logDates: [yesterday],
          // logValue below goal so it is not fully completed
          logValue: 0.5,
          completionGoal: 2,
        );

        // Act
        final result = HabitHpCalculationService.calculateHabitHp(
          habit: setup.habit,
          completionLogs: setup.logs,
        );

        // Assert
        // Day June 19 (past, has logs, not fully completed): +5
        // Day June 20 (today, no logs): no penalty
        // Total: 85 + 5 = 90
        expect(result, 90);
      });

      test(
        'adds completionHeal + fullCompletionBonusHeal (+8) for a fully completed past show day',
        () {
          // Arrange
          final yesterday = DateTime(2025, 6, 19);
          final setup = buildGoodHabit(
            startDate: yesterday,
            logDates: [yesterday],
          );

          // Act
          final result = HabitHpCalculationService.calculateHabitHp(
            habit: setup.habit,
            completionLogs: setup.logs,
          );

          // Assert
          // Day June 19 (past, has logs + fully completed): +5 + 3 = +8
          // Day June 20 (today, no logs): no penalty
          // Total: 85 + 8 = 93
          expect(result, 93);
        },
      );

      test('applies penalty (-5) for a past show day without logs', () {
        // Arrange
        final yesterday = DateTime(2025, 6, 19);
        final setup = buildGoodHabit(startDate: yesterday);

        // Act
        final result = HabitHpCalculationService.calculateHabitHp(
          habit: setup.habit,
          completionLogs: setup.logs,
        );

        // Assert
        // Day June 19 (past, no logs): -5
        // Day June 20 (today, no logs): no penalty
        // Total: 85 - 5 = 80
        expect(result, 80);
      });

      test('does not penalize today even with no logs', () {
        // Arrange
        final setup = buildGoodHabit(startDate: testToday);

        // Act
        final result = HabitHpCalculationService.calculateHabitHp(
          habit: setup.habit,
          completionLogs: setup.logs,
        );

        // Assert
        expect(result, 85);
      });

      test(
        'skips non-show days (habit shows Mon/Wed/Fri only, Tuesday has no effect)',
        () {
          // Arrange
          final monday = DateTime(2025, 6, 16);
          final setup = buildGoodHabit(
            startDate: monday,
            showHabitOnDays: '1,3,5',
          );

          // Act
          final result = HabitHpCalculationService.calculateHabitHp(
            habit: setup.habit,
            completionLogs: setup.logs,
          );

          // Assert
          // Active days: Mon 16, Wed 18, Fri 20
          // Mon 16 (past, no logs): -5
          // Tue 17: not a show day, skipped
          // Wed 18 (past, no logs): -5
          // Thu 19: not a show day, skipped
          // Fri 20 (today, no logs): no penalty
          // Total: 85 - 5 - 5 = 75
          expect(result, 75);
        },
      );

      test('caps HP at maxHpValue (100)', () {
        // Arrange
        // 20 past days * (+5 + 3) = +160, capped at 100
        final startDate = DateTime(2025, 5, 31);
        final logDates = <DateTime>[];
        for (var i = 0; i < 20; i++) {
          logDates.add(startDate.add(Duration(days: i)));
        }

        final setup = buildGoodHabit(
          startDate: startDate,
          logDates: logDates,
        );

        // Act
        final result = HabitHpCalculationService.calculateHabitHp(
          habit: setup.habit,
          completionLogs: setup.logs,
        );

        // Assert
        expect(result, 100);
      });

      test('caps HP at minHpValue (0)', () {
        // Arrange
        // 20 past days * -5 = -100, so 85 - 100 = -15 capped at 0
        final startDate = DateTime(2025, 5, 31);
        final setup = buildGoodHabit(startDate: startDate);

        // Act
        final result = HabitHpCalculationService.calculateHabitHp(
          habit: setup.habit,
          completionLogs: setup.logs,
        );

        // Assert
        expect(result, 0);
      });
    });

    group('Bad habit scenarios', () {
      test(
        'applies badHabitPenalty (+10) when bad habit has logs on a show day',
        () {
          // Arrange
          final yesterday = DateTime(2025, 6, 19);
          final setup = buildBadHabit(
            startDate: yesterday,
            logDates: [yesterday],
          );

          // Act
          final result = HabitHpCalculationService.calculateHabitHp(
            habit: setup.habit,
            completionLogs: setup.logs,
          );

          // Assert
          // Day June 19 (past, has logs): +10 (bad habit penalty)
          // Day June 20 (today, no logs): no change
          // Total: 85 + 10 = 95
          expect(result, 95);
        },
      );

      test(
        'applies badHabitAvoidanceReward (-5) when bad habit has no logs on a past show day',
        () {
          // Arrange
          final yesterday = DateTime(2025, 6, 19);
          final setup = buildBadHabit(startDate: yesterday);

          // Act
          final result = HabitHpCalculationService.calculateHabitHp(
            habit: setup.habit,
            completionLogs: setup.logs,
          );

          // Assert
          // Day June 19 (past, no logs): -5 (avoidance reward)
          // Day June 20 (today, no logs): no change
          // Total: 85 - 5 = 80
          expect(result, 80);
        },
      );

      test('does not change HP for bad habit today with no logs', () {
        // Arrange
        final setup = buildBadHabit(startDate: testToday);

        // Act
        final result = HabitHpCalculationService.calculateHabitHp(
          habit: setup.habit,
          completionLogs: setup.logs,
        );

        // Assert
        expect(result, 85);
      });
    });

    group('Multi-day scenarios', () {
      test(
        'accumulates correctly: two fully completed days + one missed day for good habit',
        () {
          // Arrange
          // Habit started June 17 (Tuesday)
          // June 17: fully completed (+5 + 3 = +8)
          // June 18: fully completed (+5 + 3 = +8)
          // June 19: missed (-5)
          // June 20: today, no logs (no penalty)
          final startDate = DateTime(2025, 6, 17);
          final setup = buildGoodHabit(
            startDate: startDate,
            logDates: [DateTime(2025, 6, 17), DateTime(2025, 6, 18)],
          );

          // Act
          final result = HabitHpCalculationService.calculateHabitHp(
            habit: setup.habit,
            completionLogs: setup.logs,
          );

          // Assert: 85 + 8 = 93, 93 + 8 = 100 (capped), 100 - 5 = 95
          expect(result, 95);
        },
      );

      test('multiple days accumulate for bad habit', () {
        // Arrange
        // Bad habit started June 16 (Monday)
        // June 16: no logs (past, avoidance reward): -5
        // June 17: logged (penalty): +10
        // June 18: no logs (past, avoidance reward): -5
        // June 19: logged (penalty): +10
        // June 20: today, no logs: no change
        final startDate = DateTime(2025, 6, 16);
        final setup = buildBadHabit(
          startDate: startDate,
          logDates: [DateTime(2025, 6, 17), DateTime(2025, 6, 19)],
        );

        // Act
        final result = HabitHpCalculationService.calculateHabitHp(
          habit: setup.habit,
          completionLogs: setup.logs,
        );

        // Assert: 85 - 5 + 10 - 5 + 10 = 95
        expect(result, 95);
      });

      test('multiple days accumulate with mixed completion for good habit', () {
        // Arrange
        // Habit started June 15 (Sunday)
        // June 15: missed (-5) -> 80
        // June 16: completed, not full (+5) -> 85
        // June 17: missed (-5) -> 80
        // June 18: completed, not full (+5) -> 85
        // June 19: missed (-5) -> 80
        // June 20: today, no logs -> 80
        final startDate = DateTime(2025, 6, 15);
        final setup = buildGoodHabit(
          startDate: startDate,
          logDates: [DateTime(2025, 6, 16), DateTime(2025, 6, 18)],
          logValue: 0.5,
          completionGoal: 2,
        );

        // Act
        final result = HabitHpCalculationService.calculateHabitHp(
          habit: setup.habit,
          completionLogs: setup.logs,
        );

        // Assert: 85 - 5 + 5 - 5 + 5 - 5 = 80
        expect(result, 80);
      });
    });

    group('Edge cases', () {
      test('bad habit log on today still applies penalty (+10)', () {
        // Arrange
        final setup = buildBadHabit(
          startDate: testToday,
          logDates: [testToday],
        );

        // Act
        final result = HabitHpCalculationService.calculateHabitHp(
          habit: setup.habit,
          completionLogs: setup.logs,
        );

        // Assert
        // Day June 20 (today, has logs): +10 (bad habit penalty applies even on today)
        // Total: 85 + 10 = 95
        expect(result, 95);
      });

      test('good habit log on today grants completionHeal (+5)', () {
        // Arrange
        final setup = buildGoodHabit(
          startDate: testToday,
          logDates: [testToday],
          logValue: 0.5,
          completionGoal: 2,
        );

        // Act
        final result = HabitHpCalculationService.calculateHabitHp(
          habit: setup.habit,
          completionLogs: setup.logs,
        );

        // Assert
        // Day June 20 (today, has logs, not fully completed): +5
        // Total: 85 + 5 = 90
        expect(result, 90);
      });
    });

    // these tests only assert anything in a DST timezone, CI pins TZ=Europe/Prague
    group('DST-safe iteration', () {
      test(
        "today's log still heals HP when the loop crosses a DST boundary",
        () {
          // today is post-DST, startDate is pre-DST. 19 missed days push HP to 0
          // so each heal is observable from the floor.
          final today = DateTime(2026, 4, 5);
          final yesterday = DateTime(2026, 4, 4);
          MockableDate.setTestNow(today);

          final setup = buildGoodHabit(
            startDate: DateTime(2026, 3, 15),
            logDates: [yesterday, today],
          );

          final result = HabitHpCalculationService.calculateHabitHp(
            habit: setup.habit,
            completionLogs: setup.logs,
          );

          // 19 missed days drop HP to 0, then two +8 heals from yesterday and today
          expect(
            result,
            16,
            reason:
                "Both yesterday's and today's logs must apply; a "
                'DST-drifted loop silently drops today.',
          );
        },
      );

      test(
        'logs landing on the DST transition day itself still count',
        () {
          // Mar 29 is the spring-forward day, log key is local midnight
          final transitionDay = DateTime(2026, 3, 29);
          final today = DateTime(2026, 3, 30);
          MockableDate.setTestNow(today);

          // short window, only Mar 29 has a log
          final setup = buildGoodHabit(
            startDate: DateTime(2026, 3, 28),
            logDates: [transitionDay],
          );

          final result = HabitHpCalculationService.calculateHabitHp(
            habit: setup.habit,
            completionLogs: setup.logs,
          );

          // 85 - 5 (Mar 28 missed) + 8 (Mar 29 full) = 88, today has no penalty
          expect(
            result,
            88,
            reason:
                'Log on the DST transition day must heal +8 (heal + full '
                'completion) via the logsByDay lookup.',
          );
        },
      );
    });
  });
}
