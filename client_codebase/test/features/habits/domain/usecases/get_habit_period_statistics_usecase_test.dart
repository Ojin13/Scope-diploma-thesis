import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_period_statistics_dto.dart';
import 'package:scope/features/habits/domain/usecases/get_habit_period_statistics_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late GetHabitPeriodStatisticsUseCase usecase;

  setUpAll(initTestEnvironment);

  setUp(() {
    usecase = GetHabitPeriodStatisticsUseCase();
  });

  group('GetHabitPeriodStatisticsUseCase', () {
    group('when habit has no active interval', () {
      test('returns Failure', () {
        // Arrange
        final habit = HabitBuilder().build();
        final params = HabitPeriodStatisticsParams(
          habit: habit,
          startDate: DateTime(2025, 6),
          endDate: DateTime(2025, 6, 30),
        );

        // Act
        final result = usecase(params);

        // Assert
        expect(result, isA<Failure<HabitPeriodStatisticsDto>>());
      });
    });

    group('when habit has active interval but no logs in period', () {
      test('returns Success with zero totals', () {
        // Arrange
        final interval = HabitIntervalBuilder()
            .withId('interval-1')
            .withHabitId('habit-1')
            .build();

        final habit = HabitBuilder().withId('habit-1').withIntervals([
          interval,
        ]).build();

        final params = HabitPeriodStatisticsParams(
          habit: habit,
          startDate: DateTime(2025, 6),
          endDate: DateTime(2025, 6, 30),
        );

        // Act
        final result = usecase(params);

        // Assert
        expect(result, isA<Success<HabitPeriodStatisticsDto>>());
        final dto = (result as Success<HabitPeriodStatisticsDto>).value;
        expect(dto.totalCompletions, 0.0);
        expect(dto.averagePerDay, 0.0);
        expect(dto.daysInPeriod, 30);
      });
    });

    group('when habit has logs in period', () {
      test(
        'returns correct totalCompletions, averagePerDay, and daysInPeriod',
        () {
          // Arrange
          final interval = HabitIntervalBuilder()
              .withId('interval-1')
              .withHabitId('habit-1')
              .build();

          final logs = [
            HabitCompletionLogBuilder()
                .withId('log-1')
                .withHabitId('habit-1')
                .withLogValue(3)
                .withLogTime(DateTime(2025, 6, 5))
                .build(),
            HabitCompletionLogBuilder()
                .withId('log-2')
                .withHabitId('habit-1')
                .withLogValue(2)
                .withLogTime(DateTime(2025, 6, 15))
                .build(),
            HabitCompletionLogBuilder()
                .withId('log-3')
                .withHabitId('habit-1')
                .withLogValue(5)
                .withLogTime(DateTime(2025, 6, 25))
                .build(),
          ];

          final habit = HabitBuilder()
              .withId('habit-1')
              .withIntervals([interval])
              .withCompletionLogs(logs)
              .build();

          final params = HabitPeriodStatisticsParams(
            habit: habit,
            startDate: DateTime(2025, 6),
            endDate: DateTime(2025, 6, 30),
          );

          // Act
          final result = usecase(params);

          // Assert
          expect(result, isA<Success<HabitPeriodStatisticsDto>>());
          final dto = (result as Success<HabitPeriodStatisticsDto>).value;
          expect(dto.totalCompletions, 10.0);
          expect(dto.daysInPeriod, 30);
          expect(dto.averagePerDay, closeTo(10.0 / 30, 0.0001));
        },
      );
    });

    group('when habit has logs partially in and out of period', () {
      test('only counts logs within the date range', () {
        // Arrange
        final interval = HabitIntervalBuilder()
            .withId('interval-1')
            .withHabitId('habit-1')
            .build();

        final logs = [
          HabitCompletionLogBuilder()
              .withId('log-before')
              .withHabitId('habit-1')
              .withLogValue(7)
              .withLogTime(DateTime(2025, 5, 31))
              .build(),
          HabitCompletionLogBuilder()
              .withId('log-in-1')
              .withHabitId('habit-1')
              .withLogValue(4)
              .withLogTime(DateTime(2025, 6))
              .build(),
          HabitCompletionLogBuilder()
              .withId('log-in-2')
              .withHabitId('habit-1')
              .withLogValue(6)
              .withLogTime(DateTime(2025, 6, 30))
              .build(),
          HabitCompletionLogBuilder()
              .withId('log-after')
              .withHabitId('habit-1')
              .withLogValue(9)
              .withLogTime(DateTime(2025, 7))
              .build(),
        ];

        final habit = HabitBuilder()
            .withId('habit-1')
            .withIntervals([interval])
            .withCompletionLogs(logs)
            .build();

        final params = HabitPeriodStatisticsParams(
          habit: habit,
          startDate: DateTime(2025, 6),
          endDate: DateTime(2025, 6, 30),
        );

        // Act
        final result = usecase(params);

        // Assert
        expect(result, isA<Success<HabitPeriodStatisticsDto>>());
        final dto = (result as Success<HabitPeriodStatisticsDto>).value;
        expect(dto.totalCompletions, 10.0);
        expect(dto.daysInPeriod, 30);
        expect(dto.averagePerDay, closeTo(10.0 / 30, 0.0001));
      });
    });

    group('when start and end date are the same (1-day period)', () {
      test(
        'returns daysInPeriod = 1 and correct average without division by zero',
        () {
          // Arrange
          final interval = HabitIntervalBuilder()
              .withId('interval-1')
              .withHabitId('habit-1')
              .build();

          final logs = [
            HabitCompletionLogBuilder()
                .withId('log-1')
                .withHabitId('habit-1')
                .withLogValue(3)
                .withLogTime(DateTime(2025, 6, 15, 10, 30))
                .build(),
            HabitCompletionLogBuilder()
                .withId('log-2')
                .withHabitId('habit-1')
                .withLogValue(2)
                .withLogTime(DateTime(2025, 6, 15, 18))
                .build(),
          ];

          final habit = HabitBuilder()
              .withId('habit-1')
              .withIntervals([interval])
              .withCompletionLogs(logs)
              .build();

          final params = HabitPeriodStatisticsParams(
            habit: habit,
            startDate: DateTime(2025, 6, 15),
            endDate: DateTime(2025, 6, 15),
          );

          // Act
          final result = usecase(params);

          // Assert
          expect(result, isA<Success<HabitPeriodStatisticsDto>>());
          final dto = (result as Success<HabitPeriodStatisticsDto>).value;
          expect(dto.totalCompletions, 5.0);
          expect(dto.daysInPeriod, 1);
          expect(dto.averagePerDay, 5.0);
        },
      );
    });

    group('error handling', () {
      test(
        'handles unknown goalUnitId gracefully by treating it as custom unit',
        () {
          // Arrange
          final interval = HabitIntervalBuilder()
              .withGoalUnitId('non-existent-unit')
              .build();

          final habit = HabitBuilder()
              .withIntervals([interval])
              .withCompletionLogs([
                HabitCompletionLogBuilder()
                    .withUnitId('non-existent-unit')
                    .withLogTime(DateTime(2025, 6, 15))
                    .withLogValue(2)
                    .build(),
              ])
              .build();

          final params = HabitPeriodStatisticsParams(
            habit: habit,
            startDate: DateTime(2025, 6),
            endDate: DateTime(2025, 6, 30),
          );

          // Act
          final result = usecase(params);

          // Assert
          expect(result, isA<Success<HabitPeriodStatisticsDto>>());
          final dto = (result as Success<HabitPeriodStatisticsDto>).value;
          expect(dto.totalCompletions, 2.0);
        },
      );
    });
  });
}
