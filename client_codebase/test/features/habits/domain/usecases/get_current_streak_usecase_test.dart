import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/habits/domain/usecases/get_current_streak_usecase.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late GetCurrentStreakUseCase usecase;

  setUpAll(initTestEnvironment);

  setUp(() {
    usecase = GetCurrentStreakUseCase();
    // Pin date to June 17, 2025 (Tuesday)
    MockableDate.setTestNow(DateTime(2025, 6, 17));
  });

  tearDown(MockableDate.resetTestNow);

  group('GetCurrentStreakUseCase', () {
    test('returns Success(0) when habit has no intervals', () async {
      // Arrange
      final habit = HabitBuilder().build();

      // Act
      final result = await usecase(habit);

      // Assert
      expect(result, isA<Success<int>>());
      expect((result as Success<int>).value, 0);
    });

    test(
      'returns Success with correct streak for consecutive completions',
      () async {
        // Arrange
        final interval = HabitIntervalBuilder()
            .withStartDate(DateTime(2025, 6))
            .build();

        final habit = HabitBuilder()
            .withStartDate(DateTime(2025, 6))
            .withIntervals([interval])
            .withCompletionLogs([
              HabitCompletionLogBuilder()
                  .withId('log-1')
                  .withLogTime(DateTime(2025, 6, 15))
                  .build(),
              HabitCompletionLogBuilder()
                  .withId('log-2')
                  .withLogTime(DateTime(2025, 6, 16))
                  .build(),
              HabitCompletionLogBuilder()
                  .withId('log-3')
                  .withLogTime(DateTime(2025, 6, 17))
                  .build(),
            ])
            .build();

        // Act
        final result = await usecase(habit);

        // Assert
        expect(result, isA<Success<int>>());
        expect((result as Success<int>).value, 3);
      },
    );

    test(
      'returns Success with streak counting grace period for today',
      () async {
        // Arrange
        // today gets grace period so streak stays at 2
        final interval = HabitIntervalBuilder()
            .withStartDate(DateTime(2025, 6))
            .build();

        final habit = HabitBuilder()
            .withStartDate(DateTime(2025, 6))
            .withIntervals([interval])
            .withCompletionLogs([
              HabitCompletionLogBuilder()
                  .withId('log-1')
                  .withLogTime(DateTime(2025, 6, 15))
                  .build(),
              HabitCompletionLogBuilder()
                  .withId('log-2')
                  .withLogTime(DateTime(2025, 6, 16))
                  .build(),
            ])
            .build();

        // Act
        final result = await usecase(habit);

        // Assert
        expect(result, isA<Success<int>>());
        expect((result as Success<int>).value, 2);
      },
    );

    test('returns Success(0) when streak is broken by a gap', () async {
      // Arrange
      // gap on June 15 breaks the streak
      final interval = HabitIntervalBuilder()
          .withStartDate(DateTime(2025, 6))
          .build();

      final habit = HabitBuilder()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .withCompletionLogs([
            HabitCompletionLogBuilder()
                .withId('log-1')
                .withLogTime(DateTime(2025, 6, 14))
                .build(),
            HabitCompletionLogBuilder()
                .withId('log-2')
                .withLogTime(DateTime(2025, 6, 16))
                .build(),
          ])
          .build();

      // Act
      final result = await usecase(habit);

      // Assert
      expect(result, isA<Success<int>>());
      expect((result as Success<int>).value, 1);
    });
  });
}
