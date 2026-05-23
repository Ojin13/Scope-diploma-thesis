import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/usecases/crud/undo_habit_completion_log_deletion_usecase.dart';
import 'package:scope/features/habits/domain/usecases/dto/undo_habit_completion_log_deletion_dto.dart';
import 'package:scope/features/profile/domain/services/exp_calculation_service.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late UndoHabitCompletionLogDeletionUseCase usecase;
  late MockHabitCompletionLogRepository mockHabitCompletionLogRepository;
  late MockUserRepository mockUserRepository;
  late MockUserEventQueuer mockUserEventQueuer;
  late MockUnitOfWork mockUnitOfWork;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockHabitCompletionLogRepository = MockHabitCompletionLogRepository();
    mockUserRepository = MockUserRepository();
    mockUserEventQueuer = MockUserEventQueuer();
    mockUnitOfWork = MockUnitOfWork();

    usecase = UndoHabitCompletionLogDeletionUseCase(
      habitCompletionLogRepository: mockHabitCompletionLogRepository,
      userRepository: mockUserRepository,
      completionEventService: mockUserEventQueuer,
      unitOfWork: mockUnitOfWork,
    );
  });

  group('UndoHabitCompletionLogDeletionUseCase', () {
    final restoredLog = HabitCompletionLogBuilder().withId('log-1').build();

    void stubSuccessfulRestore() {
      when(
        () => mockHabitCompletionLogRepository.restore(any()),
      ).thenAnswer((_) async => Success(restoredLog));
      when(
        () => mockUserRepository.grantExp(any()),
      ).thenAnswer((_) async => Success(AppUserBuilder().build()));
      when(
        () => mockUserRepository.grantSilver(any()),
      ).thenAnswer((_) async => Success(AppUserBuilder().build()));
      when(
        () => mockUserEventQueuer.queueGrantRewardEvent(
          goldAmount: any(named: 'goldAmount'),
          expAmount: any(named: 'expAmount'),
          silverAmount: any(named: 'silverAmount'),
          reason: any(named: 'reason'),
        ),
      ).thenAnswer((_) async {});
    }

    group('when restoring a good habit log', () {
      test('re-grants XP and positive silver', () async {
        // Arrange
        stubSuccessfulRestore();
        const dto = UndoHabitCompletionLogDeletionDto(
          logId: 'log-1',
          isBadHabit: false,
        );

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<HabitCompletionLog>>());
        verify(
          () => mockHabitCompletionLogRepository.restore('log-1'),
        ).called(1);
        verify(
          () => mockUserRepository.grantExp(ExpCalculationService.habitLogExp),
        ).called(1);
        verify(() => mockUserRepository.grantSilver(1)).called(1);
        verify(
          () => mockUserEventQueuer.queueGrantRewardEvent(
            goldAmount: 0,
            expAmount: ExpCalculationService.habitLogExp,
            silverAmount: 1,
            reason: RewardReason.habitCompletion,
          ),
        ).called(1);
      });
    });

    group('when restoring a bad habit log', () {
      test('re-grants XP and negative silver', () async {
        // Arrange
        stubSuccessfulRestore();
        const dto = UndoHabitCompletionLogDeletionDto(
          logId: 'log-1',
          isBadHabit: true,
        );

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<HabitCompletionLog>>());
        verify(
          () => mockUserRepository.grantExp(ExpCalculationService.habitLogExp),
        ).called(1);
        // Bad habit: delete grants +1 silver, so undo grants -1
        verify(() => mockUserRepository.grantSilver(-1)).called(1);
        verify(
          () => mockUserEventQueuer.queueGrantRewardEvent(
            goldAmount: 0,
            expAmount: ExpCalculationService.habitLogExp,
            silverAmount: -1,
            reason: RewardReason.habitCompletion,
          ),
        ).called(1);
      });
    });

    group('when restore fails', () {
      test('returns Failure without re-granting XP/silver', () async {
        // Arrange
        when(
          () => mockHabitCompletionLogRepository.restore(any()),
        ).thenAnswer((_) async => const Failure('restore error'));
        const dto = UndoHabitCompletionLogDeletionDto(
          logId: 'log-1',
          isBadHabit: false,
        );

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<HabitCompletionLog>>());
        verifyNever(() => mockUserRepository.grantExp(any()));
        verifyNever(() => mockUserRepository.grantSilver(any()));
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        when(
          () => mockHabitCompletionLogRepository.restore(any()),
        ).thenThrow(Exception('Unexpected error'));
        const dto = UndoHabitCompletionLogDeletionDto(
          logId: 'log-1',
          isBadHabit: false,
        );

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<dynamic>>());
      });
    });
  });
}
