import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope/features/habits/domain/usecases/crud/delete_habit_usecase.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late DeleteHabitUseCase usecase;
  late MockHabitRepository mockHabitRepository;
  late MockHabitIntervalRepository mockHabitIntervalRepository;
  late MockHabitCompletionLogRepository mockHabitCompletionLogRepository;
  late MockUserEventRepository mockUserEventRepository;
  late MockPremadeHabitRepository mockPremadeHabitRepository;
  late MockHabitUnitRepository mockHabitUnitRepository;
  late MockGoalHabitConnectorRepository mockGoalHabitConnectorRepository;
  late MockSoldierRepository mockSoldierRepository;
  late MockUnitOfWork mockUnitOfWork;
  late MockAnalyticsService mockAnalyticsService;
  late MockReconcileHabitNotificationsUseCase
  mockReconcileHabitNotificationsUseCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockHabitRepository = MockHabitRepository();
    mockHabitIntervalRepository = MockHabitIntervalRepository();
    mockHabitCompletionLogRepository = MockHabitCompletionLogRepository();
    mockUserEventRepository = MockUserEventRepository();
    mockPremadeHabitRepository = MockPremadeHabitRepository();
    mockHabitUnitRepository = MockHabitUnitRepository();
    mockGoalHabitConnectorRepository = MockGoalHabitConnectorRepository();
    mockSoldierRepository = MockSoldierRepository();
    mockUnitOfWork = MockUnitOfWork();
    mockAnalyticsService = MockAnalyticsService();
    mockReconcileHabitNotificationsUseCase =
        MockReconcileHabitNotificationsUseCase();

    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});
    when(
      () => mockReconcileHabitNotificationsUseCase(),
    ).thenAnswer((_) async {});

    usecase = DeleteHabitUseCase(
      habitRepository: mockHabitRepository,
      habitIntervalRepository: mockHabitIntervalRepository,
      habitCompletionLogRepository: mockHabitCompletionLogRepository,
      userEventRepository: mockUserEventRepository,
      premadeHabitRepository: mockPremadeHabitRepository,
      habitUnitRepository: mockHabitUnitRepository,
      goalHabitConnectorRepository: mockGoalHabitConnectorRepository,
      soldierRepository: mockSoldierRepository,
      unitOfWork: mockUnitOfWork,
      analyticsService: mockAnalyticsService,
      reconcileHabitNotificationsUseCase:
          mockReconcileHabitNotificationsUseCase,
    );
  });

  group('DeleteHabitUseCase', () {
    void stubSuccessfulDeletion() {
      when(
        () => mockHabitCompletionLogRepository.deleteHabitCompletionLogs(any()),
      ).thenAnswer((_) async => const Success(null));
      when(
        () => mockHabitIntervalRepository.deleteHabitIntervals(any()),
      ).thenAnswer((_) async => const Success(null));
      when(
        () => mockGoalHabitConnectorRepository.removeAllByHabitId(any()),
      ).thenAnswer((_) async => const Success(null));
      when(
        () => mockSoldierRepository.deleteByHabitId(any()),
      ).thenAnswer((_) async => const Success(null));
      when(
        () => mockHabitRepository.delete(any()),
      ).thenAnswer((_) async => const Success(1));
    }

    group('when deletion succeeds for basic habit', () {
      test('returns Success and deletes logs, intervals, and habit', () async {
        // Arrange
        stubSuccessfulDeletion();
        final habit = HabitBuilder().build();

        // Act
        final result = await usecase(habit);

        // Assert
        expect(result, isA<Success<void>>());
        verify(
          () => mockHabitCompletionLogRepository.deleteHabitCompletionLogs(
            habit.id,
          ),
        ).called(1);
        verify(
          () => mockHabitIntervalRepository.deleteHabitIntervals(habit.id),
        ).called(1);
        verify(() => mockHabitRepository.delete(habit.id)).called(1);
        verifyNever(() => mockUserEventRepository.create(any()));
        verifyNever(
          () => mockPremadeHabitRepository.changeUsageCount(any(), any()),
        );
      });
    });

    group('when deletion succeeds with premadeHabitId', () {
      test('creates user event and decrements premade usage count', () async {
        // Arrange
        stubSuccessfulDeletion();
        // non-custom premade habit so the author cleanup step is skipped
        when(() => mockPremadeHabitRepository.getById(any())).thenAnswer(
          (_) async =>
              Success(PremadeHabitBuilder().withId('premade-1').build()),
        );
        when(() => mockUserEventRepository.create(any())).thenAnswer(
          (_) async => Success(
            UserEvent(
              id: 'event-id',
              eventType: UserEventType.premadeHabitChange,
              eventData: '{"habitId":"premade-1","isAdded":false}',
              isDeleted: false,
            ),
          ),
        );
        when(
          () => mockPremadeHabitRepository.changeUsageCount(any(), any()),
        ).thenAnswer((_) async => Success(PremadeHabitBuilder().build()));

        final habit = HabitBuilder().withPremadeHabitId('premade-1').build();

        // Act
        final result = await usecase(habit);

        // Assert
        expect(result, isA<Success<void>>());
        verify(() => mockUserEventRepository.create(any())).called(1);
        verify(
          () => mockPremadeHabitRepository.changeUsageCount('premade-1', -1),
        ).called(1);
      });
    });

    group('when log deletion fails', () {
      test('returns Failure and does not proceed further', () async {
        // Arrange
        when(
          () =>
              mockHabitCompletionLogRepository.deleteHabitCompletionLogs(any()),
        ).thenAnswer((_) async => const Failure('log deletion error'));

        final habit = HabitBuilder().build();

        // Act
        final result = await usecase(habit);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(
          () => mockHabitIntervalRepository.deleteHabitIntervals(any()),
        );
        verifyNever(() => mockHabitRepository.delete(any()));
      });
    });

    group('when interval deletion fails', () {
      test('returns Failure and does not delete habit', () async {
        // Arrange
        when(
          () =>
              mockHabitCompletionLogRepository.deleteHabitCompletionLogs(any()),
        ).thenAnswer((_) async => const Success(null));
        when(
          () => mockHabitIntervalRepository.deleteHabitIntervals(any()),
        ).thenAnswer((_) async => const Failure('interval deletion error'));

        final habit = HabitBuilder().build();

        // Act
        final result = await usecase(habit);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(() => mockHabitRepository.delete(any()));
      });
    });

    group('when habit deletion fails', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () =>
              mockHabitCompletionLogRepository.deleteHabitCompletionLogs(any()),
        ).thenAnswer((_) async => const Success(null));
        when(
          () => mockHabitIntervalRepository.deleteHabitIntervals(any()),
        ).thenAnswer((_) async => const Success(null));
        when(
          () => mockGoalHabitConnectorRepository.removeAllByHabitId(any()),
        ).thenAnswer((_) async => const Success(null));
        when(
          () => mockSoldierRepository.deleteByHabitId(any()),
        ).thenAnswer((_) async => const Success(null));
        when(
          () => mockHabitRepository.delete(any()),
        ).thenAnswer((_) async => const Failure('habit deletion error'));

        final habit = HabitBuilder().build();

        // Act
        final result = await usecase(habit);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        when(
          () =>
              mockHabitCompletionLogRepository.deleteHabitCompletionLogs(any()),
        ).thenThrow(Exception('Unexpected'));

        final habit = HabitBuilder().build();

        // Act
        final result = await usecase(habit);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });
  });
}
