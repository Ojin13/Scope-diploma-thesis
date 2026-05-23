import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/services/habit_completion_cost_service.dart';
import 'package:scope/features/habits/domain/usecases/complete_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_completion_log_dto.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/profile/domain/services/exp_calculation_service.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late CompleteHabitUseCase usecase;
  late MockHabitCompletionLogRepository mockCompletionLogRepository;
  late MockJournalEntryRepository mockJournalEntryRepository;
  late MockUserRepository mockUserRepository;
  late MockAnalyticsService mockAnalyticsService;
  late MockCompletionEventService mockCompletionEventService;
  late MockCancelHabitReminderUseCase mockCancelHabitReminderUseCase;
  late MockReconcileHabitNotificationsUseCase
  mockReconcileHabitNotificationsUseCase;
  late MockCompleteChecklistItemUseCase mockCompleteChecklistItemUseCase;

  final completionLog = HabitCompletionLogBuilder().build();

  void stubLogHabitCompletionSuccess() {
    when(
      () => mockCompletionLogRepository.logHabitCompletion(
        habit: any(named: 'habit'),
        quantity: any(named: 'quantity'),
        habitUnit: any(named: 'habitUnit'),
        timestamp: any(named: 'timestamp'),
        gainedExperience: any(named: 'gainedExperience'),
        gainedStrength: any(named: 'gainedStrength'),
        gainedIntelligence: any(named: 'gainedIntelligence'),
        gainedSocial: any(named: 'gainedSocial'),
        gainedVitality: any(named: 'gainedVitality'),
        gainedClarity: any(named: 'gainedClarity'),
        gainedCharisma: any(named: 'gainedCharisma'),
        gainedWillpower: any(named: 'gainedWillpower'),
        note: any(named: 'note'),
        logPrice: any(named: 'logPrice'),
      ),
    ).thenAnswer((_) async => Success(completionLog));
  }

  void stubLogHabitCompletionFailure() {
    when(
      () => mockCompletionLogRepository.logHabitCompletion(
        habit: any(named: 'habit'),
        quantity: any(named: 'quantity'),
        habitUnit: any(named: 'habitUnit'),
        timestamp: any(named: 'timestamp'),
        gainedExperience: any(named: 'gainedExperience'),
        gainedStrength: any(named: 'gainedStrength'),
        gainedIntelligence: any(named: 'gainedIntelligence'),
        gainedSocial: any(named: 'gainedSocial'),
        gainedVitality: any(named: 'gainedVitality'),
        gainedClarity: any(named: 'gainedClarity'),
        gainedCharisma: any(named: 'gainedCharisma'),
        gainedWillpower: any(named: 'gainedWillpower'),
        note: any(named: 'note'),
        logPrice: any(named: 'logPrice'),
      ),
    ).thenAnswer((_) async => const Failure('log error'));
  }

  void verifyLogHabitCompletionNeverCalled() {
    verifyNever(
      () => mockCompletionLogRepository.logHabitCompletion(
        habit: any(named: 'habit'),
        quantity: any(named: 'quantity'),
        habitUnit: any(named: 'habitUnit'),
        timestamp: any(named: 'timestamp'),
        gainedExperience: any(named: 'gainedExperience'),
        gainedStrength: any(named: 'gainedStrength'),
        gainedIntelligence: any(named: 'gainedIntelligence'),
        gainedSocial: any(named: 'gainedSocial'),
        gainedVitality: any(named: 'gainedVitality'),
        gainedClarity: any(named: 'gainedClarity'),
        gainedCharisma: any(named: 'gainedCharisma'),
        gainedWillpower: any(named: 'gainedWillpower'),
        note: any(named: 'note'),
        logPrice: any(named: 'logPrice'),
      ),
    );
  }

  setUpAll(initTestEnvironment);

  setUp(() {
    mockCompletionLogRepository = MockHabitCompletionLogRepository();
    mockJournalEntryRepository = MockJournalEntryRepository();
    mockUserRepository = MockUserRepository();
    mockAnalyticsService = MockAnalyticsService();
    mockCompletionEventService = MockCompletionEventService();
    mockCancelHabitReminderUseCase = MockCancelHabitReminderUseCase();
    mockReconcileHabitNotificationsUseCase =
        MockReconcileHabitNotificationsUseCase();
    mockCompleteChecklistItemUseCase = MockCompleteChecklistItemUseCase();
    when(
      () => mockCompleteChecklistItemUseCase(any()),
    ).thenAnswer((_) async => const Success(null));
    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});
    when(() => mockCancelHabitReminderUseCase()).thenAnswer((_) async {});
    when(
      () => mockReconcileHabitNotificationsUseCase(),
    ).thenAnswer((_) async {});
    when(
      () => mockCompletionEventService.queueGrantRewardEvent(
        goldAmount: any(named: 'goldAmount'),
        expAmount: any(named: 'expAmount'),
        silverAmount: any(named: 'silverAmount'),
        reason: any(named: 'reason'),
      ),
    ).thenAnswer((_) async {});
    when(
      () => mockUserRepository.grantExp(any()),
    ).thenAnswer((_) async => Success(AppUserBuilder().build()));
    when(
      () => mockUserRepository.grantSilver(any()),
    ).thenAnswer((_) async => Success(AppUserBuilder().build()));
    when(
      () => mockUserRepository.getCurrentUser(),
    ).thenAnswer((_) async => Success(AppUserBuilder().build()));
    when(
      () => mockJournalEntryRepository.getHydratedStream(),
    ).thenReturn(Success(Stream.value(<JournalEntry>[])));
    usecase = CompleteHabitUseCase(
      mockCompletionLogRepository,
      mockJournalEntryRepository,
      mockUserRepository,
      mockAnalyticsService,
      mockCompletionEventService,
      mockCancelHabitReminderUseCase,
      mockReconcileHabitNotificationsUseCase,
      mockCompleteChecklistItemUseCase,
    );
  });

  group('CompleteHabitUseCase', () {
    group("when logging today's completion (cost=0)", () {
      test('returns Success without checking gold', () async {
        // Arrange
        final today = MockableDate.localNow();
        final habit = HabitBuilder().build();
        final habitUnit = HabitUnitBuilder().build();
        final dto = HabitCompletionLogDto(
          habit: habit,
          habitUnit: habitUnit,
          quantity: 1,
          logTime: today,
        );

        when(
          () => mockCompletionLogRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success(<HabitCompletionLog>[]));
        stubLogHabitCompletionSuccess();

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verifyNever(() => mockUserRepository.grantGold(any()));
      });

      test('grants XP via userRepository.grantExp', () async {
        // Arrange
        final today = MockableDate.localNow();
        final habit = HabitBuilder().build();
        final habitUnit = HabitUnitBuilder().build();
        final dto = HabitCompletionLogDto(
          habit: habit,
          habitUnit: habitUnit,
          quantity: 1,
          logTime: today,
        );

        when(
          () => mockCompletionLogRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success(<HabitCompletionLog>[]));
        stubLogHabitCompletionSuccess();
        when(
          () => mockUserRepository.grantExp(any()),
        ).thenAnswer((_) async => Success(AppUserBuilder().build()));

        // Act
        await usecase(dto);

        // Assert
        verify(
          () => mockUserRepository.grantExp(ExpCalculationService.habitLogExp),
        ).called(1);
      });
    });

    group('when habit already completed today', () {
      test('does not grant user avatar XP for duplicate completion', () async {
        // Arrange
        final today = MockableDate.localNow();
        final existingLog = HabitCompletionLogBuilder()
            .withLogTime(today)
            .withGainedExperience(45)
            .build();
        final habit = HabitBuilder().withCompletionLogs([existingLog]).build();
        final habitUnit = HabitUnitBuilder().build();
        final dto = HabitCompletionLogDto(
          habit: habit,
          habitUnit: habitUnit,
          quantity: 1,
          logTime: today,
        );

        when(
          () => mockCompletionLogRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success(<HabitCompletionLog>[]));
        stubLogHabitCompletionSuccess();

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
    });

    group('when daily habit XP cap is reached', () {
      test('does not grant user avatar XP or habit XP', () async {
        // Arrange
        final today = MockableDate.localNow();
        final existingLogs = List.generate(
          ExpCalculationService.maxDailyHabitCompletionsForExp,
          (i) => HabitCompletionLogBuilder()
              .withId('log-$i')
              .withHabitId('habit-$i')
              .withLogTime(today)
              .withGainedExperience(45)
              .build(),
        );

        // per-habit dedup would allow this, but global daily cap blocks it
        final habit = HabitBuilder().build();
        final habitUnit = HabitUnitBuilder().build();
        final dto = HabitCompletionLogDto(
          habit: habit,
          habitUnit: habitUnit,
          quantity: 1,
          logTime: today,
        );

        when(
          () => mockCompletionLogRepository.getSnapshot(),
        ).thenAnswer((_) async => Success(existingLogs));
        stubLogHabitCompletionSuccess();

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

      test('still grants XP when under the daily cap', () async {
        // Arrange
        final today = MockableDate.localNow();
        final existingLogs = List.generate(
          ExpCalculationService.maxDailyHabitCompletionsForExp - 1,
          (i) => HabitCompletionLogBuilder()
              .withId('log-$i')
              .withHabitId('habit-$i')
              .withLogTime(today)
              .withGainedExperience(45)
              .build(),
        );

        final habit = HabitBuilder().build();
        final habitUnit = HabitUnitBuilder().build();
        final dto = HabitCompletionLogDto(
          habit: habit,
          habitUnit: habitUnit,
          quantity: 1,
          logTime: today,
        );

        when(
          () => mockCompletionLogRepository.getSnapshot(),
        ).thenAnswer((_) async => Success(existingLogs));
        stubLogHabitCompletionSuccess();

        // Act
        await usecase(dto);

        // Assert
        verify(
          () => mockUserRepository.grantExp(ExpCalculationService.habitLogExp),
        ).called(1);
      });
    });

    group('when logging past completion with insufficient gold', () {
      test('returns Failure', () async {
        // Arrange
        final pastDate = MockableDate.localNow().subtract(
          const Duration(days: 5),
        );
        final habit = HabitBuilder().build();
        final habitUnit = HabitUnitBuilder().build();
        final dto = HabitCompletionLogDto(
          habit: habit,
          habitUnit: habitUnit,
          quantity: 1,
          logTime: pastDate,
        );
        final user = AppUserBuilder().withGoldAmount(10).build();

        when(
          () => mockUserRepository.getCurrentUser(),
        ).thenAnswer((_) async => Success(user));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyLogHabitCompletionNeverCalled();
      });
    });

    group('when logging past completion with sufficient gold', () {
      test('deducts gold and returns Success', () async {
        // Arrange
        final pastDate = MockableDate.localNow().subtract(
          const Duration(days: 2),
        );
        final habit = HabitBuilder().build();
        final habitUnit = HabitUnitBuilder().build();
        final dto = HabitCompletionLogDto(
          habit: habit,
          habitUnit: habitUnit,
          quantity: 1,
          logTime: pastDate,
        );
        final user = AppUserBuilder().withGoldAmount(500).build();

        when(
          () => mockUserRepository.getCurrentUser(),
        ).thenAnswer((_) async => Success(user));
        when(
          () => mockUserRepository.grantGold(any()),
        ).thenAnswer((_) async => Success(user));
        when(
          () => mockCompletionLogRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success(<HabitCompletionLog>[]));
        stubLogHabitCompletionSuccess();

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(() => mockUserRepository.grantGold(any())).called(1);
      });
    });

    group('gold boundary tests', () {
      test('returns Success when gold exactly equals cost', () async {
        // Arrange
        final twoDaysAgo = MockableDate.localNow().getStartOfDay().subtract(
          const Duration(days: 2),
        );
        final expectedCost = HabitCompletionCostService.calculateCost(
          twoDaysAgo,
          1,
        );
        final habit = HabitBuilder().build();
        final habitUnit = HabitUnitBuilder().build();
        final dto = HabitCompletionLogDto(
          habit: habit,
          habitUnit: habitUnit,
          quantity: 1,
          logTime: twoDaysAgo,
        );
        final user = AppUserBuilder().withGoldAmount(expectedCost).build();

        when(
          () => mockUserRepository.getCurrentUser(),
        ).thenAnswer((_) async => Success(user));
        when(
          () => mockUserRepository.grantGold(any()),
        ).thenAnswer((_) async => Success(user));
        when(
          () => mockCompletionLogRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success(<HabitCompletionLog>[]));
        stubLogHabitCompletionSuccess();

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(() => mockUserRepository.grantGold(-expectedCost)).called(1);
      });

      test('returns Failure when gold is one below cost', () async {
        // Arrange
        final twoDaysAgo = MockableDate.localNow().getStartOfDay().subtract(
          const Duration(days: 2),
        );
        final expectedCost = HabitCompletionCostService.calculateCost(
          twoDaysAgo,
          1,
        );
        final habit = HabitBuilder().build();
        final habitUnit = HabitUnitBuilder().build();
        final dto = HabitCompletionLogDto(
          habit: habit,
          habitUnit: habitUnit,
          quantity: 1,
          logTime: twoDaysAgo,
        );
        final user = AppUserBuilder().withGoldAmount(expectedCost - 1).build();

        when(
          () => mockUserRepository.getCurrentUser(),
        ).thenAnswer((_) async => Success(user));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyLogHabitCompletionNeverCalled();
      });
    });

    group('when gold deduction fails for past completion', () {
      test('returns Failure without creating log', () async {
        // Arrange
        final pastDate = MockableDate.localNow().subtract(
          const Duration(days: 2),
        );
        final habit = HabitBuilder().build();
        final habitUnit = HabitUnitBuilder().build();
        final dto = HabitCompletionLogDto(
          habit: habit,
          habitUnit: habitUnit,
          quantity: 1,
          logTime: pastDate,
        );
        final user = AppUserBuilder().withGoldAmount(500).build();

        when(
          () => mockUserRepository.getCurrentUser(),
        ).thenAnswer((_) async => Success(user));
        when(
          () => mockUserRepository.grantGold(any()),
        ).thenAnswer((_) async => const Failure('gold deduction failed'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyLogHabitCompletionNeverCalled();
      });
    });

    group('when logHabitCompletion fails', () {
      test('returns Failure', () async {
        // Arrange
        final today = MockableDate.localNow();
        final habit = HabitBuilder().build();
        final habitUnit = HabitUnitBuilder().build();
        final dto = HabitCompletionLogDto(
          habit: habit,
          habitUnit: habitUnit,
          quantity: 1,
          logTime: today,
        );

        when(
          () => mockCompletionLogRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success(<HabitCompletionLog>[]));
        stubLogHabitCompletionFailure();

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        final today = MockableDate.localNow();
        final habit = HabitBuilder().build();
        final habitUnit = HabitUnitBuilder().build();
        final dto = HabitCompletionLogDto(
          habit: habit,
          habitUnit: habitUnit,
          quantity: 1,
          logTime: today,
        );

        when(
          () => mockCompletionLogRepository.getSnapshot(),
        ).thenThrow(Exception('Unexpected'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });
  });
}
