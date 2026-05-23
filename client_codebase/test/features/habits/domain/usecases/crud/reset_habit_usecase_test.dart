import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/usecases/crud/reset_habit_usecase.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late ResetHabitUseCase usecase;
  late MockHabitIntervalRepository mockHabitIntervalRepository;
  late MockHabitCompletionLogRepository mockHabitCompletionLogRepository;
  late MockUnitOfWork mockUnitOfWork;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockHabitIntervalRepository = MockHabitIntervalRepository();
    mockHabitCompletionLogRepository = MockHabitCompletionLogRepository();
    mockUnitOfWork = MockUnitOfWork();

    usecase = ResetHabitUseCase(
      habitIntervalRepository: mockHabitIntervalRepository,
      habitCompletionLogRepository: mockHabitCompletionLogRepository,
      unitOfWork: mockUnitOfWork,
    );
  });

  group('ResetHabitUseCase', () {
    // current interval is the one with endDate null
    final currentInterval = HabitIntervalBuilder()
        .withGoalIntervalType(GoalIntervalType.perDay)
        .withShowHabitIntervalType(ShowHabitIntervalType.daily)
        .withShowHabitOnDays('1111111')
        .withCompletionGoal(5)
        .withHabitUnitId('unit-1')
        .withGoalUnitId('goal-unit-1')
        .build();

    final habitWithInterval = HabitBuilder().withIntervals([
      currentInterval,
    ]).build();

    void stubSuccessfulReset() {
      when(
        () => mockHabitCompletionLogRepository.deleteHabitCompletionLogs(any()),
      ).thenAnswer((_) async => const Success(null));
      when(
        () => mockHabitIntervalRepository.deleteHabitIntervals(any()),
      ).thenAnswer((_) async => const Success(null));
      when(
        () => mockHabitIntervalRepository.create(any()),
      ).thenAnswer((_) async => Success(HabitIntervalBuilder().build()));
    }

    group('when reset succeeds', () {
      test(
        'deletes logs, deletes intervals, and creates new interval',
        () async {
          // Arrange
          stubSuccessfulReset();

          // Act
          final result = await usecase(habitWithInterval);

          // Assert
          expect(result, isA<Success<void>>());
          verify(
            () => mockHabitCompletionLogRepository.deleteHabitCompletionLogs(
              habitWithInterval.id,
            ),
          ).called(1);
          verify(
            () => mockHabitIntervalRepository.deleteHabitIntervals(
              habitWithInterval.id,
            ),
          ).called(1);
          verify(() => mockHabitIntervalRepository.create(any())).called(1);
        },
      );
    });

    group('when habit has no current interval', () {
      test('returns Failure', () async {
        // Arrange
        final expiredInterval = HabitIntervalBuilder()
            .withEndDate(DateTime(2025, 6, 20))
            .build();
        final habitWithoutCurrentInterval = HabitBuilder().withIntervals([
          expiredInterval,
        ]).build();

        // Act
        final result = await usecase(habitWithoutCurrentInterval);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(
          () =>
              mockHabitCompletionLogRepository.deleteHabitCompletionLogs(any()),
        );
      });
    });

    group('when log deletion fails', () {
      test('returns Failure and does not proceed further', () async {
        // Arrange
        when(
          () =>
              mockHabitCompletionLogRepository.deleteHabitCompletionLogs(any()),
        ).thenAnswer((_) async => const Failure('log deletion error'));

        // Act
        final result = await usecase(habitWithInterval);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(
          () => mockHabitIntervalRepository.deleteHabitIntervals(any()),
        );
        verifyNever(() => mockHabitIntervalRepository.create(any()));
      });
    });

    group('when interval deletion fails', () {
      test('returns Failure and does not create new interval', () async {
        // Arrange
        when(
          () =>
              mockHabitCompletionLogRepository.deleteHabitCompletionLogs(any()),
        ).thenAnswer((_) async => const Success(null));
        when(
          () => mockHabitIntervalRepository.deleteHabitIntervals(any()),
        ).thenAnswer((_) async => const Failure('interval deletion error'));

        // Act
        final result = await usecase(habitWithInterval);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(() => mockHabitIntervalRepository.create(any()));
      });
    });

    group('when interval creation fails', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () =>
              mockHabitCompletionLogRepository.deleteHabitCompletionLogs(any()),
        ).thenAnswer((_) async => const Success(null));
        when(
          () => mockHabitIntervalRepository.deleteHabitIntervals(any()),
        ).thenAnswer((_) async => const Success(null));
        when(
          () => mockHabitIntervalRepository.create(any()),
        ).thenAnswer((_) async => const Failure('creation error'));

        // Act
        final result = await usecase(habitWithInterval);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        when(
          () =>
              mockHabitCompletionLogRepository.deleteHabitCompletionLogs(any()),
        ).thenThrow(Exception('Unexpected'));

        // Act
        final result = await usecase(habitWithInterval);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });
  });
}
