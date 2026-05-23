import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/tasks/domain/usecases/crud/delete_task_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late DeleteTaskUsecase usecase;
  late MockTaskRepository mockTaskRepository;
  late MockTaskGoalConnectorRepository mockTaskGoalConnectorRepository;
  late MockUnitOfWork mockUnitOfWork;
  late MockAnalyticsService mockAnalyticsService;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockTaskRepository = MockTaskRepository();
    mockTaskGoalConnectorRepository = MockTaskGoalConnectorRepository();
    mockUnitOfWork = MockUnitOfWork();
    mockAnalyticsService = MockAnalyticsService();

    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});

    usecase = DeleteTaskUsecase(
      mockTaskRepository,
      mockTaskGoalConnectorRepository,
      mockUnitOfWork,
      mockAnalyticsService,
    );
  });

  group('DeleteTaskUsecase', () {
    group('when deleteSubtasks is true', () {
      test('returns Success and deletes task with subtasks', () async {
        // Arrange
        final task = TaskBuilder().withId('task-1').build();
        final dto = DeleteTaskDtoBuilder()
            .withTask(task)
            .withDeleteSubtasks(value: true)
            .build();

        when(
          () => mockTaskRepository.deleteWithSubtasks(
            any(),
            operationId: any(named: 'operationId'),
          ),
        ).thenAnswer((_) async => const Success(null));
        when(
          () => mockTaskGoalConnectorRepository.removeAllByTaskId(
            any(),
            operationId: any(named: 'operationId'),
          ),
        ).thenAnswer((_) async => const Success(null));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(
          () => mockTaskRepository.deleteWithSubtasks(
            any(),
            operationId: any(named: 'operationId'),
          ),
        ).called(1);
        verify(
          () => mockTaskGoalConnectorRepository.removeAllByTaskId(
            'task-1',
            operationId: any(named: 'operationId'),
          ),
        ).called(1);
      });

      test('deletes goal connectors for all descendants recursively', () async {
        // Arrange
        final grandchild1 = TaskBuilder().withId('grandchild-1').build();
        final subtask1 = TaskBuilder().withId('sub-1').withSubTasks([
          grandchild1,
        ]).build();
        final subtask2 = TaskBuilder().withId('sub-2').build();
        final task = TaskBuilder().withId('task-1').withSubTasks([
          subtask1,
          subtask2,
        ]).build();
        final dto = DeleteTaskDtoBuilder()
            .withTask(task)
            .withDeleteSubtasks(value: true)
            .build();

        when(
          () => mockTaskRepository.deleteWithSubtasks(
            any(),
            operationId: any(named: 'operationId'),
          ),
        ).thenAnswer((_) async => const Success(null));
        when(
          () => mockTaskGoalConnectorRepository.removeAllByTaskId(
            any(),
            operationId: any(named: 'operationId'),
          ),
        ).thenAnswer((_) async => const Success(null));

        // Act
        await usecase(dto);

        // Assert
        verify(
          () => mockTaskGoalConnectorRepository.removeAllByTaskId(
            'task-1',
            operationId: any(named: 'operationId'),
          ),
        ).called(1);
        verify(
          () => mockTaskGoalConnectorRepository.removeAllByTaskId(
            'sub-1',
            operationId: any(named: 'operationId'),
          ),
        ).called(1);
        verify(
          () => mockTaskGoalConnectorRepository.removeAllByTaskId(
            'sub-2',
            operationId: any(named: 'operationId'),
          ),
        ).called(1);
        verify(
          () => mockTaskGoalConnectorRepository.removeAllByTaskId(
            'grandchild-1',
            operationId: any(named: 'operationId'),
          ),
        ).called(1);
      });

      test('returns Failure when deleteWithSubtasks fails', () async {
        // Arrange
        final task = TaskBuilder().withId('task-1').build();
        final dto = DeleteTaskDtoBuilder()
            .withTask(task)
            .withDeleteSubtasks(value: true)
            .build();

        when(
          () => mockTaskRepository.deleteWithSubtasks(
            any(),
            operationId: any(named: 'operationId'),
          ),
        ).thenAnswer((_) async => const Failure('delete error'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(
          () => mockTaskGoalConnectorRepository.removeAllByTaskId(any()),
        );
      });
    });

    group('when deleteSubtasks is false', () {
      test(
        'returns Success after unlinking subtasks and deleting task',
        () async {
          // Arrange
          final task = TaskBuilder().withId('task-1').build();
          final dto = DeleteTaskDtoBuilder()
              .withTask(task)
              .withDeleteSubtasks(value: false)
              .build();

          when(
            () => mockTaskRepository.unlinkSubtasks(any()),
          ).thenAnswer((_) async => const Success(null));
          when(
            () => mockTaskRepository.delete(
              any(),
              operationId: any(named: 'operationId'),
            ),
          ).thenAnswer((_) async => const Success(1));
          when(
            () => mockTaskGoalConnectorRepository.removeAllByTaskId(
              any(),
              operationId: any(named: 'operationId'),
            ),
          ).thenAnswer((_) async => const Success(null));

          // Act
          final result = await usecase(dto);

          // Assert
          expect(result, isA<Success<void>>());
          verify(() => mockTaskRepository.unlinkSubtasks(any())).called(1);
          verify(
            () => mockTaskRepository.delete(
              'task-1',
              operationId: any(named: 'operationId'),
            ),
          ).called(1);
        },
      );

      test('deletes goal connector for the task', () async {
        // Arrange
        final task = TaskBuilder().withId('task-1').build();
        final dto = DeleteTaskDtoBuilder()
            .withTask(task)
            .withDeleteSubtasks(value: false)
            .build();

        when(
          () => mockTaskRepository.unlinkSubtasks(any()),
        ).thenAnswer((_) async => const Success(null));
        when(
          () => mockTaskRepository.delete(
            any(),
            operationId: any(named: 'operationId'),
          ),
        ).thenAnswer((_) async => const Success(1));
        when(
          () => mockTaskGoalConnectorRepository.removeAllByTaskId(
            any(),
            operationId: any(named: 'operationId'),
          ),
        ).thenAnswer((_) async => const Success(null));

        // Act
        await usecase(dto);

        // Assert
        verify(
          () => mockTaskGoalConnectorRepository.removeAllByTaskId(
            'task-1',
            operationId: any(named: 'operationId'),
          ),
        ).called(1);
      });

      test('returns Failure when unlinkSubtasks fails', () async {
        // Arrange
        final task = TaskBuilder().withId('task-1').build();
        final dto = DeleteTaskDtoBuilder()
            .withTask(task)
            .withDeleteSubtasks(value: false)
            .build();

        when(
          () => mockTaskRepository.unlinkSubtasks(any()),
        ).thenAnswer((_) async => const Failure('unlink error'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(() => mockTaskRepository.delete(any()));
        verifyNever(
          () => mockTaskGoalConnectorRepository.removeAllByTaskId(any()),
        );
      });

      test('returns Failure when delete fails', () async {
        // Arrange
        final task = TaskBuilder().withId('task-1').build();
        final dto = DeleteTaskDtoBuilder()
            .withTask(task)
            .withDeleteSubtasks(value: false)
            .build();

        when(
          () => mockTaskRepository.unlinkSubtasks(any()),
        ).thenAnswer((_) async => const Success(null));
        when(
          () => mockTaskRepository.delete(
            any(),
            operationId: any(named: 'operationId'),
          ),
        ).thenAnswer((_) async => const Failure('delete error'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(
          () => mockTaskGoalConnectorRepository.removeAllByTaskId(any()),
        );
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        final task = TaskBuilder().withId('task-1').build();
        final dto = DeleteTaskDtoBuilder()
            .withTask(task)
            .withDeleteSubtasks(value: true)
            .build();

        when(
          () => mockTaskRepository.deleteWithSubtasks(
            any(),
            operationId: any(named: 'operationId'),
          ),
        ).thenThrow(Exception('Unexpected error'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });
  });
}
