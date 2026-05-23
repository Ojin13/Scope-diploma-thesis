import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/usecases/crud/update_goal_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late UpdateGoalUsecase usecase;
  late MockGoalRepository mockGoalRepository;
  late MockUnitOfWork mockUnitOfWork;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockGoalRepository = MockGoalRepository();
    mockUnitOfWork = MockUnitOfWork();
    usecase = UpdateGoalUsecase(mockGoalRepository, mockUnitOfWork);
  });

  group('UpdateGoalUsecase', () {
    final originalGoal = GoalBuilder()
        .withId('goal-1')
        .withName('Original Name')
        .withDescription('Original Description')
        .build();

    group('when repository succeeds', () {
      test('returns Success', () async {
        // Arrange
        when(
          () => mockGoalRepository.update(any()),
        ).thenAnswer((_) async => Success(GoalBuilder().build()));

        final dto = GoalUpdateDtoBuilder()
            .withGoal(originalGoal)
            .withName('Updated Name')
            .build();

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(() => mockGoalRepository.update(any())).called(1);
      });

      test('preserves original fields when DTO fields are null', () async {
        // Arrange
        Goal? capturedGoal;
        when(() => mockGoalRepository.update(any())).thenAnswer((inv) {
          capturedGoal = inv.positionalArguments[0] as Goal;
          return Future.value(Success(capturedGoal!));
        });

        final dto = GoalUpdateDtoBuilder().withGoal(originalGoal).build();

        // Act
        await usecase(dto);

        // Assert
        expect(capturedGoal, isNotNull);
        expect(capturedGoal!.name, 'Original Name');
        expect(capturedGoal!.description, 'Original Description');
      });

      test('overrides fields when DTO fields are provided', () async {
        // Arrange
        Goal? capturedGoal;
        when(() => mockGoalRepository.update(any())).thenAnswer((inv) {
          capturedGoal = inv.positionalArguments[0] as Goal;
          return Future.value(Success(capturedGoal!));
        });

        final dto = GoalUpdateDtoBuilder()
            .withGoal(originalGoal)
            .withName('New Name')
            .withDescription('New Description')
            .build();

        // Act
        await usecase(dto);

        // Assert
        expect(capturedGoal, isNotNull);
        expect(capturedGoal!.name, 'New Name');
        expect(capturedGoal!.description, 'New Description');
      });
    });

    group('when repository fails', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () => mockGoalRepository.update(any()),
        ).thenAnswer((_) async => const Failure('update error'));

        final dto = GoalUpdateDtoBuilder().withGoal(originalGoal).build();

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
          () => mockGoalRepository.update(any()),
        ).thenThrow(Exception('Unexpected'));

        final dto = GoalUpdateDtoBuilder().withGoal(originalGoal).build();

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });
  });
}
