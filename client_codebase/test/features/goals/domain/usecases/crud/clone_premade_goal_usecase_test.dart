import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/usecases/crud/clone_premade_goal_usecase.dart';
import 'package:scope/features/goals/domain/usecases/dto/clone_premade_goal_dto.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late ClonePremadeGoalUseCase usecase;
  late MockGoalRepository mockGoalRepository;
  late MockPremadeGoalRepository mockPremadeGoalRepository;
  late MockTimePeriodRepository mockTimePeriodRepository;
  late MockUnitOfWork mockUnitOfWork;
  late MockAnalyticsService mockAnalyticsService;
  late MockPremadeTaskCreatorService mockPremadeTaskCreatorService;
  late MockCompleteChecklistItemUseCase mockCompleteChecklistItemUseCase;
  late MockCreateNextSubGoalUseCase mockCreateNextSubGoalUseCase;
  late MockReconcileRetrospectionNotificationsUseCase mockReconcile;
  late MockUserEventRepository mockUserEventRepository;

  setUpAll(initTestEnvironment);

  setUp(() {
    MockableDate.setTestNow(DateTime(2025, 1, 29));
    mockGoalRepository = MockGoalRepository();
    mockPremadeGoalRepository = MockPremadeGoalRepository();
    mockTimePeriodRepository = MockTimePeriodRepository();
    mockUnitOfWork = MockUnitOfWork();
    mockAnalyticsService = MockAnalyticsService();
    mockPremadeTaskCreatorService = MockPremadeTaskCreatorService();
    mockCompleteChecklistItemUseCase = MockCompleteChecklistItemUseCase();
    mockCreateNextSubGoalUseCase = MockCreateNextSubGoalUseCase();
    mockReconcile = MockReconcileRetrospectionNotificationsUseCase();
    mockUserEventRepository = MockUserEventRepository();

    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});
    when(
      () => mockCompleteChecklistItemUseCase(any()),
    ).thenAnswer((_) async => const Success(null));
    when(() => mockReconcile()).thenAnswer((_) async {});
    when(() => mockUserEventRepository.create(any())).thenAnswer(
      (_) async => Success(
        UserEvent(
          id: 'event-id',
          eventType: UserEventType.premadeGoalChange,
          eventData: '{}',
          isDeleted: false,
        ),
      ),
    );

    usecase = ClonePremadeGoalUseCase(
      mockGoalRepository,
      mockPremadeGoalRepository,
      mockTimePeriodRepository,
      mockUnitOfWork,
      mockAnalyticsService,
      mockPremadeTaskCreatorService,
      mockCompleteChecklistItemUseCase,
      mockCreateNextSubGoalUseCase,
      mockReconcile,
      mockUserEventRepository,
    );
  });

  tearDown(MockableDate.resetTestNow);

  void stubTimePeriodSuccess() {
    when(
      () => mockTimePeriodRepository.handleTimePeriodInitialization(
        timePeriodType: any(named: 'timePeriodType'),
        timePeriodValue: any(named: 'timePeriodValue'),
      ),
    ).thenAnswer(
      (_) async => Success(TimePeriodBuilder().build()),
    );
  }

  void stubGoalCreateSuccess() {
    when(
      () => mockGoalRepository.create(any()),
    ).thenAnswer((_) async => Success(GoalBuilder().build()));
  }

  void stubServiceCreateTasksSuccess() {
    when(
      () => mockPremadeTaskCreatorService.createTasksForGoal(
        premadeTasks: any(named: 'premadeTasks'),
        goalId: any(named: 'goalId'),
        parentTimePeriod: any(named: 'parentTimePeriod'),
      ),
    ).thenAnswer((_) async {});
  }

  void stubServiceCreateInfocardsSuccess() {
    when(
      () => mockPremadeTaskCreatorService.createInfocardsForGoal(
        premadeInfocards: any(named: 'premadeInfocards'),
        goalId: any(named: 'goalId'),
        parentTimePeriod: any(named: 'parentTimePeriod'),
      ),
    ).thenAnswer((_) async {});
  }

  void stubChangeUsageCountSuccess() {
    when(
      () => mockPremadeGoalRepository.changeUsageCount(any(), any()),
    ).thenAnswer(
      (_) async => Success(PremadeGoalBuilder().build()),
    );
  }

  void stubCreateNextSubGoalSuccess() {
    when(
      () => mockCreateNextSubGoalUseCase(any()),
    ).thenAnswer((_) async => Success(GoalBuilder().build()));
  }

  void stubAllSuccess() {
    stubTimePeriodSuccess();
    stubGoalCreateSuccess();
    stubServiceCreateTasksSuccess();
    stubServiceCreateInfocardsSuccess();
    stubChangeUsageCountSuccess();
    stubCreateNextSubGoalSuccess();
  }

  group('ClonePremadeGoalUseCase', () {
    group('basic cloning', () {
      test('returns Success when cloning a simple premade goal', () async {
        // Arrange
        stubAllSuccess();
        final premadeGoal = PremadeGoalBuilder().build();
        final dto = ClonePremadeGoalDto(
          premadeGoal: premadeGoal,
        );

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(() => mockGoalRepository.create(any())).called(1);
      });

      test('creates goal with correct fields from premade template', () async {
        // Arrange
        stubAllSuccess();
        Goal? capturedGoal;
        when(() => mockGoalRepository.create(any())).thenAnswer((inv) {
          capturedGoal = inv.positionalArguments[0] as Goal;
          return Future.value(Success(capturedGoal!));
        });

        final premadeGoal = PremadeGoalBuilder()
            .withName('Learn Guitar')
            .withDescription('Master guitar basics')
            .withDifficulty(4)
            .build();

        final dto = ClonePremadeGoalDto(
          premadeGoal: premadeGoal,
        );

        // Act
        await usecase(dto);

        // Assert
        expect(capturedGoal, isNotNull);
        expect(capturedGoal!.name, 'Learn Guitar');
        expect(capturedGoal!.description, 'Master guitar basics');
        expect(capturedGoal!.isCompleted, false);
        expect(capturedGoal!.isDeleted, false);
        expect(capturedGoal!.deadline, isNotNull);
        expect(capturedGoal!.premadeGoalId, premadeGoal.id);
      });

      test('preserves isContainer flag from premade template', () async {
        // Arrange
        stubAllSuccess();
        Goal? capturedGoal;
        when(() => mockGoalRepository.create(any())).thenAnswer((inv) {
          capturedGoal = inv.positionalArguments[0] as Goal;
          return Future.value(Success(capturedGoal!));
        });

        final premadeGoal = PremadeGoalBuilder().asContainer().build();
        final dto = ClonePremadeGoalDto(
          premadeGoal: premadeGoal,
        );

        // Act
        await usecase(dto);

        // Assert
        expect(capturedGoal!.isContainer, isTrue);
      });

      test('sets premadeGoalId on created goal', () async {
        // Arrange
        stubAllSuccess();
        Goal? capturedGoal;
        when(() => mockGoalRepository.create(any())).thenAnswer((inv) {
          capturedGoal = inv.positionalArguments[0] as Goal;
          return Future.value(Success(capturedGoal!));
        });

        final premadeGoal = PremadeGoalBuilder()
            .withId('premade-goal-123')
            .build();
        final dto = ClonePremadeGoalDto(
          premadeGoal: premadeGoal,
        );

        // Act
        await usecase(dto);

        // Assert
        expect(capturedGoal!.premadeGoalId, 'premade-goal-123');
      });

      test('increments usage count on successful clone', () async {
        // Arrange
        stubAllSuccess();
        final premadeGoal = PremadeGoalBuilder()
            .withId('premade-goal-abc')
            .build();
        final dto = ClonePremadeGoalDto(
          premadeGoal: premadeGoal,
        );

        // Act
        await usecase(dto);

        // Assert
        verify(
          () => mockPremadeGoalRepository.changeUsageCount(
            'premade-goal-abc',
            1,
          ),
        ).called(1);
      });
    });

    group('sub-goals', () {
      test('delegates first child creation to CreateNextSubGoalUseCase '
          'for ordered parent', () async {
        // Arrange
        stubAllSuccess();
        final subGoal1 = PremadeGoalBuilder().withId('sub-goal-1').build();
        final subGoal2 = PremadeGoalBuilder().withId('sub-goal-2').build();
        final premadeGoal = PremadeGoalBuilder().withSubGoals([
          subGoal1,
          subGoal2,
        ]).build();

        // Act
        await usecase(ClonePremadeGoalDto(premadeGoal: premadeGoal));

        // Assert
        verify(() => mockCreateNextSubGoalUseCase(any())).called(1);
      });

      test('delegates all children creation to CreateNextSubGoalUseCase '
          'for unordered parent', () async {
        // Arrange
        stubAllSuccess();
        final subGoal1 = PremadeGoalBuilder().withId('sub-goal-1').build();
        final subGoal2 = PremadeGoalBuilder().withId('sub-goal-2').build();
        final premadeGoal = PremadeGoalBuilder()
            .withAllowUnorderedCompletion(allow: true)
            .withSubGoals([subGoal1, subGoal2])
            .build();

        // Act
        await usecase(ClonePremadeGoalDto(premadeGoal: premadeGoal));

        // Assert
        verify(() => mockCreateNextSubGoalUseCase(any())).called(2);
      });
    });

    group('connected tasks', () {
      test('delegates task creation to PremadeTaskCreatorService', () async {
        // Arrange
        stubAllSuccess();
        final task = PremadeTaskBuilder()
            .withId('task-1')
            .withName('Task 1')
            .build();
        final premadeGoal = PremadeGoalBuilder().withConnectedTasks([
          task,
        ]).build();

        // Act
        await usecase(ClonePremadeGoalDto(premadeGoal: premadeGoal));

        // Assert
        verify(
          () => mockPremadeTaskCreatorService.createTasksForGoal(
            premadeTasks: any(named: 'premadeTasks'),
            goalId: any(named: 'goalId'),
            parentTimePeriod: any(named: 'parentTimePeriod'),
          ),
        ).called(1);
      });
    });

    group('time period', () {
      test('initializes time period from premade goal template', () async {
        // Arrange
        stubAllSuccess();
        final premadeGoal = PremadeGoalBuilder()
            .withTimePeriodType(TimePeriodType.year)
            .build();
        final dto = ClonePremadeGoalDto(
          premadeGoal: premadeGoal,
        );

        // Act
        await usecase(dto);

        // Assert
        verify(
          () => mockTimePeriodRepository.handleTimePeriodInitialization(
            timePeriodType: TimePeriodType.year,
            timePeriodValue: any(named: 'timePeriodValue'),
          ),
        ).called(1);
      });

      test('normalizes time period value to start of period', () async {
        // Arrange
        stubAllSuccess();
        final premadeGoal = PremadeGoalBuilder()
            .withTimePeriodType(TimePeriodType.month)
            .build();
        final dto = ClonePremadeGoalDto(
          premadeGoal: premadeGoal,
        );

        // Act
        await usecase(dto);

        // Assert
        verify(
          () => mockTimePeriodRepository.handleTimePeriodInitialization(
            timePeriodType: TimePeriodType.month,
            timePeriodValue: any(named: 'timePeriodValue'),
          ),
        ).called(1);
      });

      test('returns Failure when time period initialization fails', () async {
        // Arrange
        when(
          () => mockTimePeriodRepository.handleTimePeriodInitialization(
            timePeriodType: any(named: 'timePeriodType'),
            timePeriodValue: any(named: 'timePeriodValue'),
          ),
        ).thenAnswer((_) async => const Failure('time period error'));

        final premadeGoal = PremadeGoalBuilder().build();
        final dto = ClonePremadeGoalDto(
          premadeGoal: premadeGoal,
        );

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });

    group('custom start date', () {
      test('sets started field from custom startDate', () async {
        // Arrange
        stubAllSuccess();

        final capturedGoals = <Goal>[];
        when(() => mockGoalRepository.create(any())).thenAnswer((inv) {
          final goal = inv.positionalArguments[0] as Goal;
          capturedGoals.add(goal);
          return Future.value(Success(goal));
        });

        final premadeGoal = PremadeGoalBuilder()
            .withTimePeriodType(TimePeriodType.month)
            .build();

        final customStartDate = DateTime(2025, 3, 15);
        final dto = ClonePremadeGoalDto(
          premadeGoal: premadeGoal,
          startDate: customStartDate,
        );

        // Act
        await usecase(dto);

        // Assert
        expect(capturedGoals, hasLength(1));
        expect(capturedGoals[0].started, customStartDate);
      });

      test('falls back to today when startDate is null', () async {
        // Arrange
        stubAllSuccess();

        final capturedGoals = <Goal>[];
        when(() => mockGoalRepository.create(any())).thenAnswer((inv) {
          final goal = inv.positionalArguments[0] as Goal;
          capturedGoals.add(goal);
          return Future.value(Success(goal));
        });

        final premadeGoal = PremadeGoalBuilder()
            .withTimePeriodType(TimePeriodType.month)
            .build();

        final dto = ClonePremadeGoalDto(
          premadeGoal: premadeGoal,
        );

        // Act
        await usecase(dto);

        // Assert
        expect(capturedGoals, hasLength(1));
        expect(capturedGoals[0].started, DateTime(2025, 1, 29));
      });
    });

    group('error handling', () {
      test('returns Failure when goal creation fails', () async {
        // Arrange
        stubTimePeriodSuccess();
        when(
          () => mockGoalRepository.create(any()),
        ).thenAnswer((_) async => const Failure('create error'));

        final premadeGoal = PremadeGoalBuilder().build();
        final dto = ClonePremadeGoalDto(
          premadeGoal: premadeGoal,
        );

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });

      test('returns Failure when task creation service throws', () async {
        // Arrange
        stubTimePeriodSuccess();
        stubGoalCreateSuccess();
        stubChangeUsageCountSuccess();
        when(
          () => mockPremadeTaskCreatorService.createTasksForGoal(
            premadeTasks: any(named: 'premadeTasks'),
            goalId: any(named: 'goalId'),
            parentTimePeriod: any(named: 'parentTimePeriod'),
          ),
        ).thenThrow(Exception('task creation failed'));

        final task = PremadeTaskBuilder().build();
        final premadeGoal = PremadeGoalBuilder().withConnectedTasks([
          task,
        ]).build();
        final dto = ClonePremadeGoalDto(
          premadeGoal: premadeGoal,
        );

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });

      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        stubTimePeriodSuccess();
        when(
          () => mockGoalRepository.create(any()),
        ).thenThrow(Exception('Unexpected'));

        final premadeGoal = PremadeGoalBuilder().build();
        final dto = ClonePremadeGoalDto(
          premadeGoal: premadeGoal,
        );

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });
  });
}
