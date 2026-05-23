import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/usecases/crud/update_task_usecase.dart';
import 'package:scope/features/tasks/domain/usecases/dto/task_modification_dto.dart';
import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late UpdateTaskUsecase usecase;
  late MockTaskRepository mockTaskRepository;
  late MockTimePeriodRepository mockTimePeriodRepository;
  late MockUnitOfWork mockUnitOfWork;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockTaskRepository = MockTaskRepository();
    mockTimePeriodRepository = MockTimePeriodRepository();
    mockUnitOfWork = MockUnitOfWork();
    usecase = UpdateTaskUsecase(
      mockTaskRepository,
      mockTimePeriodRepository,
      mockUnitOfWork,
    );
  });

  group('UpdateTaskUsecase', () {
    final originalTask = TaskBuilder()
        .withId('task-1')
        .withName('Original Name')
        .withDescription('Original Description')
        .withPriority(TaskPriorityType.normal)
        .withDifficulty(3)
        .build();

    group('when all dependencies succeed', () {
      test('returns Success when updated without time period change', () async {
        // Arrange
        final dto = TaskModificationDtoBuilder()
            .withOriginalTask(originalTask)
            .withName('Updated Name')
            .build();

        when(
          () => mockTaskRepository.update(any()),
        ).thenAnswer((_) async => Success(TaskBuilder().build()));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(() => mockTaskRepository.update(any())).called(1);
        verifyNever(
          () => mockTimePeriodRepository.handleTimePeriodInitialization(
            timePeriodType: any(named: 'timePeriodType'),
            timePeriodValue: any(named: 'timePeriodValue'),
          ),
        );
      });

      test('returns Success when updated with time period change', () async {
        // Arrange
        final newTimePeriod = TimePeriodBuilder()
            .withType(TimePeriodType.week)
            .withTimeValue(DateTime(2025, 6, 20))
            .build();

        final dto = TaskModificationDtoBuilder()
            .withOriginalTask(originalTask)
            .withTimePeriodType(TimePeriodType.week)
            .withTimePeriodValue(DateTime(2025, 6, 20))
            .build();

        when(
          () => mockTimePeriodRepository.handleTimePeriodInitialization(
            timePeriodType: any(named: 'timePeriodType'),
            timePeriodValue: any(named: 'timePeriodValue'),
          ),
        ).thenAnswer((_) async => Success(newTimePeriod));

        when(
          () => mockTaskRepository.update(any()),
        ).thenAnswer((_) async => Success(TaskBuilder().build()));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(
          () => mockTimePeriodRepository.handleTimePeriodInitialization(
            timePeriodType: TimePeriodType.week,
            timePeriodValue: any(named: 'timePeriodValue'),
          ),
        ).called(1);
        verify(() => mockTaskRepository.update(any())).called(1);
      });

      test('preserves original fields when DTO fields are null', () async {
        // Arrange
        final dto = TaskModificationDtoBuilder()
            .withOriginalTask(originalTask)
            .build();

        Task? capturedTask;
        when(() => mockTaskRepository.update(any())).thenAnswer((invocation) {
          capturedTask = invocation.positionalArguments[0] as Task;
          return Future.value(Success(capturedTask!));
        });

        // Act
        await usecase(dto);

        // Assert
        expect(capturedTask, isNotNull);
        expect(capturedTask!.name, 'Original Name');
        expect(capturedTask!.description, 'Original Description');
        expect(capturedTask!.priority, TaskPriorityType.normal);
        expect(capturedTask!.difficulty, 3);
      });

      test('overrides fields when DTO fields are provided', () async {
        // Arrange
        final dto = TaskModificationDtoBuilder()
            .withOriginalTask(originalTask)
            .withName('New Name')
            .withDescription('New Description')
            .withPriority(TaskPriorityType.critical)
            .withDifficulty(8)
            .build();

        Task? capturedTask;
        when(() => mockTaskRepository.update(any())).thenAnswer((invocation) {
          capturedTask = invocation.positionalArguments[0] as Task;
          return Future.value(Success(capturedTask!));
        });

        // Act
        await usecase(dto);

        // Assert
        expect(capturedTask, isNotNull);
        expect(capturedTask!.name, 'New Name');
        expect(capturedTask!.description, 'New Description');
        expect(capturedTask!.priority, TaskPriorityType.critical);
        expect(capturedTask!.difficulty, 8);
      });
    });

    group('when time period initialization fails', () {
      test('returns Failure', () async {
        // Arrange
        final dto = TaskModificationDtoBuilder()
            .withOriginalTask(originalTask)
            .withTimePeriodType(TimePeriodType.day)
            .withTimePeriodValue(DateTime(2025, 6, 15))
            .build();

        when(
          () => mockTimePeriodRepository.handleTimePeriodInitialization(
            timePeriodType: any(named: 'timePeriodType'),
            timePeriodValue: any(named: 'timePeriodValue'),
          ),
        ).thenAnswer((_) async => const Failure('time period error'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(() => mockTaskRepository.update(any()));
      });
    });

    group('when task repository update fails', () {
      test('returns Failure', () async {
        // Arrange
        final dto = TaskModificationDtoBuilder()
            .withOriginalTask(originalTask)
            .withName('Updated Name')
            .build();

        when(
          () => mockTaskRepository.update(any()),
        ).thenAnswer((_) async => const Failure('update error'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        final dto = TaskModificationDtoBuilder()
            .withOriginalTask(originalTask)
            .withTimePeriodType(TimePeriodType.day)
            .withTimePeriodValue(DateTime(2025, 6, 15))
            .build();

        when(
          () => mockTimePeriodRepository.handleTimePeriodInitialization(
            timePeriodType: any(named: 'timePeriodType'),
            timePeriodValue: any(named: 'timePeriodValue'),
          ),
        ).thenThrow(Exception('Unexpected error'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });

    group('edge cases', () {
      test(
        'skips time period update when only timePeriodType provided without timePeriodValue',
        () async {
          // Arrange
          final dto = TaskModificationDto(
            originalTask: originalTask,
            timePeriodType: TimePeriodType.week,
          );

          when(
            () => mockTaskRepository.update(any()),
          ).thenAnswer((_) async => Success(TaskBuilder().build()));

          // Act
          final result = await usecase(dto);

          // Assert
          expect(result, isA<Success<void>>());
          verify(() => mockTaskRepository.update(any())).called(1);
          verifyNever(
            () => mockTimePeriodRepository.handleTimePeriodInitialization(
              timePeriodType: any(named: 'timePeriodType'),
              timePeriodValue: any(named: 'timePeriodValue'),
            ),
          );
        },
      );
    });
  });
}
