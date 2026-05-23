import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope/features/adventure_board/domain/services/daily_quest_service.dart';
import 'package:scope/features/adventure_board/domain/services/squad_generation_service.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quest_tier.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late DailyQuestService service;
  late MockAdventureQuestRepository questRepository;
  late MockAdventureQuestMonsterRepository monsterRepository;
  late MockUserRepository userRepository;
  late MockScheduleQuestNotificationUseCase scheduleNotificationUseCase;
  late MockCancelQuestNotificationUseCase cancelNotificationUseCase;
  late SquadGenerationService squadGenerationService;
  late MockAnalyticsService analyticsService;

  final testDate = DateTime(2026, 2, 28);

  setUpAll(() {
    initTestEnvironment();
    registerFallbackValue(
      const AnalyticsEvent.questAccepted(hasSoldierPhase: false),
    );
  });

  setUp(() {
    MockableDate.setTestNow(testDate);
    questRepository = MockAdventureQuestRepository();
    monsterRepository = MockAdventureQuestMonsterRepository();
    userRepository = MockUserRepository();
    scheduleNotificationUseCase = MockScheduleQuestNotificationUseCase();
    cancelNotificationUseCase = MockCancelQuestNotificationUseCase();
    squadGenerationService = MockSquadGenerationService();
    analyticsService = MockAnalyticsService();
    when(() => analyticsService.logEvent(any())).thenAnswer((_) async {});
    service = DailyQuestService(
      questRepository,
      monsterRepository,
      userRepository,
      squadGenerationService,
      scheduleNotificationUseCase,
      cancelNotificationUseCase,
      analyticsService,
    );

    when(
      () => monsterRepository.deleteByQuestId(any()),
    ).thenAnswer((_) async => const Success(null));

    when(
      () => scheduleNotificationUseCase(any()),
    ).thenAnswer((_) async {});
    when(
      () => cancelNotificationUseCase(any()),
    ).thenAnswer((_) async {});

    when(
      () => squadGenerationService.generateMonstersForQuest(
        questId: any(named: 'questId'),
        avatarLevel: any(named: 'avatarLevel'),
        tier: any(named: 'tier'),
        maxSoldiers: any(named: 'maxSoldiers'),
        avatarClass: any(named: 'avatarClass'),
        random: any(named: 'random'),
      ),
    ).thenAnswer((_) async => const Success(null));
  });

  tearDown(MockableDate.resetTestNow);

  void stubGenerationDependencies({int expAmount = 0}) {
    final testUser = AppUserBuilder()
        .withExpAmount(expAmount)
        .withCreatedAt(testDate)
        .build();

    when(
      () => userRepository.getCurrentUser(),
    ).thenAnswer((_) async => Success(testUser));

    when(
      () => questRepository.create(any()),
    ).thenAnswer(
      (invocation) async =>
          Success(invocation.positionalArguments[0] as AdventureQuest),
    );
  }

  group('DailyQuestService', () {
    group('ensureTodaysQuestsExist', () {
      test("skips generation when today's quests already exist", () async {
        final todaysQuests = [
          AdventureQuestBuilder().withId('q-1').withCreatedAt(testDate).build(),
        ];

        when(
          () => questRepository.getSnapshot(),
        ).thenAnswer((_) async => Success(todaysQuests));

        final result = await service.ensureTodaysQuestsExist();

        expect(result, isA<Success<void>>());
        verifyNever(() => questRepository.create(any()));
        verifyNever(() => questRepository.delete(any()));
      });

      test(
        'soft-deletes old quests and their monsters, then generates new ones',
        () async {
          final yesterdaysQuests = [
            AdventureQuestBuilder()
                .withId('old-1')
                .withCreatedAt(testDate.subtract(const Duration(days: 1)))
                .build(),
          ];

          when(
            () => questRepository.getSnapshot(),
          ).thenAnswer((_) async => Success(yesterdaysQuests));
          when(
            () => questRepository.delete(any()),
          ).thenAnswer((_) async => const Success(1));

          stubGenerationDependencies();

          final result = await service.ensureTodaysQuestsExist();

          expect(result, isA<Success<void>>());
          verify(() => monsterRepository.deleteByQuestId('old-1')).called(1);
          verify(() => questRepository.delete('old-1')).called(1);
          verify(
            () => questRepository.create(any()),
          ).called(initialQuestCount);
        },
      );

      test('generates quests when no quests exist', () async {
        when(
          () => questRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success([]));

        stubGenerationDependencies();

        final result = await service.ensureTodaysQuestsExist();

        expect(result, isA<Success<void>>());
        verify(
          () => questRepository.create(any()),
        ).called(initialQuestCount);
      });

      test('ignores deleted quests when checking existence', () async {
        final deletedTodaysQuests = [
          AdventureQuestBuilder()
              .withId('q-1')
              .withCreatedAt(testDate)
              .deleted()
              .build(),
        ];

        when(
          () => questRepository.getSnapshot(),
        ).thenAnswer((_) async => Success(deletedTodaysQuests));

        stubGenerationDependencies();

        final result = await service.ensureTodaysQuestsExist();

        expect(result, isA<Success<void>>());
        verify(
          () => questRepository.create(any()),
        ).called(initialQuestCount);
      });

      test('returns Failure when snapshot fetch fails', () async {
        when(
          () => questRepository.getSnapshot(),
        ).thenAnswer((_) async => const Failure('DB error'));

        final result = await service.ensureTodaysQuestsExist();

        expect(result, isA<Failure<void>>());
      });
    });

    group('quest generation', () {
      test('generates exactly $initialQuestCount initial quests', () async {
        when(
          () => questRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success([]));

        stubGenerationDependencies();

        await service.ensureTodaysQuestsExist();

        verify(
          () => questRepository.create(any()),
        ).called(initialQuestCount);
      });

      test(
        'initial quests always have a 2-2 tier split',
        () async {
          final capturedQuests = <AdventureQuest>[];

          when(
            () => questRepository.getSnapshot(),
          ).thenAnswer((_) async => const Success([]));

          stubGenerationDependencies();

          when(
            () => questRepository.create(any()),
          ).thenAnswer((invocation) async {
            final quest = invocation.positionalArguments[0] as AdventureQuest;
            capturedQuests.add(quest);
            return Success(quest);
          });

          for (var run = 0; run < 20; run++) {
            capturedQuests.clear();
            when(
              () => questRepository.getSnapshot(),
            ).thenAnswer((_) async => const Success([]));
            await service.ensureTodaysQuestsExist();

            final bossCount = capturedQuests
                .where((q) => q.tier == AdventureQuestTier.bossFightOnly)
                .length;
            final multiPhaseCount = capturedQuests
                .where((q) => q.tier == AdventureQuestTier.multiPhase)
                .length;
            expect(
              bossCount,
              2,
              reason: 'Run $run: expected 2 boss-only but got $bossCount',
            );
            expect(
              multiPhaseCount,
              2,
              reason:
                  'Run $run: expected 2 multi-phase but got $multiPhaseCount',
            );
          }
        },
      );

      test(
        'initial quests have revealAt set to now (immediately visible)',
        () async {
          final capturedQuests = <AdventureQuest>[];

          when(
            () => questRepository.getSnapshot(),
          ).thenAnswer((_) async => const Success([]));

          stubGenerationDependencies();

          when(
            () => questRepository.create(any()),
          ).thenAnswer((invocation) async {
            final quest = invocation.positionalArguments[0] as AdventureQuest;
            capturedQuests.add(quest);
            return Success(quest);
          });

          await service.ensureTodaysQuestsExist();

          final now = MockableDate.utcNow();
          for (final quest in capturedQuests) {
            expect(
              quest.revealAt.difference(now).inSeconds.abs(),
              lessThan(2),
            );
          }
        },
      );

      test('generates duration-based gold rewards', () async {
        final capturedQuests = <AdventureQuest>[];

        when(
          () => questRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success([]));

        stubGenerationDependencies();

        when(
          () => questRepository.create(any()),
        ).thenAnswer((invocation) async {
          final quest = invocation.positionalArguments[0] as AdventureQuest;
          capturedQuests.add(quest);
          return Success(quest);
        });

        await service.ensureTodaysQuestsExist();

        for (final quest in capturedQuests) {
          expect(quest.goldReward, greaterThanOrEqualTo(minGoldReward));

          final maxPossible =
              (quest.timerMinutes *
                      goldPerMinute *
                      multiPhaseTierGoldMultiplier)
                  .ceil();
          expect(quest.goldReward, lessThanOrEqualTo(maxPossible));
        }
      });

      test('defaults to level 1 when user fetch fails', () async {
        when(
          () => questRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success([]));

        when(
          () => userRepository.getCurrentUser(),
        ).thenAnswer((_) async => const Failure('no user'));

        when(
          () => questRepository.create(any()),
        ).thenAnswer(
          (invocation) async =>
              Success(invocation.positionalArguments[0] as AdventureQuest),
        );

        final result = await service.ensureTodaysQuestsExist();

        expect(result, isA<Success<void>>());
        verify(
          () => questRepository.create(any()),
        ).called(initialQuestCount);
      });
    });

    group('generateBonusQuestIfEligible', () {
      test('generates bonus quest when all quests are won', () async {
        final wonQuests = [
          AdventureQuestBuilder()
              .withId('q-1')
              .withCreatedAt(testDate)
              .completed()
              .build(),
          AdventureQuestBuilder()
              .withId('q-2')
              .withCreatedAt(testDate)
              .completed()
              .build(),
          AdventureQuestBuilder()
              .withId('q-3')
              .withCreatedAt(testDate)
              .completed()
              .build(),
        ];

        when(
          () => questRepository.getSnapshot(),
        ).thenAnswer((_) async => Success(wonQuests));

        stubGenerationDependencies();

        final result = await service.generateBonusQuestIfEligible();

        expect(result, isA<Success<void>>());
        verify(() => questRepository.create(any())).called(1);
      });

      test(
        'does not generate bonus quest when not all quests are won',
        () async {
          final quests = [
            AdventureQuestBuilder()
                .withId('q-1')
                .withCreatedAt(testDate)
                .completed()
                .build(),
            AdventureQuestBuilder()
                .withId('q-2')
                .withCreatedAt(testDate)
                .completed()
                .build(),
            AdventureQuestBuilder()
                .withId('q-3')
                .withCreatedAt(testDate)
                .build(),
          ];

          when(
            () => questRepository.getSnapshot(),
          ).thenAnswer((_) async => Success(quests));

          final result = await service.generateBonusQuestIfEligible();

          expect(result, isA<Success<void>>());
          verifyNever(() => questRepository.create(any()));
        },
      );

      test('does not generate bonus quest when a quest is defeated', () async {
        final quests = [
          AdventureQuestBuilder()
              .withId('q-1')
              .withCreatedAt(testDate)
              .completed()
              .build(),
          AdventureQuestBuilder()
              .withId('q-2')
              .withCreatedAt(testDate)
              .completed()
              .build(),
          AdventureQuestBuilder()
              .withId('q-3')
              .withCreatedAt(testDate)
              .defeated()
              .build(),
        ];

        when(
          () => questRepository.getSnapshot(),
        ).thenAnswer((_) async => Success(quests));

        final result = await service.generateBonusQuestIfEligible();

        expect(result, isA<Success<void>>());
        verifyNever(() => questRepository.create(any()));
      });

      test('bonus quest has revealAt in the future', () async {
        final wonQuests = [
          AdventureQuestBuilder()
              .withId('q-1')
              .withCreatedAt(testDate)
              .completed()
              .build(),
          AdventureQuestBuilder()
              .withId('q-2')
              .withCreatedAt(testDate)
              .completed()
              .build(),
          AdventureQuestBuilder()
              .withId('q-3')
              .withCreatedAt(testDate)
              .completed()
              .build(),
        ];

        AdventureQuest? capturedQuest;

        when(
          () => questRepository.getSnapshot(),
        ).thenAnswer((_) async => Success(wonQuests));

        stubGenerationDependencies();

        when(
          () => questRepository.create(any()),
        ).thenAnswer((invocation) async {
          capturedQuest = invocation.positionalArguments[0] as AdventureQuest;
          return Success(capturedQuest!);
        });

        await service.generateBonusQuestIfEligible();

        expect(capturedQuest, isNotNull);
        final now = MockableDate.utcNow();
        expect(capturedQuest!.revealAt.isAfter(now), isTrue);

        final delayMinutes = capturedQuest!.revealAt.difference(now).inMinutes;
        expect(delayMinutes, greaterThanOrEqualTo(bonusQuestDelayMinMinutes));
        expect(delayMinutes, lessThanOrEqualTo(bonusQuestDelayMaxMinutes));
      });

      test('ignores deleted quests when checking eligibility', () async {
        final quests = [
          AdventureQuestBuilder()
              .withId('q-1')
              .withCreatedAt(testDate)
              .completed()
              .build(),
          AdventureQuestBuilder()
              .withId('q-2')
              .withCreatedAt(testDate)
              .completed()
              .build(),
          AdventureQuestBuilder()
              .withId('q-3')
              .withCreatedAt(testDate)
              .completed()
              .build(),
          AdventureQuestBuilder()
              .withId('q-deleted')
              .withCreatedAt(testDate)
              .deleted()
              .build(),
        ];

        when(
          () => questRepository.getSnapshot(),
        ).thenAnswer((_) async => Success(quests));

        stubGenerationDependencies();

        final result = await service.generateBonusQuestIfEligible();

        expect(result, isA<Success<void>>());
        verify(() => questRepository.create(any())).called(1);
      });
    });

    group('activateQuest', () {
      setUp(() {
        when(
          () => userRepository.getCurrentUser(),
        ).thenAnswer(
          (_) async => Success(AppUserBuilder().withExpAmount(0).build()),
        );
      });

      test('sets timerEndTime and avatarLevelAtActivation', () async {
        final quest = AdventureQuestBuilder().withTimerMinutes(15).build();

        when(
          () => questRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success([]));

        when(
          () => questRepository.update(any()),
        ).thenAnswer(
          (invocation) async =>
              Success(invocation.positionalArguments[0] as AdventureQuest),
        );

        final result = await service.activateQuest(quest);

        expect(result, isA<Success<AdventureQuest>>());

        final captured =
            verify(() => questRepository.update(captureAny())).captured.single
                as AdventureQuest;

        expect(captured.timerEndTime, isNotNull);
        expect(captured.avatarLevelAtActivation, 1);
        // TODO(temp): Source uses 5 seconds for testing instead of timerMinutes.
        final expectedEnd = MockableDate.utcNow().add(
          const Duration(seconds: 5),
        );
        expect(
          captured.timerEndTime!.difference(expectedEnd).inSeconds.abs(),
          lessThan(2),
        );
      });

      test('returns Failure when another quest is already active', () async {
        final quest = AdventureQuestBuilder().withTimerMinutes(15).build();

        final activeQuest = AdventureQuestBuilder()
            .withTimerEndTime(
              MockableDate.utcNow().add(const Duration(minutes: 10)),
            )
            .build();

        when(
          () => questRepository.getSnapshot(),
        ).thenAnswer((_) async => Success([activeQuest]));

        final result = await service.activateQuest(quest);

        expect(result, isA<Failure<AdventureQuest>>());
        verifyNever(() => questRepository.update(any()));
      });

      test('schedules notification after successful activation', () async {
        final quest = AdventureQuestBuilder().withTimerMinutes(15).build();

        when(
          () => questRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success([]));

        when(
          () => questRepository.update(any()),
        ).thenAnswer(
          (invocation) async =>
              Success(invocation.positionalArguments[0] as AdventureQuest),
        );

        await service.activateQuest(quest);

        verify(() => scheduleNotificationUseCase(any())).called(1);
      });

      test(
        'does not schedule notification when activation fails',
        () async {
          final quest = AdventureQuestBuilder().withTimerMinutes(15).build();

          final activeQuest = AdventureQuestBuilder()
              .withTimerEndTime(
                MockableDate.utcNow().add(const Duration(minutes: 10)),
              )
              .build();

          when(
            () => questRepository.getSnapshot(),
          ).thenAnswer((_) async => Success([activeQuest]));

          await service.activateQuest(quest);

          verifyNever(() => scheduleNotificationUseCase(any()));
        },
      );
    });

    group('markQuestCompleted', () {
      test('sets isCompleted and isVictory flags on victory', () async {
        final quest = AdventureQuestBuilder()
            .withTimerEndTime(
              MockableDate.utcNow().subtract(const Duration(minutes: 5)),
            )
            .build();

        when(
          () => questRepository.update(any()),
        ).thenAnswer(
          (invocation) async =>
              Success(invocation.positionalArguments[0] as AdventureQuest),
        );

        await service.markQuestCompleted(
          quest: quest,
          isVictory: true,
        );

        final captured =
            verify(() => questRepository.update(captureAny())).captured.single
                as AdventureQuest;

        expect(captured.isCompleted, true);
        expect(captured.isVictory, true);
        expect(captured.isDefeated, false);
      });

      test('marks defeat correctly', () async {
        final quest = AdventureQuestBuilder()
            .withTimerEndTime(
              MockableDate.utcNow().subtract(const Duration(minutes: 5)),
            )
            .build();

        when(
          () => questRepository.update(any()),
        ).thenAnswer(
          (invocation) async =>
              Success(invocation.positionalArguments[0] as AdventureQuest),
        );

        await service.markQuestCompleted(
          quest: quest,
          isVictory: false,
        );

        final captured =
            verify(() => questRepository.update(captureAny())).captured.single
                as AdventureQuest;

        expect(captured.isCompleted, false);
        expect(captured.isVictory, false);
        expect(captured.isDefeated, true);
      });
    });

    group('hasActiveQuest', () {
      test('returns true when a quest has timerEndTime set', () async {
        final activeQuest = AdventureQuestBuilder()
            .withTimerEndTime(
              MockableDate.utcNow().add(const Duration(minutes: 10)),
            )
            .build();

        when(
          () => questRepository.getSnapshot(),
        ).thenAnswer((_) async => Success([activeQuest]));

        final result = await service.hasActiveQuest();

        expect(result, isA<Success<bool>>());
        expect((result as Success<bool>).value, true);
      });

      test('returns false when no quests are active', () async {
        final inactiveQuest = AdventureQuestBuilder().build();

        when(
          () => questRepository.getSnapshot(),
        ).thenAnswer((_) async => Success([inactiveQuest]));

        final result = await service.hasActiveQuest();

        expect(result, isA<Success<bool>>());
        expect((result as Success<bool>).value, false);
      });

      test('returns false when active quest is completed', () async {
        final completedQuest = AdventureQuestBuilder()
            .withTimerEndTime(
              MockableDate.utcNow().subtract(const Duration(minutes: 5)),
            )
            .completed()
            .build();

        when(
          () => questRepository.getSnapshot(),
        ).thenAnswer((_) async => Success([completedQuest]));

        final result = await service.hasActiveQuest();

        expect(result, isA<Success<bool>>());
        expect((result as Success<bool>).value, false);
      });

      test('returns Failure when snapshot fails', () async {
        when(
          () => questRepository.getSnapshot(),
        ).thenAnswer((_) async => const Failure('DB error'));

        final result = await service.hasActiveQuest();

        expect(result, isA<Failure<bool>>());
      });
    });

    group('cancelQuest', () {
      test('cancels notification after successful cancellation', () async {
        final quest = AdventureQuestBuilder()
            .withTimerEndTime(
              MockableDate.utcNow().add(const Duration(minutes: 10)),
            )
            .build();

        when(
          () => questRepository.updateWithNulls(any()),
        ).thenAnswer(
          (invocation) async =>
              Success(invocation.positionalArguments[0] as AdventureQuest),
        );

        await service.cancelQuest(quest);

        verify(() => cancelNotificationUseCase(quest)).called(1);
      });
    });

    group('ensureTodaysQuestsExist - notifications', () {
      test(
        'cancels notification for active old quests before deletion',
        () async {
          final activeOldQuest = AdventureQuestBuilder()
              .withId('old-active')
              .withCreatedAt(testDate.subtract(const Duration(days: 1)))
              .withTimerEndTime(
                MockableDate.utcNow().add(const Duration(minutes: 5)),
              )
              .build();

          when(
            () => questRepository.getSnapshot(),
          ).thenAnswer((_) async => Success([activeOldQuest]));
          when(
            () => questRepository.delete(any()),
          ).thenAnswer((_) async => const Success(1));

          stubGenerationDependencies();

          await service.ensureTodaysQuestsExist();

          verify(() => cancelNotificationUseCase(activeOldQuest)).called(1);
        },
      );

      test(
        'does not cancel notification for inactive old quests',
        () async {
          final inactiveOldQuest = AdventureQuestBuilder()
              .withId('old-inactive')
              .withCreatedAt(testDate.subtract(const Duration(days: 1)))
              .build();

          when(
            () => questRepository.getSnapshot(),
          ).thenAnswer((_) async => Success([inactiveOldQuest]));
          when(
            () => questRepository.delete(any()),
          ).thenAnswer((_) async => const Success(1));

          stubGenerationDependencies();

          await service.ensureTodaysQuestsExist();

          verifyNever(() => cancelNotificationUseCase(any()));
        },
      );
    });

    group('questsStream', () {
      test('delegates to repository getStream', () {
        when(
          () => questRepository.getStream(),
        ).thenReturn(Success(Stream.value([])));

        final result = service.questsStream;

        expect(result, isA<Success<Stream<List<AdventureQuest>>>>());
        verify(() => questRepository.getStream()).called(1);
      });
    });
  });
}
