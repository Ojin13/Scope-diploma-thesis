import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/tasks/domain/usecases/change_parent_task_usecase.dart';
import 'package:scope/features/tasks/domain/usecases/dto/change_parent_task_dto.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late ChangeParentTaskUsecase usecase;
  late MockTaskRepository mockTaskRepository;
  late MockUnitOfWork mockUnitOfWork;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockTaskRepository = MockTaskRepository();
    mockUnitOfWork = MockUnitOfWork();
    usecase = ChangeParentTaskUsecase(mockTaskRepository, mockUnitOfWork);
  });

  group('ChangeParentTaskUsecase', () {
    group('when setting a new parent task', () {
      test('returns Success and calls update', () async {
        // Arrange
        final task = TaskBuilder()
            .withId('child-task')
            .withTimePeriod(
              TimePeriodBuilder().withType(TimePeriodType.day).build(),
            )
            .build();
        final parentTask = TaskBuilder()
            .withId('parent-task')
            .withTimePeriod(
              TimePeriodBuilder().withType(TimePeriodType.week).build(),
            )
            .build();
        final dto = ChangeParentTaskDto(task: task, newParentTask: parentTask);

        when(
          () => mockTaskRepository.update(any()),
        ).thenAnswer((_) async => Success(TaskBuilder().build()));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(() => mockTaskRepository.update(any())).called(1);
      });
    });

    group('when removing parent (setting to null)', () {
      test('returns Success and calls unlinkParentTask', () async {
        // Arrange
        final task = TaskBuilder().withId('child-task').build();
        final dto = ChangeParentTaskDto(task: task, newParentTask: null);

        when(
          () => mockTaskRepository.unlinkParentTask(any()),
        ).thenAnswer((_) async => const Success(null));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(() => mockTaskRepository.unlinkParentTask(any())).called(1);
        verifyNever(() => mockTaskRepository.update(any()));
      });
    });

    group('validation', () {
      test('returns Failure when task tries to be its own parent', () async {
        // Arrange
        final task = TaskBuilder()
            .withId('task-1')
            .withTimePeriod(
              TimePeriodBuilder().withType(TimePeriodType.day).build(),
            )
            .build();
        final dto = ChangeParentTaskDto(task: task, newParentTask: task);

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(() => mockTaskRepository.update(any()));
        verifyNever(() => mockTaskRepository.unlinkParentTask(any()));
      });
    });

    group('when repository fails', () {
      test('returns Failure when update fails', () async {
        // Arrange
        final task = TaskBuilder()
            .withId('child-task')
            .withTimePeriod(
              TimePeriodBuilder().withType(TimePeriodType.day).build(),
            )
            .build();
        final parentTask = TaskBuilder()
            .withId('parent-task')
            .withTimePeriod(
              TimePeriodBuilder().withType(TimePeriodType.week).build(),
            )
            .build();
        final dto = ChangeParentTaskDto(task: task, newParentTask: parentTask);

        when(
          () => mockTaskRepository.update(any()),
        ).thenAnswer((_) async => const Failure('update error'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });

      test('returns Failure when unlinkParentTask fails', () async {
        // Arrange
        final task = TaskBuilder().withId('child-task').build();
        final dto = ChangeParentTaskDto(task: task, newParentTask: null);

        when(
          () => mockTaskRepository.unlinkParentTask(any()),
        ).thenAnswer((_) async => const Failure('unlink error'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        final task = TaskBuilder().withId('child-task').build();
        final dto = ChangeParentTaskDto(task: task, newParentTask: null);

        when(
          () => mockTaskRepository.unlinkParentTask(any()),
        ).thenThrow(Exception('Unexpected'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });
  });
}
