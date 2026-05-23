import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/usecases/crud/create_task_usecase.dart';
import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late CreateTaskUsecase usecase;
  late MockTaskRepository mockTaskRepository;
  late MockTimePeriodRepository mockTimePeriodRepository;
  late MockTaskGoalConnectorRepository mockTaskGoalConnectorRepository;
  late MockProjectRepository mockProjectRepository;
  late MockUnitOfWork mockUnitOfWork;
  late MockAnalyticsService mockAnalyticsService;
  late MockCompleteChecklistItemUseCase mockCompleteChecklistItemUseCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockTaskRepository = MockTaskRepository();
    mockTimePeriodRepository = MockTimePeriodRepository();
    mockTaskGoalConnectorRepository = MockTaskGoalConnectorRepository();
    mockProjectRepository = MockProjectRepository();
    mockUnitOfWork = MockUnitOfWork();
    mockAnalyticsService = MockAnalyticsService();
    mockCompleteChecklistItemUseCase = MockCompleteChecklistItemUseCase();
    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});
    when(
      () => mockCompleteChecklistItemUseCase(any()),
    ).thenAnswer((_) async => const Success(null));
    usecase = CreateTaskUsecase(
      mockTaskRepository,
      mockTimePeriodRepository,
      mockTaskGoalConnectorRepository,
      mockProjectRepository,
      mockUnitOfWork,
      mockAnalyticsService,
      mockCompleteChecklistItemUseCase,
    );
  });

  group('CreateTaskUsecase', () {
    final testTimePeriod = TimePeriodBuilder()
        .withId('tp-id')
        .withType(TimePeriodType.day)
        .withTimeValue(DateTime(2025, 6, 15))
        .build();

    final testDto = TaskCreationDtoBuilder()
        .withName('New Task')
        .withDescription('Description')
        .withPriority(TaskPriorityType.high)
        .withDifficulty(5)
        .withTimePeriodType(TimePeriodType.day)
        .withTimePeriodValue(DateTime(2025, 6, 15))
        .build();

    void stubTimePeriodSuccess() {
      when(
        () => mockTimePeriodRepository.handleTimePeriodInitialization(
          timePeriodType: any(named: 'timePeriodType'),
          timePeriodValue: any(named: 'timePeriodValue'),
        ),
      ).thenAnswer((_) async => Success(testTimePeriod));
    }

    void stubTaskCreateSuccess() {
      when(
        () => mockTaskRepository.create(any()),
      ).thenAnswer((_) async => Success(TaskBuilder().build()));
    }

    group('when all dependencies succeed', () {
      test('returns Success when task created without goal link', () async {
        // Arrange
        stubTimePeriodSuccess();
        stubTaskCreateSuccess();

        // Act
        final result = await usecase(testDto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(() => mockTaskRepository.create(any())).called(1);
        verifyNever(
          () => mockTaskGoalConnectorRepository.addConnection(any(), any()),
        );
      });

      test('returns Success when task created with goal link', () async {
        // Arrange
        stubTimePeriodSuccess();
        stubTaskCreateSuccess();
        when(
          () => mockTaskGoalConnectorRepository.addConnection(any(), any()),
        ).thenAnswer((_) async => const Success(null));

        final dtoWithGoal = TaskCreationDtoBuilder()
            .withGoalId('goal-123')
            .build();

        // Act
        final result = await usecase(dtoWithGoal);

        // Assert
        expect(result, isA<Success<void>>());
        verify(
          () =>
              mockTaskGoalConnectorRepository.addConnection('goal-123', any()),
        ).called(1);
      });

      test(
        'calls handleTimePeriodInitialization with correct time period type',
        () async {
          // Arrange
          stubTimePeriodSuccess();
          stubTaskCreateSuccess();

          final dto = TaskCreationDtoBuilder()
              .withTimePeriodType(TimePeriodType.week)
              .withTimePeriodValue(DateTime(2025, 6, 18))
              .build();

          // Act
          await usecase(dto);

          // Assert
          verify(
            () => mockTimePeriodRepository.handleTimePeriodInitialization(
              timePeriodType: TimePeriodType.week,
              timePeriodValue: any(named: 'timePeriodValue'),
            ),
          ).called(1);
        },
      );

      test('creates task with correct fields from DTO', () async {
        // Arrange
        stubTimePeriodSuccess();

        Task? capturedTask;
        when(() => mockTaskRepository.create(any())).thenAnswer((invocation) {
          capturedTask = invocation.positionalArguments[0] as Task;
          return Future.value(Success(capturedTask!));
        });

        final dto = TaskCreationDtoBuilder()
            .withName('My Task')
            .withDescription('My Description')
            .withPriority(TaskPriorityType.critical)
            .withDifficulty(7)
            .build();

        // Act
        await usecase(dto);

        // Assert
        expect(capturedTask, isNotNull);
        expect(capturedTask!.name, 'My Task');
        expect(capturedTask!.description, 'My Description');
        expect(capturedTask!.priority, TaskPriorityType.critical);
        expect(capturedTask!.difficulty, 7);
        expect(capturedTask!.isCompleted, false);
        expect(capturedTask!.isDeleted, false);
      });
    });

    group('when time period initialization fails', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () => mockTimePeriodRepository.handleTimePeriodInitialization(
            timePeriodType: any(named: 'timePeriodType'),
            timePeriodValue: any(named: 'timePeriodValue'),
          ),
        ).thenAnswer((_) async => const Failure('time period error'));

        // Act
        final result = await usecase(testDto);

        // Assert
        expect(result, isA<Failure<void>>());
      });

      test('does not create task', () async {
        // Arrange
        when(
          () => mockTimePeriodRepository.handleTimePeriodInitialization(
            timePeriodType: any(named: 'timePeriodType'),
            timePeriodValue: any(named: 'timePeriodValue'),
          ),
        ).thenAnswer((_) async => const Failure('time period error'));

        // Act
        await usecase(testDto);

        // Assert
        verifyNever(() => mockTaskRepository.create(any()));
      });
    });

    group('when task repository create fails', () {
      test('returns Failure', () async {
        // Arrange
        stubTimePeriodSuccess();
        when(
          () => mockTaskRepository.create(any()),
        ).thenAnswer((_) async => const Failure('create error'));

        // Act
        final result = await usecase(testDto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });

    group('when goal linking fails', () {
      test('returns Failure', () async {
        // Arrange
        stubTimePeriodSuccess();
        stubTaskCreateSuccess();
        when(
          () => mockTaskGoalConnectorRepository.addConnection(any(), any()),
        ).thenAnswer((_) async => const Failure('link error'));

        final dtoWithGoal = TaskCreationDtoBuilder()
            .withGoalId('goal-123')
            .build();

        // Act
        final result = await usecase(dtoWithGoal);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });

    group('edge cases', () {
      test('handles null goalId without calling addTaskConnection', () async {
        // Arrange
        stubTimePeriodSuccess();
        stubTaskCreateSuccess();

        final dtoNoGoal = TaskCreationDtoBuilder().build();

        // Act
        await usecase(dtoNoGoal);

        // Assert
        verifyNever(
          () => mockTaskGoalConnectorRepository.addConnection(any(), any()),
        );
      });

      test('handles null subTasks by defaulting to empty list', () async {
        // Arrange
        stubTimePeriodSuccess();

        Task? capturedTask;
        when(() => mockTaskRepository.create(any())).thenAnswer((invocation) {
          capturedTask = invocation.positionalArguments[0] as Task;
          return Future.value(Success(capturedTask!));
        });

        final dto = TaskCreationDtoBuilder().build();

        // Act
        await usecase(dto);

        // Assert
        expect(capturedTask!.subTasks, isEmpty);
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        when(
          () => mockTimePeriodRepository.handleTimePeriodInitialization(
            timePeriodType: any(named: 'timePeriodType'),
            timePeriodValue: any(named: 'timePeriodValue'),
          ),
        ).thenThrow(Exception('Unexpected error'));

        // Act
        final result = await usecase(testDto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });
  });
}
