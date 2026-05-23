import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/usecases/get_total_habit_completions_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late GetTotalHabitCompletionsUseCase usecase;
  late MockHabitRepository mockHabitRepository;
  late MockHabitIntervalRepository mockHabitIntervalRepository;
  late MockHabitCompletionLogRepository mockHabitCompletionLogRepository;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockHabitRepository = MockHabitRepository();
    mockHabitIntervalRepository = MockHabitIntervalRepository();
    mockHabitCompletionLogRepository = MockHabitCompletionLogRepository();
    usecase = GetTotalHabitCompletionsUseCase(
      mockHabitRepository,
      mockHabitIntervalRepository,
      mockHabitCompletionLogRepository,
    );
  });

  group('GetTotalHabitCompletionsUseCase', () {
    const habitId = 'test-habit-id';

    group('when habit has no intervals', () {
      test('returns Success with 0.0', () async {
        // Arrange
        final habit = HabitBuilder().withId(habitId).build();

        when(
          () => mockHabitRepository.getById(habitId),
        ).thenAnswer((_) async => Success(habit));
        when(
          () => mockHabitIntervalRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success(<HabitInterval>[]));
        when(
          () => mockHabitCompletionLogRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success(<HabitCompletionLog>[]));

        // Act
        final result = await usecase(habitId);

        // Assert
        expect(result, isA<Success<double>>());
        expect((result as Success<double>).value, 0.0);
      });
    });

    group('when getById fails', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () => mockHabitRepository.getById(habitId),
        ).thenAnswer((_) async => const Failure('habit not found'));

        // Act
        final result = await usecase(habitId);

        // Assert
        expect(result, isA<Failure<double>>());
      });
    });

    group('when getSnapshot for intervals fails', () {
      test('returns Failure', () async {
        // Arrange
        final habit = HabitBuilder().withId(habitId).build();

        when(
          () => mockHabitRepository.getById(habitId),
        ).thenAnswer((_) async => Success(habit));
        when(
          () => mockHabitIntervalRepository.getSnapshot(),
        ).thenAnswer((_) async => const Failure('intervals error'));

        // Act
        final result = await usecase(habitId);

        // Assert
        expect(result, isA<Failure<double>>());
      });
    });

    group('when getSnapshot for completion logs fails', () {
      test('returns Failure', () async {
        // Arrange
        final habit = HabitBuilder().withId(habitId).build();

        when(
          () => mockHabitRepository.getById(habitId),
        ).thenAnswer((_) async => Success(habit));
        when(
          () => mockHabitIntervalRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success(<HabitInterval>[]));
        when(
          () => mockHabitCompletionLogRepository.getSnapshot(),
        ).thenAnswer((_) async => const Failure('logs error'));

        // Act
        final result = await usecase(habitId);

        // Assert
        expect(result, isA<Failure<double>>());
      });
    });

    group('when habit has intervals and logs', () {
      test('returns correct total for custom unit logs', () async {
        // Arrange
        final habit = HabitBuilder().withId(habitId).build();
        final interval = HabitIntervalBuilder()
            .withId('interval-1')
            .withHabitId(habitId)
            .withGoalUnitId('custom-goal-unit')
            .withCreatedAt(DateTime(2025, 6, 10))
            .build();
        final logs = [
          HabitCompletionLogBuilder()
              .withId('log-1')
              .withHabitId(habitId)
              .withUnitId('custom-goal-unit')
              .withLogValue(5)
              .build(),
          HabitCompletionLogBuilder()
              .withId('log-2')
              .withHabitId(habitId)
              .withUnitId('custom-goal-unit')
              .withLogValue(7)
              .build(),
          HabitCompletionLogBuilder()
              .withId('log-3')
              .withHabitId(habitId)
              .withUnitId('custom-goal-unit')
              .withLogValue(3)
              .build(),
        ];

        when(
          () => mockHabitRepository.getById(habitId),
        ).thenAnswer((_) async => Success(habit));
        when(
          () => mockHabitIntervalRepository.getSnapshot(),
        ).thenAnswer((_) async => Success([interval]));
        when(
          () => mockHabitCompletionLogRepository.getSnapshot(),
        ).thenAnswer((_) async => Success(logs));

        // Act
        final result = await usecase(habitId);

        // Assert
        expect(result, isA<Success<double>>());
        expect((result as Success<double>).value, 15.0);
      });

      test('filters intervals and logs to only matching habitId', () async {
        // Arrange
        final habit = HabitBuilder().withId(habitId).build();
        final matchingInterval = HabitIntervalBuilder()
            .withId('interval-1')
            .withHabitId(habitId)
            .withGoalUnitId('custom-goal-unit')
            .withCreatedAt(DateTime(2025, 6, 10))
            .build();
        final otherInterval = HabitIntervalBuilder()
            .withId('interval-other')
            .withHabitId('other-habit')
            .build();
        final matchingLog = HabitCompletionLogBuilder()
            .withId('log-1')
            .withHabitId(habitId)
            .withUnitId('custom-goal-unit')
            .withLogValue(5)
            .build();
        final otherLog = HabitCompletionLogBuilder()
            .withId('log-other')
            .withHabitId('other-habit')
            .withLogValue(999)
            .build();

        when(
          () => mockHabitRepository.getById(habitId),
        ).thenAnswer((_) async => Success(habit));
        when(
          () => mockHabitIntervalRepository.getSnapshot(),
        ).thenAnswer((_) async => Success([matchingInterval, otherInterval]));
        when(
          () => mockHabitCompletionLogRepository.getSnapshot(),
        ).thenAnswer((_) async => Success([matchingLog, otherLog]));

        // Act
        final result = await usecase(habitId);

        // Assert
        expect(result, isA<Success<double>>());
        expect((result as Success<double>).value, 5.0);
      });

      test('uses latest interval when multiple intervals exist', () async {
        // Arrange
        final habit = HabitBuilder().withId(habitId).build();
        final olderInterval = HabitIntervalBuilder()
            .withId('interval-old')
            .withHabitId(habitId)
            .withGoalUnitId('custom-goal-unit')
            .withCreatedAt(DateTime(2025, 6))
            .withEndDate(DateTime(2025, 6, 10))
            .build();
        final newerInterval = HabitIntervalBuilder()
            .withId('interval-new')
            .withHabitId(habitId)
            .withGoalUnitId('custom-goal-unit')
            .withCreatedAt(DateTime(2025, 6, 20))
            .build();
        final log = HabitCompletionLogBuilder()
            .withId('log-1')
            .withHabitId(habitId)
            .withUnitId('custom-goal-unit')
            .withLogValue(8)
            .build();

        when(
          () => mockHabitRepository.getById(habitId),
        ).thenAnswer((_) async => Success(habit));
        when(
          () => mockHabitIntervalRepository.getSnapshot(),
        ).thenAnswer((_) async => Success([olderInterval, newerInterval]));
        when(
          () => mockHabitCompletionLogRepository.getSnapshot(),
        ).thenAnswer((_) async => Success([log]));

        // Act
        final result = await usecase(habitId);

        // Assert
        expect(result, isA<Success<double>>());
        expect((result as Success<double>).value, 8.0);
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        when(
          () => mockHabitRepository.getById(habitId),
        ).thenThrow(Exception('Unexpected'));

        // Act
        final result = await usecase(habitId);

        // Assert
        expect(result, isA<Failure<double>>());
      });
    });
  });
}
