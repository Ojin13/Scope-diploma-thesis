import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_with_status.dart';
import 'package:scope/features/habits/domain/usecases/get_habits_for_day.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late GetHabitsForDay usecase;
  late MockHabitRepository mockHabitRepository;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockHabitRepository = MockHabitRepository();
    usecase = GetHabitsForDay(mockHabitRepository);
    // today is past the test date so missed status applies
    MockableDate.setTestNow(DateTime(2025, 6, 16));
  });

  tearDown(MockableDate.resetTestNow);

  group('GetHabitsForDay', () {
    final testDate = DateTime(2025, 6, 15);

    group('when repository returns a successful stream', () {
      test('returns Success with a stream', () {
        // Arrange
        final habitsStream = Stream<List<Habit>>.value([]);
        when(
          () => mockHabitRepository.getHydratedStream(),
        ).thenReturn(Success(habitsStream));

        // Act
        final result = usecase(testDate);

        // Assert
        expect(result, isA<Success<Stream<List<HabitWithStatus>>>>());
        verify(() => mockHabitRepository.getHydratedStream()).called(1);
      });
    });

    group('when repository returns Failure', () {
      test('returns Failure', () {
        // Arrange
        when(
          () => mockHabitRepository.getHydratedStream(),
        ).thenReturn(const Failure('stream error'));

        // Act
        final result = usecase(testDate);

        // Assert
        expect(result, isA<Failure<Stream<List<HabitWithStatus>>>>());
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () {
        // Arrange
        when(
          () => mockHabitRepository.getHydratedStream(),
        ).thenThrow(Exception('Unexpected'));

        // Act
        final result = usecase(testDate);

        // Assert
        expect(result, isA<Failure<Stream<List<HabitWithStatus>>>>());
      });
    });

    group('stream content', () {
      test('emits habits that are active on the given day', () async {
        // Arrange
        final interval = HabitIntervalBuilder()
            .withId('interval-1')
            .withShowHabitOnDays('1,2,3,4,5,6,7')
            .withStartDate(DateTime(2025, 6))
            .withCreatedAt(DateTime(2025, 6))
            .build();

        final habit = HabitBuilder()
            .withId('habit-1')
            .withName('Daily Habit')
            .withIntervals([interval])
            .withCompletionLogs([])
            .withStartDate(DateTime(2025, 6))
            .withCreatedAt(DateTime(2025, 6))
            .build();

        final habitsStream = Stream<List<Habit>>.value([habit]);
        when(
          () => mockHabitRepository.getHydratedStream(),
        ).thenReturn(Success(habitsStream));

        // Act
        final result = usecase(testDate);

        // Assert
        expect(result, isA<Success<Stream<List<HabitWithStatus>>>>());
        final stream = (result as Success<Stream<List<HabitWithStatus>>>).value;
        final emissions = await stream.toList();

        expect(emissions, hasLength(1));
        expect(emissions.first, hasLength(1));
        expect(emissions.first.first.habit.id, equals('habit-1'));
        expect(emissions.first.first.habit.name, equals('Daily Habit'));
      });

      test('excludes habits not scheduled on the given day', () async {
        // Arrange
        final interval = HabitIntervalBuilder()
            .withId('interval-weekday')
            .withShowHabitOnDays('1,2,3,4,5')
            .withStartDate(DateTime(2025, 6))
            .withCreatedAt(DateTime(2025, 6))
            .build();

        final habit = HabitBuilder()
            .withId('habit-weekday')
            .withName('Weekday Habit')
            .withIntervals([interval])
            .withCompletionLogs([])
            .withStartDate(DateTime(2025, 6))
            .withCreatedAt(DateTime(2025, 6))
            .build();

        final habitsStream = Stream<List<Habit>>.value([habit]);
        when(
          () => mockHabitRepository.getHydratedStream(),
        ).thenReturn(Success(habitsStream));

        // Act
        final result = usecase(testDate);

        // Assert
        expect(result, isA<Success<Stream<List<HabitWithStatus>>>>());
        final stream = (result as Success<Stream<List<HabitWithStatus>>>).value;
        final emissions = await stream.toList();

        expect(emissions, hasLength(1));
        expect(emissions.first, isEmpty);
      });

      test('emits empty list when habit list is empty', () async {
        // Arrange
        final habitsStream = Stream<List<Habit>>.value([]);
        when(
          () => mockHabitRepository.getHydratedStream(),
        ).thenReturn(Success(habitsStream));

        // Act
        final result = usecase(testDate);

        // Assert
        expect(result, isA<Success<Stream<List<HabitWithStatus>>>>());
        final stream = (result as Success<Stream<List<HabitWithStatus>>>).value;
        final emissions = await stream.toList();

        expect(emissions, hasLength(1));
        expect(emissions.first, isEmpty);
      });

      test(
        'includes active habit and excludes inactive habit from mixed list',
        () async {
          // Arrange
          final sundayInterval = HabitIntervalBuilder()
              .withId('interval-sunday')
              .withShowHabitOnDays('7')
              .withStartDate(DateTime(2025, 6))
              .withCreatedAt(DateTime(2025, 6))
              .build();

          final mondayInterval = HabitIntervalBuilder()
              .withId('interval-monday')
              .withShowHabitOnDays('1')
              .withStartDate(DateTime(2025, 6))
              .withCreatedAt(DateTime(2025, 6))
              .build();

          final sundayHabit = HabitBuilder()
              .withId('habit-sunday')
              .withName('Sunday Habit')
              .withIntervals([sundayInterval])
              .withCompletionLogs([])
              .withStartDate(DateTime(2025, 6))
              .withCreatedAt(DateTime(2025, 6))
              .build();

          final mondayHabit = HabitBuilder()
              .withId('habit-monday')
              .withName('Monday Habit')
              .withIntervals([mondayInterval])
              .withCompletionLogs([])
              .withStartDate(DateTime(2025, 6))
              .withCreatedAt(DateTime(2025, 6))
              .build();

          final habitsStream = Stream<List<Habit>>.value([
            sundayHabit,
            mondayHabit,
          ]);
          when(
            () => mockHabitRepository.getHydratedStream(),
          ).thenReturn(Success(habitsStream));

          // Act
          final result = usecase(testDate);

          // Assert
          expect(result, isA<Success<Stream<List<HabitWithStatus>>>>());
          final stream =
              (result as Success<Stream<List<HabitWithStatus>>>).value;
          final emissions = await stream.toList();

          expect(emissions, hasLength(1));
          expect(emissions.first, hasLength(1));
          expect(emissions.first.first.habit.id, equals('habit-sunday'));
        },
      );

      test('excludes habit with no interval covering the date', () async {
        // Arrange
        final futureInterval = HabitIntervalBuilder()
            .withId('interval-future')
            .withShowHabitOnDays('1,2,3,4,5,6,7')
            .withStartDate(DateTime(2025, 7))
            .withCreatedAt(DateTime(2025, 7))
            .build();

        final habit = HabitBuilder()
            .withId('habit-future')
            .withName('Future Habit')
            .withIntervals([futureInterval])
            .withCompletionLogs([])
            .withStartDate(DateTime(2025, 7))
            .withCreatedAt(DateTime(2025, 7))
            .build();

        final habitsStream = Stream<List<Habit>>.value([habit]);
        when(
          () => mockHabitRepository.getHydratedStream(),
        ).thenReturn(Success(habitsStream));

        // Act
        final result = usecase(testDate);

        // Assert
        expect(result, isA<Success<Stream<List<HabitWithStatus>>>>());
        final stream = (result as Success<Stream<List<HabitWithStatus>>>).value;
        final emissions = await stream.toList();

        expect(emissions, hasLength(1));
        expect(emissions.first, isEmpty);
      });

      test('excludes habit past its end date', () async {
        // Arrange
        final interval = HabitIntervalBuilder()
            .withId('interval-ended')
            .withShowHabitOnDays('1,2,3,4,5,6,7')
            .withStartDate(DateTime(2025, 5))
            .withCreatedAt(DateTime(2025, 5))
            .build();

        final habit = HabitBuilder()
            .withId('habit-ended')
            .withName('Ended Habit')
            .withIntervals([interval])
            .withCompletionLogs([])
            .withStartDate(DateTime(2025, 5))
            .withEndDate(DateTime(2025, 6, 10))
            .withCreatedAt(DateTime(2025, 5))
            .build();

        final habitsStream = Stream<List<Habit>>.value([habit]);
        when(
          () => mockHabitRepository.getHydratedStream(),
        ).thenReturn(Success(habitsStream));

        // Act
        final result = usecase(testDate);

        // Assert
        expect(result, isA<Success<Stream<List<HabitWithStatus>>>>());
        final stream = (result as Success<Stream<List<HabitWithStatus>>>).value;
        final emissions = await stream.toList();

        expect(emissions, hasLength(1));
        expect(emissions.first, isEmpty);
      });

      test('emitted HabitWithStatus contains correct status fields', () async {
        // Arrange
        final interval = HabitIntervalBuilder()
            .withId('interval-status')
            .withShowHabitOnDays('1,2,3,4,5,6,7')
            .withStartDate(DateTime(2025, 6))
            .withCreatedAt(DateTime(2025, 6))
            .withCompletionGoal(1)
            .build();

        final completionLog = HabitCompletionLogBuilder()
            .withId('log-1')
            .withHabitId('habit-status')
            .withIntervalId('interval-status')
            .withLogTime(DateTime(2025, 6, 15))
            .withLogValue(1)
            .build();

        final habit = HabitBuilder()
            .withId('habit-status')
            .withName('Status Habit')
            .withIntervals([interval])
            .withCompletionLogs([completionLog])
            .withStartDate(DateTime(2025, 6))
            .withCreatedAt(DateTime(2025, 6))
            .build();

        final habitsStream = Stream<List<Habit>>.value([habit]);
        when(
          () => mockHabitRepository.getHydratedStream(),
        ).thenReturn(Success(habitsStream));

        // Act
        final result = usecase(testDate);

        // Assert
        expect(result, isA<Success<Stream<List<HabitWithStatus>>>>());
        final stream = (result as Success<Stream<List<HabitWithStatus>>>).value;
        final emissions = await stream.toList();

        expect(emissions, hasLength(1));
        expect(emissions.first, hasLength(1));

        final habitWithStatus = emissions.first.first;
        expect(habitWithStatus.habit.id, equals('habit-status'));
        expect(habitWithStatus.habitStatus.habitId, equals('habit-status'));
        expect(habitWithStatus.habitStatus.date, equals(testDate));
        expect(
          habitWithStatus.habitStatus.currentCompletionsInInterval,
          equals(1.0),
        );
      });
    });
  });
}
