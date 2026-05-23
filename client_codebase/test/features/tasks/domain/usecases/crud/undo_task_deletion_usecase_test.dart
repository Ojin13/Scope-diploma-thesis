import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/tasks/domain/usecases/crud/undo_task_deletion_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late UndoTaskDeletionUsecase usecase;
  late MockTaskRepository mockTaskRepository;
  late MockTaskGoalConnectorRepository mockTaskGoalConnectorRepository;
  late MockUnitOfWork mockUnitOfWork;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockTaskRepository = MockTaskRepository();
    mockTaskGoalConnectorRepository = MockTaskGoalConnectorRepository();
    mockUnitOfWork = MockUnitOfWork();
    usecase = UndoTaskDeletionUsecase(
      mockTaskRepository,
      mockTaskGoalConnectorRepository,
      mockUnitOfWork,
    );
  });

  group('UndoTaskDeletionUsecase', () {
    final task = TaskBuilder().withId('task-1').build();

    group('when restore succeeds with operationId', () {
      test('restores task and its goal connectors', () async {
        // Arrange
        const operationId = 'op-123';
        when(
          () => mockTaskRepository.getOperationId(any()),
        ).thenAnswer((_) async => const Success(operationId));
        when(
          () => mockTaskRepository.restoreWithSubtasks(any()),
        ).thenAnswer((_) async => const Success(null));
        when(
          () => mockTaskGoalConnectorRepository.restoreByOperationId(any()),
        ).thenAnswer((_) async => const Success(null));

        // Act
        final result = await usecase(task);

        // Assert
        expect(result, isA<Success<void>>());
        verify(
          () => mockTaskRepository.getOperationId('task-1'),
        ).called(1);
        verify(
          () => mockTaskRepository.restoreWithSubtasks(task),
        ).called(1);
        verify(
          () =>
              mockTaskGoalConnectorRepository.restoreByOperationId(operationId),
        ).called(1);
      });
    });

    group('when restore succeeds without operationId', () {
      test('restores task but skips connector restoration', () async {
        // Arrange
        when(
          () => mockTaskRepository.getOperationId(any()),
        ).thenAnswer((_) async => const Success(null));
        when(
          () => mockTaskRepository.restoreWithSubtasks(any()),
        ).thenAnswer((_) async => const Success(null));

        // Act
        final result = await usecase(task);

        // Assert
        expect(result, isA<Success<void>>());
        verify(
          () => mockTaskRepository.restoreWithSubtasks(task),
        ).called(1);
        verifyNever(
          () => mockTaskGoalConnectorRepository.restoreByOperationId(any()),
        );
      });
    });

    group('when restore fails', () {
      test('returns Failure when task restore fails', () async {
        // Arrange
        when(
          () => mockTaskRepository.getOperationId(any()),
        ).thenAnswer((_) async => const Success('op-123'));
        when(
          () => mockTaskRepository.restoreWithSubtasks(any()),
        ).thenAnswer((_) async => const Failure('restore error'));

        // Act
        final result = await usecase(task);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(
          () => mockTaskGoalConnectorRepository.restoreByOperationId(any()),
        );
      });

      test('returns Failure when connector restore fails', () async {
        // Arrange
        when(
          () => mockTaskRepository.getOperationId(any()),
        ).thenAnswer((_) async => const Success('op-123'));
        when(
          () => mockTaskRepository.restoreWithSubtasks(any()),
        ).thenAnswer((_) async => const Success(null));
        when(
          () => mockTaskGoalConnectorRepository.restoreByOperationId(any()),
        ).thenAnswer((_) async => const Failure('connector restore error'));

        // Act
        final result = await usecase(task);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });

    group('reads operationId before restoring tasks', () {
      test('operationId is read first since restore clears it', () async {
        // Arrange
        final callOrder = <String>[];
        when(
          () => mockTaskRepository.getOperationId(any()),
        ).thenAnswer((_) async {
          callOrder.add('getOperationId');
          return const Success('op-123');
        });
        when(
          () => mockTaskRepository.restoreWithSubtasks(any()),
        ).thenAnswer((_) async {
          callOrder.add('restoreWithSubtasks');
          return const Success(null);
        });
        when(
          () => mockTaskGoalConnectorRepository.restoreByOperationId(any()),
        ).thenAnswer((_) async {
          callOrder.add('restoreByOperationId');
          return const Success(null);
        });

        // Act
        await usecase(task);

        // Assert
        expect(callOrder, [
          'getOperationId',
          'restoreWithSubtasks',
          'restoreByOperationId',
        ]);
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        when(
          () => mockTaskRepository.getOperationId(any()),
        ).thenThrow(Exception('Unexpected error'));

        // Act
        final result = await usecase(task);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });
  });
}
