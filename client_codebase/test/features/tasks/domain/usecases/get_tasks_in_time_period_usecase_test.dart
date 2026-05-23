import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/usecases/get_tasks_in_time_period_usecase.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late GetTasksInTimePeriodUsecase usecase;
  late MockTaskRepository mockTaskRepository;
  late MockTimePeriodRepository mockTimePeriodRepository;
  setUpAll(initTestEnvironment);

  setUp(() {
    mockTaskRepository = MockTaskRepository();
    mockTimePeriodRepository = MockTimePeriodRepository();
    usecase = GetTasksInTimePeriodUsecase(
      mockTaskRepository,
      mockTimePeriodRepository,
    );
  });

  group('GetTasksInTimePeriodUsecase', () {
    group('when both streams are available', () {
      test('returns Success with combined stream', () async {
        // Arrange
        final taskStream = Stream<List<Task>>.value([TaskBuilder().build()]);
        final timePeriodStream = Stream<List<TimePeriod>>.value([
          TimePeriodBuilder().build(),
        ]);

        when(
          () => mockTaskRepository.getHydratedStream(),
        ).thenReturn(Success(taskStream));
        when(
          () => mockTimePeriodRepository.getStream(),
        ).thenReturn(Success(timePeriodStream));

        // Act
        final result = await usecase(NoParams());

        // Assert
        expect(
          result,
          isA<Success<Stream<Map<TimePeriodType, Map<String, List<Task>>>>>>(),
        );
      });
    });

    group('when task stream is unavailable', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () => mockTaskRepository.getHydratedStream(),
        ).thenReturn(const Failure('task stream error'));
        when(
          () => mockTimePeriodRepository.getStream(),
        ).thenReturn(Success(Stream<List<TimePeriod>>.value([])));

        // Act
        final result = await usecase(NoParams());

        // Assert
        expect(
          result,
          isA<Failure<Stream<Map<TimePeriodType, Map<String, List<Task>>>>>>(),
        );
      });
    });

    group('when time period stream is unavailable', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () => mockTaskRepository.getHydratedStream(),
        ).thenReturn(Success(Stream<List<Task>>.value([])));
        when(
          () => mockTimePeriodRepository.getStream(),
        ).thenReturn(const Failure('time period stream error'));

        // Act
        final result = await usecase(NoParams());

        // Assert
        expect(
          result,
          isA<Failure<Stream<Map<TimePeriodType, Map<String, List<Task>>>>>>(),
        );
      });
    });

    group('stream content', () {
      test('groups tasks by TimePeriodType', () async {
        // Arrange
        final dayPeriod = TimePeriodBuilder()
            .withId('day-period-id')
            .withType(TimePeriodType.day)
            .withTimeValue(DateTime(2025, 6, 15))
            .build();
        final weekPeriod = TimePeriodBuilder()
            .withId('week-period-id')
            .withType(TimePeriodType.week)
            .withTimeValue(DateTime(2025, 6, 16))
            .build();

        final dayTask = TaskBuilder()
            .withId('day-task')
            .withName('Day Task')
            .withTimePeriod(dayPeriod)
            .build();
        final weekTask = TaskBuilder()
            .withId('week-task')
            .withName('Week Task')
            .withTimePeriod(weekPeriod)
            .build();

        final taskStream = Stream<List<Task>>.value([dayTask, weekTask]);
        final timePeriodStream = Stream<List<TimePeriod>>.value([
          dayPeriod,
          weekPeriod,
        ]);

        when(
          () => mockTaskRepository.getHydratedStream(),
        ).thenReturn(Success(taskStream));
        when(
          () => mockTimePeriodRepository.getStream(),
        ).thenReturn(Success(timePeriodStream));

        // Act
        final result = await usecase(NoParams());

        final stream =
            (result as Success).value
                as Stream<Map<TimePeriodType, Map<String, List<Task>>>>;
        final emitted = await stream.first;

        // Assert
        expect(emitted.containsKey(TimePeriodType.day), isTrue);
        expect(emitted.containsKey(TimePeriodType.week), isTrue);
        expect(emitted[TimePeriodType.day]!.values.expand((v) => v).length, 1);
        expect(emitted[TimePeriodType.week]!.values.expand((v) => v).length, 1);
        expect(emitted[TimePeriodType.day]!.values.first.first.id, 'day-task');
        expect(
          emitted[TimePeriodType.week]!.values.first.first.id,
          'week-task',
        );
      });

      test(
        'groups tasks within the same period under the same date key',
        () async {
          // Arrange
          final period = TimePeriodBuilder()
              .withId('shared-period-id')
              .withType(TimePeriodType.day)
              .withTimeValue(DateTime(2025, 6, 15))
              .build();

          final task1 = TaskBuilder()
              .withId('task-1')
              .withName('Task 1')
              .withTimePeriod(period)
              .build();
          final task2 = TaskBuilder()
              .withId('task-2')
              .withName('Task 2')
              .withTimePeriod(period)
              .build();

          final taskStream = Stream<List<Task>>.value([task1, task2]);
          final timePeriodStream = Stream<List<TimePeriod>>.value([period]);

          when(
            () => mockTaskRepository.getHydratedStream(),
          ).thenReturn(Success(taskStream));
          when(
            () => mockTimePeriodRepository.getStream(),
          ).thenReturn(Success(timePeriodStream));

          // Act
          final result = await usecase(NoParams());

          final stream =
              (result as Success).value
                  as Stream<Map<TimePeriodType, Map<String, List<Task>>>>;
          final emitted = await stream.first;

          // Assert
          expect(emitted[TimePeriodType.day]!.length, 1);
          final dateKey = emitted[TimePeriodType.day]!.keys.first;
          expect(dateKey, DateTime(2025, 6, 15).toReadableDate());
          expect(emitted[TimePeriodType.day]![dateKey]!.length, 2);
          expect(
            emitted[TimePeriodType.day]![dateKey]!.map((t) => t.id).toList(),
            ['task-1', 'task-2'],
          );
        },
      );

      test('returns empty map when task list is empty', () async {
        // Arrange
        final period = TimePeriodBuilder().build();

        final taskStream = Stream<List<Task>>.value([]);
        final timePeriodStream = Stream<List<TimePeriod>>.value([period]);

        when(
          () => mockTaskRepository.getHydratedStream(),
        ).thenReturn(Success(taskStream));
        when(
          () => mockTimePeriodRepository.getStream(),
        ).thenReturn(Success(timePeriodStream));

        // Act
        final result = await usecase(NoParams());

        final stream =
            (result as Success).value
                as Stream<Map<TimePeriodType, Map<String, List<Task>>>>;
        final emitted = await stream.first;

        // Assert
        expect(emitted, isEmpty);
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        when(
          () => mockTaskRepository.getHydratedStream(),
        ).thenThrow(Exception('Unexpected'));

        // Act
        final result = await usecase(NoParams());

        // Assert
        expect(
          result,
          isA<Failure<Stream<Map<TimePeriodType, Map<String, List<Task>>>>>>(),
        );
      });
    });
  });
}
