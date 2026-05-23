import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/usecases/dto/journal_task_suggestion_dto.dart';
import 'package:scope/features/tasks/domain/usecases/get_tasks_for_journal_suggestion_usecase.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late GetTasksForJournalSuggestionUsecase usecase;
  late MockTaskRepository mockTaskRepository;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockTaskRepository = MockTaskRepository();
    usecase = GetTasksForJournalSuggestionUsecase(mockTaskRepository);
  });

  group('GetTasksForJournalSuggestionUsecase', () {
    group('when task stream is unavailable', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () => mockTaskRepository.getHydratedStream(),
        ).thenReturn(const Failure('stream error'));

        final dto = JournalTaskSuggestionDto(
          timePeriod: TimePeriodBuilder().build(),
        );

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<Stream<List<Task>>>>());
      });
    });

    group('when unexpected exception occurs', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () => mockTaskRepository.getHydratedStream(),
        ).thenThrow(Exception('Unexpected'));

        final dto = JournalTaskSuggestionDto(
          timePeriod: TimePeriodBuilder().build(),
        );

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<Stream<List<Task>>>>());
      });
    });

    group('day period filtering', () {
      test('includes only tasks assigned to that specific day', () async {
        // Arrange
        final dayPeriod = TimePeriodBuilder()
            .withType(TimePeriodType.day)
            .withTimeValue(DateTime(2025, 6, 15))
            .build();
        final dto = JournalTaskSuggestionDto(timePeriod: dayPeriod);

        final matchingTask = TaskBuilder()
            .withId('task-day-15')
            .withName('Day 15 Task')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.day)
                  .withTimeValue(DateTime(2025, 6, 15))
                  .build(),
            )
            .build();

        final otherDayTask = TaskBuilder()
            .withId('task-day-16')
            .withName('Day 16 Task')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.day)
                  .withTimeValue(DateTime(2025, 6, 16))
                  .build(),
            )
            .build();

        when(
          () => mockTaskRepository.getHydratedStream(),
        ).thenReturn(Success(Stream.value([matchingTask, otherDayTask])));

        // Act
        final result = await usecase(dto);
        final stream = (result as Success<Stream<List<Task>>>).value;
        final tasks = await stream.first;

        // Assert
        expect(tasks, hasLength(1));
        expect(tasks.first.id, 'task-day-15');
      });

      test('excludes week/month/year tasks from day period', () async {
        // Arrange
        final dayPeriod = TimePeriodBuilder()
            .withType(TimePeriodType.day)
            .withTimeValue(DateTime(2025, 6, 15))
            .build();
        final dto = JournalTaskSuggestionDto(timePeriod: dayPeriod);

        final weekTask = TaskBuilder()
            .withId('task-week')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.week)
                  .withTimeValue(DateTime(2025, 6, 15))
                  .build(),
            )
            .build();

        when(
          () => mockTaskRepository.getHydratedStream(),
        ).thenReturn(Success(Stream.value([weekTask])));

        // Act
        final result = await usecase(dto);
        final stream = (result as Success<Stream<List<Task>>>).value;
        final tasks = await stream.first;

        // Assert
        expect(tasks, isEmpty);
      });
    });

    group('week period filtering', () {
      test('includes week tasks and day tasks within that week', () async {
        // Arrange
        final weekPeriod = TimePeriodBuilder()
            .withType(TimePeriodType.week)
            .withTimeValue(DateTime(2025, 6, 15))
            .build();
        final dto = JournalTaskSuggestionDto(timePeriod: weekPeriod);

        final weekTask = TaskBuilder()
            .withId('task-week')
            .withName('Week Task')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.week)
                  .withTimeValue(DateTime(2025, 6, 12))
                  .build(),
            )
            .build();

        final dayInWeekTask = TaskBuilder()
            .withId('task-day-in-week')
            .withName('Day In Week Task')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.day)
                  .withTimeValue(DateTime(2025, 6, 11))
                  .build(),
            )
            .build();

        final dayOutsideWeekTask = TaskBuilder()
            .withId('task-day-outside')
            .withName('Day Outside Week Task')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.day)
                  .withTimeValue(DateTime(2025, 6, 16))
                  .build(),
            )
            .build();

        when(() => mockTaskRepository.getHydratedStream()).thenReturn(
          Success(Stream.value([weekTask, dayInWeekTask, dayOutsideWeekTask])),
        );

        // Act
        final result = await usecase(dto);
        final stream = (result as Success<Stream<List<Task>>>).value;
        final tasks = await stream.first;

        // Assert
        expect(tasks, hasLength(2));
        final taskIds = tasks.map((t) => t.id).toSet();
        expect(taskIds, contains('task-week'));
        expect(taskIds, contains('task-day-in-week'));
      });

      test('excludes month and year tasks from week period', () async {
        // Arrange
        final weekPeriod = TimePeriodBuilder()
            .withType(TimePeriodType.week)
            .withTimeValue(DateTime(2025, 6, 15))
            .build();
        final dto = JournalTaskSuggestionDto(timePeriod: weekPeriod);

        final monthTask = TaskBuilder()
            .withId('task-month')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.month)
                  .withTimeValue(DateTime(2025, 6, 15))
                  .build(),
            )
            .build();

        when(
          () => mockTaskRepository.getHydratedStream(),
        ).thenReturn(Success(Stream.value([monthTask])));

        // Act
        final result = await usecase(dto);
        final stream = (result as Success<Stream<List<Task>>>).value;
        final tasks = await stream.first;

        // Assert
        expect(tasks, isEmpty);
      });
    });

    group('month period filtering', () {
      test('includes month tasks and week tasks within that month', () async {
        // Arrange
        final monthPeriod = TimePeriodBuilder()
            .withType(TimePeriodType.month)
            .withTimeValue(DateTime(2025, 6))
            .build();
        final dto = JournalTaskSuggestionDto(timePeriod: monthPeriod);

        final monthTask = TaskBuilder()
            .withId('task-month')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.month)
                  .withTimeValue(DateTime(2025, 6, 15))
                  .build(),
            )
            .build();

        final weekInMonthTask = TaskBuilder()
            .withId('task-week-in-month')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.week)
                  .withTimeValue(DateTime(2025, 6, 10))
                  .build(),
            )
            .build();

        final weekOutsideMonthTask = TaskBuilder()
            .withId('task-week-outside')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.week)
                  .withTimeValue(DateTime(2025, 7, 5))
                  .build(),
            )
            .build();

        when(() => mockTaskRepository.getHydratedStream()).thenReturn(
          Success(
            Stream.value([monthTask, weekInMonthTask, weekOutsideMonthTask]),
          ),
        );

        // Act
        final result = await usecase(dto);
        final stream = (result as Success<Stream<List<Task>>>).value;
        final tasks = await stream.first;

        // Assert
        expect(tasks, hasLength(2));
        final taskIds = tasks.map((t) => t.id).toSet();
        expect(taskIds, contains('task-month'));
        expect(taskIds, contains('task-week-in-month'));
      });
    });

    group('year period filtering', () {
      test('includes year tasks and month tasks within that year', () async {
        // Arrange
        final yearPeriod = TimePeriodBuilder()
            .withType(TimePeriodType.year)
            .withTimeValue(DateTime(2025))
            .build();
        final dto = JournalTaskSuggestionDto(timePeriod: yearPeriod);

        final yearTask = TaskBuilder()
            .withId('task-year')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.year)
                  .withTimeValue(DateTime(2025, 6))
                  .build(),
            )
            .build();

        final monthInYearTask = TaskBuilder()
            .withId('task-month-in-year')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.month)
                  .withTimeValue(DateTime(2025, 3))
                  .build(),
            )
            .build();

        final monthOtherYearTask = TaskBuilder()
            .withId('task-month-other-year')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.month)
                  .withTimeValue(DateTime(2024, 12))
                  .build(),
            )
            .build();

        when(() => mockTaskRepository.getHydratedStream()).thenReturn(
          Success(
            Stream.value([yearTask, monthInYearTask, monthOtherYearTask]),
          ),
        );

        // Act
        final result = await usecase(dto);
        final stream = (result as Success<Stream<List<Task>>>).value;
        final tasks = await stream.first;

        // Assert
        expect(tasks, hasLength(2));
        final taskIds = tasks.map((t) => t.id).toSet();
        expect(taskIds, contains('task-year'));
        expect(taskIds, contains('task-month-in-year'));
      });
    });

    group('deduplication', () {
      test('does not include the same task twice', () async {
        // Arrange
        final dayPeriod = TimePeriodBuilder()
            .withType(TimePeriodType.day)
            .withTimeValue(DateTime(2025, 6, 15))
            .build();
        final dto = JournalTaskSuggestionDto(timePeriod: dayPeriod);

        final task = TaskBuilder()
            .withId('task-dup')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.day)
                  .withTimeValue(DateTime(2025, 6, 15))
                  .build(),
            )
            .build();

        when(
          () => mockTaskRepository.getHydratedStream(),
        ).thenReturn(Success(Stream.value([task, task])));

        // Act
        final result = await usecase(dto);
        final stream = (result as Success<Stream<List<Task>>>).value;
        final tasks = await stream.first;

        // Assert
        expect(tasks, hasLength(1));
      });
    });

    group('sorting', () {
      test(
        'sorts completed tasks first, then by period type descending',
        () async {
          // Arrange
          final weekPeriod = TimePeriodBuilder()
              .withType(TimePeriodType.week)
              .withTimeValue(DateTime(2025, 6, 15))
              .build();
          final dto = JournalTaskSuggestionDto(timePeriod: weekPeriod);

          final incompleteDayTask = TaskBuilder()
              .withId('incomplete-day')
              .withTimePeriod(
                TimePeriodBuilder()
                    .withType(TimePeriodType.day)
                    .withTimeValue(DateTime(2025, 6, 12))
                    .build(),
              )
              .build();

          final completedWeekTask = TaskBuilder()
              .withId('completed-week')
              .completed()
              .withTimePeriod(
                TimePeriodBuilder()
                    .withType(TimePeriodType.week)
                    .withTimeValue(DateTime(2025, 6, 12))
                    .build(),
              )
              .build();

          final incompleteWeekTask = TaskBuilder()
              .withId('incomplete-week')
              .withTimePeriod(
                TimePeriodBuilder()
                    .withType(TimePeriodType.week)
                    .withTimeValue(DateTime(2025, 6, 12))
                    .build(),
              )
              .build();

          when(() => mockTaskRepository.getHydratedStream()).thenReturn(
            Success(
              Stream.value([
                incompleteDayTask,
                completedWeekTask,
                incompleteWeekTask,
              ]),
            ),
          );

          // Act
          final result = await usecase(dto);
          final stream = (result as Success<Stream<List<Task>>>).value;
          final tasks = await stream.first;

          // Assert
          expect(tasks, hasLength(3));
          expect(tasks[0].id, 'completed-week');
          expect(tasks[1].id, 'incomplete-week');
          expect(tasks[2].id, 'incomplete-day');
        },
      );
    });

    group('empty results', () {
      test('returns empty list when no tasks match the period', () async {
        // Arrange
        final dayPeriod = TimePeriodBuilder()
            .withType(TimePeriodType.day)
            .withTimeValue(DateTime(2025, 6, 15))
            .build();
        final dto = JournalTaskSuggestionDto(timePeriod: dayPeriod);

        when(
          () => mockTaskRepository.getHydratedStream(),
        ).thenReturn(Success(Stream.value(<Task>[])));

        // Act
        final result = await usecase(dto);
        final stream = (result as Success<Stream<List<Task>>>).value;
        final tasks = await stream.first;

        // Assert
        expect(tasks, isEmpty);
      });
    });
  });
}
