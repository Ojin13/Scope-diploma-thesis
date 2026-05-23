import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/usecases/crud/create_journal_entry_usecase.dart';
import 'package:scope/features/profile/domain/services/exp_calculation_service.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late CreateJournalEntryUsecase usecase;
  late MockJournalEntryRepository mockRepository;
  late MockTimePeriodRepository mockTimePeriodRepository;
  late MockUnitOfWork mockUnitOfWork;
  late MockAnalyticsService mockAnalyticsService;
  late MockUserRepository mockUserRepository;
  late MockCompletionEventService mockCompletionEventService;
  late MockCompleteChecklistItemUseCase mockCompleteChecklistItemUseCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockRepository = MockJournalEntryRepository();
    mockTimePeriodRepository = MockTimePeriodRepository();
    mockUnitOfWork = MockUnitOfWork();
    mockAnalyticsService = MockAnalyticsService();
    mockUserRepository = MockUserRepository();
    mockCompletionEventService = MockCompletionEventService();
    mockCompleteChecklistItemUseCase = MockCompleteChecklistItemUseCase();
    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});
    when(
      () => mockUserRepository.grantExp(any()),
    ).thenAnswer((_) async => Success(AppUserBuilder().build()));
    when(
      () => mockUserRepository.grantSilver(any()),
    ).thenAnswer((_) async => Success(AppUserBuilder().build()));
    when(
      () => mockCompletionEventService.queueGrantRewardEvent(
        goldAmount: any(named: 'goldAmount'),
        expAmount: any(named: 'expAmount'),
        silverAmount: any(named: 'silverAmount'),
        reason: any(named: 'reason'),
      ),
    ).thenAnswer((_) async {});
    when(
      () => mockCompleteChecklistItemUseCase(any()),
    ).thenAnswer((_) async => const Success(null));
    when(
      () => mockRepository.getSnapshot(),
    ).thenAnswer((_) async => const Success(<JournalEntry>[]));
    usecase = CreateJournalEntryUsecase(
      mockRepository,
      mockTimePeriodRepository,
      mockUnitOfWork,
      mockAnalyticsService,
      mockUserRepository,
      mockCompletionEventService,
      mockCompleteChecklistItemUseCase,
    );
  });

  group('CreateJournalEntryUsecase', () {
    void stubTimePeriodSuccess() {
      when(
        () => mockTimePeriodRepository.handleTimePeriodInitialization(
          timePeriodType: any(named: 'timePeriodType'),
          timePeriodValue: any(named: 'timePeriodValue'),
        ),
      ).thenAnswer((_) async => Success(TimePeriodBuilder().build()));
    }

    void stubCreateSuccess() {
      when(
        () => mockRepository.create(any()),
      ).thenAnswer((_) async => Success(JournalEntryBuilder().build()));
    }

    group('when all dependencies succeed', () {
      test('returns Success', () async {
        // Arrange
        stubTimePeriodSuccess();
        stubCreateSuccess();
        final dto = JournalEntryCreationDtoBuilder().build();

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(() => mockRepository.create(any())).called(1);
      });

      test(
        'grants XP via userRepository.grantExp with content-based amount',
        () async {
          // Arrange
          stubTimePeriodSuccess();
          stubCreateSuccess();
          final content = 'A' * 500;
          final dto = JournalEntryCreationDtoBuilder()
              .withContent(content)
              .build();

          // Act
          await usecase(dto);

          // Assert
          final expectedExp = ExpCalculationService.calculateJournalEntryExp(
            content.length,
          );
          verify(
            () => mockUserRepository.grantExp(expectedExp),
          ).called(1);
        },
      );

      test('creates entry with correct fields from DTO', () async {
        // Arrange
        stubTimePeriodSuccess();

        JournalEntry? capturedEntry;
        when(() => mockRepository.create(any())).thenAnswer((inv) {
          capturedEntry = inv.positionalArguments[0] as JournalEntry;
          return Future.value(Success(capturedEntry!));
        });

        final dto = JournalEntryCreationDtoBuilder()
            .withHeadline('My Day')
            .withContent('Great day!')
            .withGuidedJournalQuestionSetId('seven_whys')
            .build();

        // Act
        await usecase(dto);

        // Assert
        expect(capturedEntry, isNotNull);
        expect(capturedEntry!.headline, 'My Day');
        expect(capturedEntry!.content, 'Great day!');
        expect(capturedEntry!.isDeleted, false);
        expect(capturedEntry!.guidedJournalQuestionSetId, 'seven_whys');
      });

      test(
        'guidedJournalQuestionSetId is null for free-form entries',
        () async {
          // Arrange
          stubTimePeriodSuccess();

          JournalEntry? capturedEntry;
          when(() => mockRepository.create(any())).thenAnswer((inv) {
            capturedEntry = inv.positionalArguments[0] as JournalEntry;
            return Future.value(Success(capturedEntry!));
          });

          final dto = JournalEntryCreationDtoBuilder().build();

          // Act
          await usecase(dto);

          // Assert
          expect(capturedEntry, isNotNull);
          expect(capturedEntry!.guidedJournalQuestionSetId, isNull);
        },
      );

      test('initializes time period with correct type', () async {
        // Arrange
        stubTimePeriodSuccess();
        stubCreateSuccess();

        final dto = JournalEntryCreationDtoBuilder()
            .withTimePeriodType(TimePeriodType.week)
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
      });
    });

    group('when daily journal XP cap is reached', () {
      test('does not grant XP for the 11th+ entry on the same day', () async {
        // Arrange
        final entryDate = DateTime(2025, 6, 15);
        final timePeriod = TimePeriodBuilder().withTimeValue(entryDate).build();
        final existingEntries = List.generate(
          ExpCalculationService.maxDailyJournalEntriesForExp,
          (i) => JournalEntryBuilder()
              .withId('entry-$i')
              .withTimePeriod(timePeriod)
              .build(),
        );

        stubTimePeriodSuccess();
        stubCreateSuccess();
        when(
          () => mockRepository.getSnapshot(),
        ).thenAnswer((_) async => Success(existingEntries));

        final dto = JournalEntryCreationDtoBuilder()
            .withTimePeriodValue(entryDate)
            .build();

        // Act
        await usecase(dto);

        // Assert
        verifyNever(() => mockUserRepository.grantExp(any()));
        verifyNever(
          () => mockCompletionEventService.queueGrantRewardEvent(
            goldAmount: any(named: 'goldAmount'),
            expAmount: any(named: 'expAmount'),
            reason: any(named: 'reason'),
          ),
        );
      });

      test('grants XP when under the daily cap', () async {
        // Arrange
        final entryDate = DateTime(2025, 6, 15);
        final timePeriod = TimePeriodBuilder().withTimeValue(entryDate).build();
        final existingEntries = List.generate(
          ExpCalculationService.maxDailyJournalEntriesForExp - 1,
          (i) => JournalEntryBuilder()
              .withId('entry-$i')
              .withTimePeriod(timePeriod)
              .build(),
        );

        stubTimePeriodSuccess();
        stubCreateSuccess();
        when(
          () => mockRepository.getSnapshot(),
        ).thenAnswer((_) async => Success(existingEntries));

        final dto = JournalEntryCreationDtoBuilder()
            .withTimePeriodValue(entryDate)
            .build();

        // Act
        await usecase(dto);

        // Assert
        verify(() => mockUserRepository.grantExp(any())).called(1);
      });
    });

    group('when time period initialization fails', () {
      test('returns Failure and does not create entry', () async {
        // Arrange
        when(
          () => mockTimePeriodRepository.handleTimePeriodInitialization(
            timePeriodType: any(named: 'timePeriodType'),
            timePeriodValue: any(named: 'timePeriodValue'),
          ),
        ).thenAnswer((_) async => const Failure('time period error'));

        final dto = JournalEntryCreationDtoBuilder().build();

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(() => mockRepository.create(any()));
      });
    });

    group('when repository create fails', () {
      test('returns Failure', () async {
        // Arrange
        stubTimePeriodSuccess();
        when(
          () => mockRepository.create(any()),
        ).thenAnswer((_) async => const Failure('create error'));

        final dto = JournalEntryCreationDtoBuilder().build();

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
          () => mockTimePeriodRepository.handleTimePeriodInitialization(
            timePeriodType: any(named: 'timePeriodType'),
            timePeriodValue: any(named: 'timePeriodValue'),
          ),
        ).thenThrow(Exception('Unexpected'));

        final dto = JournalEntryCreationDtoBuilder().build();

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });
  });
}
