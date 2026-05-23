import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_statistics.dart';
import 'package:scope/features/habits/domain/usecases/dto/journal_habit_statistics_dto.dart';
import 'package:scope/features/habits/domain/usecases/get_habit_statistics_for_journal_suggestion_usecase.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late GetHabitStatisticsForJournalSuggestionUsecase usecase;
  late MockHabitRepository mockHabitRepository;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockHabitRepository = MockHabitRepository();
    usecase = GetHabitStatisticsForJournalSuggestionUsecase(
      mockHabitRepository,
    );
  });

  group('GetHabitStatisticsForJournalSuggestionUsecase', () {
    group('when habit stream is available', () {
      test('returns Success with statistics stream', () async {
        // Arrange
        final timePeriod = TimePeriodBuilder().build();
        final dto = JournalHabitStatisticsDto(timePeriod: timePeriod);

        when(
          () => mockHabitRepository.getHydratedStream(),
        ).thenReturn(Success(Stream.value(<Habit>[])));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<Stream<List<HabitCompletionStatistics>>>>());
      });
    });

    group('when habit stream is null (getValue returns null)', () {
      test('returns Failure', () async {
        // Arrange
        final timePeriod = TimePeriodBuilder().build();
        final dto = JournalHabitStatisticsDto(timePeriod: timePeriod);

        when(
          () => mockHabitRepository.getHydratedStream(),
        ).thenReturn(const Failure('stream error'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<Stream<List<HabitCompletionStatistics>>>>());
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        final timePeriod = TimePeriodBuilder().build();
        final dto = JournalHabitStatisticsDto(timePeriod: timePeriod);

        when(
          () => mockHabitRepository.getHydratedStream(),
        ).thenThrow(Exception('Unexpected'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<Stream<List<HabitCompletionStatistics>>>>());
      });
    });

    group('stream content', () {
      test('emits statistics sorted by totalValue descending', () async {
        // Arrange
        final timePeriod = TimePeriodBuilder()
            .withType(TimePeriodType.day)
            .withTimeValue(DateTime(2025, 6, 15))
            .build();
        final dto = JournalHabitStatisticsDto(timePeriod: timePeriod);

        final habit1 = HabitBuilder()
            .withId('habit-1')
            .withName('Running')
            .withCompletionLogs([
              HabitCompletionLogBuilder()
                  .withId('log-1')
                  .withHabitId('habit-1')
                  .withLogValue(5)
                  .withLogTime(DateTime(2025, 6, 15, 10))
                  .build(),
            ])
            .build();
        final habit2 = HabitBuilder()
            .withId('habit-2')
            .withName('Reading')
            .withCompletionLogs([
              HabitCompletionLogBuilder()
                  .withId('log-2')
                  .withHabitId('habit-2')
                  .withLogValue(7)
                  .withLogTime(DateTime(2025, 6, 15, 12))
                  .build(),
              HabitCompletionLogBuilder()
                  .withId('log-3')
                  .withHabitId('habit-2')
                  .withLogValue(3)
                  .withLogTime(DateTime(2025, 6, 15, 14))
                  .build(),
            ])
            .build();

        when(
          () => mockHabitRepository.getHydratedStream(),
        ).thenReturn(Success(Stream.value([habit1, habit2])));

        // Act
        final result = await usecase(dto);
        expect(result, isA<Success<Stream<List<HabitCompletionStatistics>>>>());
        final stream =
            (result as Success<Stream<List<HabitCompletionStatistics>>>).value;
        final stats = await stream.first;

        // Assert
        expect(stats.length, 2);
        expect(stats[0].habitId, 'habit-2');
        expect(stats[0].totalValue, 10.0);
        expect(stats[0].completionCount, 2);
        expect(stats[1].habitId, 'habit-1');
        expect(stats[1].totalValue, 5.0);
        expect(stats[1].completionCount, 1);
      });

      test('excludes habits with no completions in period', () async {
        // Arrange
        final timePeriod = TimePeriodBuilder()
            .withType(TimePeriodType.day)
            .withTimeValue(DateTime(2025, 6, 15))
            .build();
        final dto = JournalHabitStatisticsDto(timePeriod: timePeriod);

        final habit = HabitBuilder()
            .withId('habit-1')
            .withName('Running')
            .withCompletionLogs([
              HabitCompletionLogBuilder()
                  .withId('log-1')
                  .withHabitId('habit-1')
                  .withLogValue(5)
                  .withLogTime(DateTime(2025, 6, 14, 10))
                  .build(),
            ])
            .build();

        when(
          () => mockHabitRepository.getHydratedStream(),
        ).thenReturn(Success(Stream.value([habit])));

        // Act
        final result = await usecase(dto);
        final stream =
            (result as Success<Stream<List<HabitCompletionStatistics>>>).value;
        final stats = await stream.first;

        // Assert
        expect(stats, isEmpty);
      });

      test('excludes deleted logs from statistics', () async {
        // Arrange
        final timePeriod = TimePeriodBuilder()
            .withType(TimePeriodType.day)
            .withTimeValue(DateTime(2025, 6, 15))
            .build();
        final dto = JournalHabitStatisticsDto(timePeriod: timePeriod);

        final habit = HabitBuilder()
            .withId('habit-1')
            .withName('Running')
            .withCompletionLogs([
              HabitCompletionLogBuilder()
                  .withId('log-1')
                  .withHabitId('habit-1')
                  .withLogValue(5)
                  .withLogTime(DateTime(2025, 6, 15, 10))
                  .deleted()
                  .build(),
              HabitCompletionLogBuilder()
                  .withId('log-2')
                  .withHabitId('habit-1')
                  .withLogValue(3)
                  .withLogTime(DateTime(2025, 6, 15, 12))
                  .build(),
            ])
            .build();

        when(
          () => mockHabitRepository.getHydratedStream(),
        ).thenReturn(Success(Stream.value([habit])));

        // Act
        final result = await usecase(dto);
        final stream =
            (result as Success<Stream<List<HabitCompletionStatistics>>>).value;
        final stats = await stream.first;

        // Assert
        expect(stats.length, 1);
        expect(stats[0].totalValue, 3.0);
        expect(stats[0].completionCount, 1);
      });

      test('uses correct week boundaries for week time period', () async {
        // Arrange
        final timePeriod = TimePeriodBuilder()
            .withType(TimePeriodType.week)
            .withTimeValue(DateTime(2025, 6, 15))
            .build();
        final dto = JournalHabitStatisticsDto(timePeriod: timePeriod);

        final habit = HabitBuilder()
            .withId('habit-1')
            .withName('Running')
            .withCompletionLogs([
              HabitCompletionLogBuilder()
                  .withId('log-1')
                  .withHabitId('habit-1')
                  .withLogValue(2)
                  .withLogTime(DateTime(2025, 6, 9, 10))
                  .build(),
              HabitCompletionLogBuilder()
                  .withId('log-2')
                  .withHabitId('habit-1')
                  .withLogValue(3)
                  .withLogTime(DateTime(2025, 6, 15, 10))
                  .build(),
              HabitCompletionLogBuilder()
                  .withId('log-3')
                  .withHabitId('habit-1')
                  .withLogValue(99)
                  .withLogTime(DateTime(2025, 6, 16, 10))
                  .build(),
            ])
            .build();

        when(
          () => mockHabitRepository.getHydratedStream(),
        ).thenReturn(Success(Stream.value([habit])));

        // Act
        final result = await usecase(dto);
        final stream =
            (result as Success<Stream<List<HabitCompletionStatistics>>>).value;
        final stats = await stream.first;

        // Assert
        expect(stats.length, 1);
        expect(stats[0].totalValue, 5.0);
        expect(stats[0].completionCount, 2);
      });
    });
  });
}
