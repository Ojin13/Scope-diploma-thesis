import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/adventure_board/domain/usecases/crud/complete_adventure_quest_usecase.dart';
import 'package:scope/features/adventure_board/domain/usecases/dto/complete_adventure_quest_dto.dart';
import 'package:scope/features/battle/domain/models/battle_rewards.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late CompleteAdventureQuestUseCase useCase;
  late MockDailyQuestService dailyQuestService;
  late MockUserRepository userRepository;
  late MockItemGenerationService itemGenerationService;
  late MockItemInstanceRepository itemInstanceRepository;
  late MockInventoryRepository inventoryRepository;
  late MockCompleteChecklistItemUseCase completeChecklistItemUseCase;
  late MockUserEventQueuer mockUserEventQueuer;
  late MockAnalyticsService mockAnalyticsService;

  final testDate = DateTime(2026, 2, 28);

  setUpAll(() {
    initTestEnvironment();
    registerFallbackValue(
      const AnalyticsEvent.battleCompleted(
        source: EventBattleSource.quest,
        result: EventBattleResult.victory,
        itemDropped: false,
      ),
    );
  });

  setUp(() {
    MockableDate.setTestNow(testDate);
    dailyQuestService = MockDailyQuestService();
    userRepository = MockUserRepository();
    itemGenerationService = MockItemGenerationService();
    itemInstanceRepository = MockItemInstanceRepository();
    inventoryRepository = MockInventoryRepository();
    completeChecklistItemUseCase = MockCompleteChecklistItemUseCase();
    mockUserEventQueuer = MockUserEventQueuer();
    mockAnalyticsService = MockAnalyticsService();
    when(
      () => mockAnalyticsService.logEvent(any()),
    ).thenAnswer((_) async {});

    when(() => completeChecklistItemUseCase(any())).thenAnswer(
      (_) async => const Success(null),
    );

    when(
      () => dailyQuestService.generateBonusQuestIfEligible(),
    ).thenAnswer((_) async => const Success(null));

    when(
      () => mockUserEventQueuer.queueGrantRewardEvent(
        goldAmount: any(named: 'goldAmount'),
        expAmount: any(named: 'expAmount'),
        reason: any(named: 'reason'),
        idempotencyKey: any(named: 'idempotencyKey'),
      ),
    ).thenAnswer((_) async {});

    useCase = CompleteAdventureQuestUseCase(
      dailyQuestService,
      userRepository,
      itemGenerationService,
      itemInstanceRepository,
      inventoryRepository,
      completeChecklistItemUseCase,
      mockUserEventQueuer,
      mockAnalyticsService,
    );
  });

  tearDown(MockableDate.resetTestNow);

  group('CompleteAdventureQuestUseCase', () {
    group('on victory', () {
      test('marks quest completed and grants gold', () async {
        final quest = AdventureQuestBuilder()
            .withGoldReward(30)
            .withTimerEndTime(
              MockableDate.utcNow().subtract(const Duration(minutes: 5)),
            )
            .build();

        final dto = CompleteAdventureQuestDto(
          quest: quest,
          isVictory: true,
        );

        when(
          () => dailyQuestService.markQuestCompleted(
            quest: any(named: 'quest'),
            isVictory: any(named: 'isVictory'),
          ),
        ).thenAnswer((_) async => Success(quest.copyWith(isCompleted: true)));

        when(
          () => userRepository.grantGold(any()),
        ).thenAnswer(
          (_) async => Success(AppUserBuilder().withGoldAmount(130).build()),
        );

        when(
          () => userRepository.getCurrentUser(),
        ).thenAnswer(
          (_) async => Success(AppUserBuilder().build()),
        );

        when(
          () => itemGenerationService.generate(
            template: any(named: 'template'),
            level: any(named: 'level'),
            rarity: any(named: 'rarity'),
          ),
        ).thenReturn(ItemInstance.empty('test-item-id'));

        when(
          () => itemInstanceRepository.create(any()),
        ).thenAnswer(
          (invocation) async =>
              Success(invocation.positionalArguments[0] as ItemInstance),
        );
        when(
          () => inventoryRepository.create(any()),
        ).thenAnswer(
          (invocation) async =>
              Success(invocation.positionalArguments[0] as InventoryEntry),
        );

        final result = await useCase.call(dto);

        expect(result, isA<Success<BattleRewards>>());
        final rewards = (result as Success<BattleRewards>).value;
        expect(rewards.goldEarned, 30);

        verify(
          () => dailyQuestService.markQuestCompleted(
            quest: quest,
            isVictory: true,
          ),
        ).called(1);
        verify(() => userRepository.grantGold(30)).called(1);
      });

      test('returns Failure when marking quest fails', () async {
        final quest = AdventureQuestBuilder()
            .withGoldReward(20)
            .withTimerEndTime(
              MockableDate.utcNow().subtract(const Duration(minutes: 5)),
            )
            .build();

        final dto = CompleteAdventureQuestDto(
          quest: quest,
          isVictory: true,
        );

        when(
          () => dailyQuestService.markQuestCompleted(
            quest: any(named: 'quest'),
            isVictory: any(named: 'isVictory'),
          ),
        ).thenAnswer((_) async => const Failure('DB error'));

        final result = await useCase.call(dto);

        expect(result, isA<Failure<BattleRewards>>());
        verifyNever(() => userRepository.grantGold(any()));
      });

      test('returns Failure when granting gold fails', () async {
        final quest = AdventureQuestBuilder()
            .withGoldReward(25)
            .withTimerEndTime(
              MockableDate.utcNow().subtract(const Duration(minutes: 5)),
            )
            .build();

        final dto = CompleteAdventureQuestDto(
          quest: quest,
          isVictory: true,
        );

        when(
          () => dailyQuestService.markQuestCompleted(
            quest: any(named: 'quest'),
            isVictory: any(named: 'isVictory'),
          ),
        ).thenAnswer((_) async => Success(quest.copyWith(isCompleted: true)));

        when(
          () => userRepository.grantGold(any()),
        ).thenAnswer((_) async => const Failure('Gold error'));

        final result = await useCase.call(dto);

        expect(result, isA<Failure<BattleRewards>>());
      });
    });

    group('on defeat', () {
      test('marks quest as defeated and returns zero rewards', () async {
        final quest = AdventureQuestBuilder()
            .withGoldReward(30)
            .withTimerEndTime(
              MockableDate.utcNow().subtract(const Duration(minutes: 5)),
            )
            .build();

        final dto = CompleteAdventureQuestDto(
          quest: quest,
          isVictory: false,
        );

        when(
          () => dailyQuestService.markQuestCompleted(
            quest: any(named: 'quest'),
            isVictory: any(named: 'isVictory'),
          ),
        ).thenAnswer(
          (_) async => Success(quest.copyWith(isDefeated: true)),
        );

        final result = await useCase.call(dto);

        expect(result, isA<Success<BattleRewards>>());
        final rewards = (result as Success<BattleRewards>).value;
        expect(rewards.goldEarned, 0);
        expect(rewards.droppedItem, isNull);

        verify(
          () => dailyQuestService.markQuestCompleted(
            quest: quest,
            isVictory: false,
          ),
        ).called(1);
        verifyNever(() => userRepository.grantGold(any()));
      });
    });

    group('item drop chance (level-based decay)', () {
      test('level 1 has 100% drop chance', () {
        expect(itemDropChance(1), closeTo(1.00, 0.001));
      });

      test('level 5 has ~73% drop chance', () {
        expect(itemDropChance(5), closeTo(0.7332, 0.001));
      });

      test('level 8 has ~53% drop chance', () {
        expect(itemDropChance(8), closeTo(0.5331, 0.001));
      });

      test('level 12 reaches 30% floor', () {
        expect(itemDropChance(12), closeTo(0.30, 0.01));
      });

      test('level 15 stays at 30% floor', () {
        expect(itemDropChance(15), closeTo(0.30, 0.01));
      });
    });

    group('item rarity constants', () {
      test('rarity chances sum to ~1.0', () {
        expect(
          commonRarityChance +
              rareRarityChance +
              epicRarityChance +
              legendaryRarityChance,
          closeTo(1.0, 0.001),
        );
      });

      test('common is 60%', () {
        expect(commonRarityChance, 0.60);
      });

      test('rare is 25%', () {
        expect(rareRarityChance, 0.25);
      });

      test('epic is 10%', () {
        expect(epicRarityChance, 0.10);
      });

      test('legendary is 5%', () {
        expect(legendaryRarityChance, 0.05);
      });
    });
  });
}
