import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope/features/habits/domain/usecases/crud/create_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_creation_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/sealed_unit_type.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late CreateHabitUseCase usecase;
  late MockHabitRepository mockHabitRepository;
  late MockHabitUnitRepository mockHabitUnitRepository;
  late MockHabitIntervalRepository mockHabitIntervalRepository;
  late MockUserEventRepository mockUserEventRepository;
  late MockPremadeHabitRepository mockPremadeHabitRepository;
  late MockSoldierRepository mockSoldierRepository;
  late MockUnitOfWork mockUnitOfWork;
  late MockAnalyticsService mockAnalyticsService;
  late MockCompleteChecklistItemUseCase mockCompleteChecklistItemUseCase;
  late MockReconcileHabitNotificationsUseCase
  mockReconcileHabitNotificationsUseCase;
  late MockCheckHabitSlotLimitUseCase mockCheckHabitSlotLimitUseCase;
  late MockGoalHabitConnectorRepository mockGoalHabitConnectorRepository;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockHabitRepository = MockHabitRepository();
    mockHabitUnitRepository = MockHabitUnitRepository();
    mockHabitIntervalRepository = MockHabitIntervalRepository();
    mockUserEventRepository = MockUserEventRepository();
    mockPremadeHabitRepository = MockPremadeHabitRepository();
    mockSoldierRepository = MockSoldierRepository();
    mockGoalHabitConnectorRepository = MockGoalHabitConnectorRepository();
    mockUnitOfWork = MockUnitOfWork();
    mockAnalyticsService = MockAnalyticsService();
    mockCompleteChecklistItemUseCase = MockCompleteChecklistItemUseCase();
    mockReconcileHabitNotificationsUseCase =
        MockReconcileHabitNotificationsUseCase();
    mockCheckHabitSlotLimitUseCase = MockCheckHabitSlotLimitUseCase();
    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});
    when(
      () => mockCheckHabitSlotLimitUseCase(any()),
    ).thenAnswer((_) async => const Success(true));
    when(
      () => mockCompleteChecklistItemUseCase(any()),
    ).thenAnswer((_) async => const Success(null));
    when(
      () => mockReconcileHabitNotificationsUseCase(),
    ).thenAnswer((_) async {});

    usecase = CreateHabitUseCase(
      mockHabitRepository,
      mockHabitUnitRepository,
      mockHabitIntervalRepository,
      mockUserEventRepository,
      mockPremadeHabitRepository,
      mockSoldierRepository,
      mockGoalHabitConnectorRepository,
      mockUnitOfWork,
      mockAnalyticsService,
      mockCompleteChecklistItemUseCase,
      mockReconcileHabitNotificationsUseCase,
      mockCheckHabitSlotLimitUseCase,
    );
  });

  group('CreateHabitUseCase', () {
    final existingUnit = HabitUnitBuilder().withId('unit-1').build();
    final existingGoalUnit = HabitUnitBuilder().withId('goal-unit-1').build();

    HabitCreationDto createDto({
      String? premadeHabitId,
      String? linkToGoalId,
    }) => HabitCreationDto(
      name: 'Test Habit',
      description: 'Test description',
      isBadHabit: false,
      goalIntervalType: GoalIntervalType.perDay,
      showHabitIntervalType: ShowHabitIntervalType.daily,
      showHabitOnDays: '1111111',
      completionGoal: 10,
      habitUnitChoice: ExistingHabitUnit(existingUnit),
      goalUnitChoice: ExistingHabitUnit(existingGoalUnit),
      iconCode: 'love',
      startDate: DateTime(2025, 6, 15),
      category: HabitCategoryType.fitness,
      premadeHabitId: premadeHabitId,
      linkToGoalId: linkToGoalId,
    );

    void stubSuccessfulCreation() {
      when(
        () => mockHabitIntervalRepository.create(any()),
      ).thenAnswer((_) async => Success(HabitIntervalBuilder().build()));
      when(
        () => mockHabitRepository.create(any()),
      ).thenAnswer((_) async => Success(HabitBuilder().build()));
      when(
        () => mockSoldierRepository.create(any()),
      ).thenAnswer((_) async => Success(SoldierBuilder().build()));
    }

    group('when creation succeeds with existing units', () {
      test(
        'returns Success and creates habit, interval, and soldier',
        () async {
          // Arrange
          stubSuccessfulCreation();
          final dto = createDto();

          // Act
          final result = await usecase(dto);

          // Assert
          expect(result, isA<Success<void>>());
          verify(() => mockHabitIntervalRepository.create(any())).called(1);
          verify(() => mockHabitRepository.create(any())).called(1);
          verify(() => mockSoldierRepository.create(any())).called(1);
          verifyNever(() => mockHabitUnitRepository.create(any()));
          verifyNever(() => mockUserEventRepository.create(any()));
        },
      );
    });

    group('when premadeHabitId is provided', () {
      test('creates user event and increments premade usage count', () async {
        // Arrange
        stubSuccessfulCreation();
        when(() => mockUserEventRepository.create(any())).thenAnswer(
          (_) async => Success(
            UserEvent(
              id: 'event-id',
              eventType: UserEventType.premadeHabitChange,
              eventData: '{"habitId":"premade-1","isAdded":true}',
              isDeleted: false,
            ),
          ),
        );
        when(
          () => mockPremadeHabitRepository.changeUsageCount(any(), any()),
        ).thenAnswer((_) async => Success(PremadeHabitBuilder().build()));

        final dto = createDto(premadeHabitId: 'premade-1');

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(() => mockUserEventRepository.create(any())).called(1);
        verify(
          () => mockPremadeHabitRepository.changeUsageCount('premade-1', 1),
        ).called(1);
      });
    });

    group('when linkToGoalId is provided', () {
      test('creates goal-habit connection after habit creation', () async {
        // Arrange
        stubSuccessfulCreation();
        when(
          () => mockGoalHabitConnectorRepository.addConnection(any(), any()),
        ).thenAnswer((_) async => const Success(null));

        final dto = createDto(linkToGoalId: 'goal-1');

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(
          () => mockGoalHabitConnectorRepository.addConnection(
            'goal-1',
            any(),
          ),
        ).called(1);
      });

      test('returns Failure when goal-habit connection fails', () async {
        // Arrange
        stubSuccessfulCreation();
        when(
          () => mockGoalHabitConnectorRepository.addConnection(any(), any()),
        ).thenAnswer((_) async => const Failure('connection error'));

        final dto = createDto(linkToGoalId: 'goal-1');

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });

    group('when linkToGoalId is null', () {
      test('does not create goal-habit connection', () async {
        // Arrange
        stubSuccessfulCreation();
        final dto = createDto();

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verifyNever(
          () => mockGoalHabitConnectorRepository.addConnection(any(), any()),
        );
      });
    });

    group('when habit creation fails', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () => mockHabitIntervalRepository.create(any()),
        ).thenAnswer((_) async => Success(HabitIntervalBuilder().build()));
        when(
          () => mockHabitRepository.create(any()),
        ).thenAnswer((_) async => const Failure('create error'));

        final dto = createDto();

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(() => mockSoldierRepository.create(any()));
      });
    });

    group('when soldier creation fails', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () => mockHabitIntervalRepository.create(any()),
        ).thenAnswer((_) async => Success(HabitIntervalBuilder().build()));
        when(
          () => mockHabitRepository.create(any()),
        ).thenAnswer((_) async => Success(HabitBuilder().build()));
        when(
          () => mockSoldierRepository.create(any()),
        ).thenAnswer((_) async => const Failure('soldier error'));

        final dto = createDto();

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        when(
          () => mockHabitIntervalRepository.create(any()),
        ).thenThrow(Exception('Unexpected'));

        final dto = createDto();

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });
  });
}
