import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/services/goal_period_validation_service.dart';
import 'package:scope/features/goals/domain/usecases/crud/create_goal_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late CreateGoalUsecase usecase;
  late MockGoalRepository mockGoalRepository;
  late MockUnitOfWork mockUnitOfWork;
  late MockAnalyticsService mockAnalyticsService;
  late MockCompleteChecklistItemUseCase mockCompleteChecklistItemUseCase;
  late GoalPeriodValidationService goalPeriodValidationService;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockGoalRepository = MockGoalRepository();
    mockUnitOfWork = MockUnitOfWork();
    mockAnalyticsService = MockAnalyticsService();
    mockCompleteChecklistItemUseCase = MockCompleteChecklistItemUseCase();
    goalPeriodValidationService = GoalPeriodValidationService();
    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});
    when(
      () => mockCompleteChecklistItemUseCase(any()),
    ).thenAnswer((_) async => const Success(null));
    usecase = CreateGoalUsecase(
      mockGoalRepository,
      mockUnitOfWork,
      mockAnalyticsService,
      mockCompleteChecklistItemUseCase,
      goalPeriodValidationService,
    );
  });

  group('CreateGoalUsecase', () {
    void stubGoalCreateSuccess() {
      when(
        () => mockGoalRepository.create(any()),
      ).thenAnswer((_) async => Success(GoalBuilder().build()));
    }

    group('when creating a top-level goal', () {
      test('returns Success', () async {
        // Arrange
        stubGoalCreateSuccess();
        final dto = GoalCreationDtoBuilder().build();

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(() => mockGoalRepository.create(any())).called(1);
      });

      test('creates goal with correct fields from DTO', () async {
        // Arrange
        Goal? capturedGoal;
        when(() => mockGoalRepository.create(any())).thenAnswer((inv) {
          capturedGoal = inv.positionalArguments[0] as Goal;
          return Future.value(Success(capturedGoal!));
        });

        final dto = GoalCreationDtoBuilder()
            .withName('My Goal')
            .withDescription('Goal description')
            .build();

        // Act
        await usecase(dto);

        // Assert
        expect(capturedGoal, isNotNull);
        expect(capturedGoal!.name, 'My Goal');
        expect(capturedGoal!.description, 'Goal description');
        expect(capturedGoal!.isCompleted, false);
        expect(capturedGoal!.isDeleted, false);
      });

      test('does not fetch parent goal', () async {
        // Arrange
        stubGoalCreateSuccess();
        final dto = GoalCreationDtoBuilder().build();

        // Act
        await usecase(dto);

        // Assert
        verifyNever(() => mockGoalRepository.getById(any()));
      });
    });

    group('when creating a sub-goal', () {
      test('fetches parent goal for deadline constraint', () async {
        // Arrange
        stubGoalCreateSuccess();
        when(() => mockGoalRepository.getById(any())).thenAnswer(
          (_) async => Success(
            GoalBuilder()
                .withId('parent-id')
                .withDeadline(DateTime(2025, 12, 31))
                .build(),
          ),
        );

        final dto = GoalCreationDtoBuilder()
            .withParentGoalId('parent-id')
            .build();

        // Act
        await usecase(dto);

        // Assert
        verify(() => mockGoalRepository.getById('parent-id')).called(1);
      });

      test('clamps deadline to parent deadline when exceeding', () async {
        // Arrange
        final parentDeadline = DateTime(2025, 7, 15);
        when(() => mockGoalRepository.getById(any())).thenAnswer(
          (_) async => Success(
            GoalBuilder()
                .withId('parent-id')
                .withDeadline(parentDeadline)
                .build(),
          ),
        );

        Goal? capturedGoal;
        when(() => mockGoalRepository.create(any())).thenAnswer((inv) {
          capturedGoal = inv.positionalArguments[0] as Goal;
          return Future.value(Success(capturedGoal!));
        });

        final dto = GoalCreationDtoBuilder()
            .withParentGoalId('parent-id')
            .withDeadline(DateTime(2026))
            .build();

        // Act
        await usecase(dto);

        // Assert
        expect(capturedGoal, isNotNull);
        expect(capturedGoal!.deadline!.isAfter(parentDeadline), isFalse);
      });
    });

    group('when repository create fails', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () => mockGoalRepository.create(any()),
        ).thenAnswer((_) async => const Failure('create error'));

        final dto = GoalCreationDtoBuilder().build();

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
          () => mockGoalRepository.create(any()),
        ).thenThrow(Exception('Unexpected'));

        final dto = GoalCreationDtoBuilder().build();

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });
  });
}
