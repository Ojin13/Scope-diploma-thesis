import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/goals/domain/usecases/activate_goal_linked_habit_usecase.dart';
import 'package:scope/features/goals/domain/usecases/dto/activate_goal_linked_habit_dto.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late ActivateGoalLinkedHabitUsecase usecase;
  late MockHabitRepository mockHabitRepository;
  late MockPremadeHabitRepository mockPremadeHabitRepository;
  late MockCreateHabitUseCase mockCreateHabitUseCase;
  late MockGoalHabitConnectorRepository mockGoalHabitConnectorRepository;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockHabitRepository = MockHabitRepository();
    mockPremadeHabitRepository = MockPremadeHabitRepository();
    mockCreateHabitUseCase = MockCreateHabitUseCase();
    mockGoalHabitConnectorRepository = MockGoalHabitConnectorRepository();
    usecase = ActivateGoalLinkedHabitUsecase(
      mockHabitRepository,
      mockPremadeHabitRepository,
      mockCreateHabitUseCase,
      mockGoalHabitConnectorRepository,
    );
  });

  group('ActivateGoalLinkedHabitUsecase', () {
    final dto = ActivateGoalLinkedHabitDto(
      goalId: 'goal-1',
      premadeHabitId: 'premade-habit-1',
    );

    group('when user already has the premade habit', () {
      test('reuses existing habit and creates connector', () async {
        // Arrange
        final existingHabit = HabitBuilder()
            .withId('existing-habit-id')
            .withPremadeHabitId('premade-habit-1')
            .build();

        when(
          () => mockHabitRepository.getByPremadeHabitId(any()),
        ).thenAnswer((_) async => Success(existingHabit));
        when(
          () => mockGoalHabitConnectorRepository.addConnection(any(), any()),
        ).thenAnswer((_) async => const Success(null));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(
          () => mockGoalHabitConnectorRepository.addConnection(
            'goal-1',
            'existing-habit-id',
          ),
        ).called(1);
        verifyNever(() => mockCreateHabitUseCase(any()));
      });
    });

    group('when user does not have the premade habit', () {
      test('creates new habit from premade and creates connector', () async {
        // Arrange
        when(
          () => mockHabitRepository.getByPremadeHabitId(any()),
        ).thenAnswer((_) async => const Success(null));

        final premadeHabit = PremadeHabitBuilder()
            .withId('premade-habit-1')
            .withIntervals([HabitIntervalBuilder().build()])
            .build();

        when(
          () => mockPremadeHabitRepository.getById(any()),
        ).thenAnswer((_) async => Success(premadeHabit));
        when(
          () => mockCreateHabitUseCase(any()),
        ).thenAnswer((_) async => const Success('new-habit-id'));
        when(
          () => mockGoalHabitConnectorRepository.addConnection(any(), any()),
        ).thenAnswer((_) async => const Success(null));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(() => mockCreateHabitUseCase(any())).called(1);
        verify(
          () => mockGoalHabitConnectorRepository.addConnection(
            'goal-1',
            'new-habit-id',
          ),
        ).called(1);
      });
    });

    group('when checking existing habit fails', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () => mockHabitRepository.getByPremadeHabitId(any()),
        ).thenAnswer((_) async => const Failure('lookup failed'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(() => mockCreateHabitUseCase(any()));
        verifyNever(
          () => mockGoalHabitConnectorRepository.addConnection(any(), any()),
        );
      });
    });

    group('when fetching premade habit fails', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () => mockHabitRepository.getByPremadeHabitId(any()),
        ).thenAnswer((_) async => const Success(null));
        when(
          () => mockPremadeHabitRepository.getById(any()),
        ).thenAnswer((_) async => const Failure('not found'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(() => mockCreateHabitUseCase(any()));
      });
    });

    group('when habit creation fails', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () => mockHabitRepository.getByPremadeHabitId(any()),
        ).thenAnswer((_) async => const Success(null));

        final premadeHabit = PremadeHabitBuilder()
            .withId('premade-habit-1')
            .withIntervals([HabitIntervalBuilder().build()])
            .build();

        when(
          () => mockPremadeHabitRepository.getById(any()),
        ).thenAnswer((_) async => Success(premadeHabit));
        when(
          () => mockCreateHabitUseCase(any()),
        ).thenAnswer((_) async => const Failure('creation failed'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(
          () => mockGoalHabitConnectorRepository.addConnection(any(), any()),
        );
      });
    });
  });
}
