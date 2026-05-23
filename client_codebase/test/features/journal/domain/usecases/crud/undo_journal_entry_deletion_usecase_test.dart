import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/journal/domain/usecases/crud/undo_journal_entry_deletion_usecase.dart';
import 'package:scope/features/profile/domain/services/exp_calculation_service.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late UndoJournalEntryDeletionUsecase usecase;
  late MockJournalEntryRepository mockJournalEntryRepository;
  late MockUserRepository mockUserRepository;
  late MockUserEventQueuer mockUserEventQueuer;
  late MockUnitOfWork mockUnitOfWork;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockJournalEntryRepository = MockJournalEntryRepository();
    mockUserRepository = MockUserRepository();
    mockUserEventQueuer = MockUserEventQueuer();
    mockUnitOfWork = MockUnitOfWork();

    usecase = UndoJournalEntryDeletionUsecase(
      mockJournalEntryRepository,
      mockUserRepository,
      mockUserEventQueuer,
      mockUnitOfWork,
    );
  });

  group('UndoJournalEntryDeletionUsecase', () {
    final entry = JournalEntryBuilder()
        .withId('entry-1')
        .withContent('A' * 500)
        .build();

    group('when restore succeeds', () {
      test('restores entry and re-grants XP and silver', () async {
        // Arrange
        when(
          () => mockJournalEntryRepository.restore(any()),
        ).thenAnswer((_) async => Success(entry));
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

        // Act
        final result = await usecase(entry);

        // Assert
        expect(result, isA<Success<void>>());

        verify(() => mockJournalEntryRepository.restore('entry-1')).called(1);

        final expectedExp = ExpCalculationService.calculateJournalEntryExp(500);
        verify(() => mockUserRepository.grantExp(expectedExp)).called(1);

        verify(() => mockUserRepository.grantSilver(1)).called(1);

        verify(
          () => mockUserEventQueuer.queueGrantRewardEvent(
            goldAmount: 0,
            expAmount: expectedExp,
            silverAmount: 1,
            reason: RewardReason.journalEntryCreation,
          ),
        ).called(1);
      });
    });

    group('when restore fails', () {
      test('returns Failure without re-granting XP/silver', () async {
        // Arrange
        when(
          () => mockJournalEntryRepository.restore(any()),
        ).thenAnswer((_) async => const Failure('restore error'));

        // Act
        final result = await usecase(entry);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(() => mockUserRepository.grantExp(any()));
        verifyNever(() => mockUserRepository.grantSilver(any()));
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        when(
          () => mockJournalEntryRepository.restore(any()),
        ).thenThrow(Exception('Unexpected error'));

        // Act
        final result = await usecase(entry);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });
  });
}
