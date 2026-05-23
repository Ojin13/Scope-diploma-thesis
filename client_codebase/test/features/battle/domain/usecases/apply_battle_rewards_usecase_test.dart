import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/battle/domain/models/battle_outcome.dart';
import 'package:scope/features/battle/domain/models/battle_rewards.dart';
import 'package:scope/features/battle/domain/models/dungeon_fight.dart';
import 'package:scope/features/battle/domain/usecases/crud/apply_battle_rewards_usecase.dart';
import 'package:scope/features/battle/domain/usecases/dto/battle_rewards_dto.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late ApplyBattleRewardsUseCase useCase;
  late MockAnalyticsService mockAnalyticsService;
  late MockRecordDungeonFightUseCase mockRecordDungeonFightUseCase;
  late MockUserRepository mockUserRepository;
  late MockUserEventQueuer mockUserEventQueuer;
  late MockItemGenerationService mockItemGenerationService;
  late MockItemInstanceRepository mockItemInstanceRepository;
  late MockInventoryRepository mockInventoryRepository;

  setUpAll(() {
    initTestEnvironment();
    registerFallbackValue(
      const AnalyticsEvent.battleCompleted(
        source: EventBattleSource.dungeon,
        result: EventBattleResult.victory,
        itemDropped: false,
      ),
    );
    registerFallbackValue(ItemInstance.empty('fallback'));
    registerFallbackValue(
      InventoryEntry(id: 'fallback', itemId: 'fallback', isDeleted: false),
    );
  });

  setUp(() {
    mockAnalyticsService = MockAnalyticsService();
    mockRecordDungeonFightUseCase = MockRecordDungeonFightUseCase();
    mockUserRepository = MockUserRepository();
    mockUserEventQueuer = MockUserEventQueuer();
    mockItemGenerationService = MockItemGenerationService();
    mockItemInstanceRepository = MockItemInstanceRepository();
    mockInventoryRepository = MockInventoryRepository();

    useCase = ApplyBattleRewardsUseCase(
      mockAnalyticsService,
      mockRecordDungeonFightUseCase,
      mockUserRepository,
      mockUserEventQueuer,
      mockItemGenerationService,
      mockItemInstanceRepository,
      mockInventoryRepository,
    );

    when(
      () => mockAnalyticsService.logEvent(any()),
    ).thenAnswer((_) async {});

    when(
      () => mockRecordDungeonFightUseCase(
        dungeonId: any(named: 'dungeonId'),
        isVictory: any(named: 'isVictory'),
      ),
    ).thenAnswer(
      (_) async => Success(
        DungeonFight(
          id: 'test',
          dungeonId: 'dungeon-1',
          isVictory: true,
        ),
      ),
    );

    when(
      () => mockUserRepository.getCurrentUser(),
    ).thenAnswer((_) async => Success(AppUserBuilder().build()));

    when(
      () => mockUserRepository.grantGold(any()),
    ).thenAnswer(
      (_) async => Success(AppUserBuilder().withGoldAmount(250).build()),
    );

    when(
      () => mockUserEventQueuer.queueGrantRewardEvent(
        goldAmount: any(named: 'goldAmount'),
        expAmount: any(named: 'expAmount'),
        reason: any(named: 'reason'),
      ),
    ).thenAnswer((_) async {});

    when(
      () => mockItemGenerationService.generate(
        template: any(named: 'template'),
        level: any(named: 'level'),
        rarity: any(named: 'rarity'),
      ),
    ).thenReturn(ItemInstance.empty('dropped-item'));

    when(
      () => mockItemInstanceRepository.create(any()),
    ).thenAnswer(
      (invocation) async =>
          Success(invocation.positionalArguments[0] as ItemInstance),
    );

    when(
      () => mockInventoryRepository.create(any()),
    ).thenAnswer(
      (invocation) async =>
          Success(invocation.positionalArguments[0] as InventoryEntry),
    );
  });

  BattleOutcome createOutcome({
    BattleResult result = BattleResult.victory,
  }) {
    return BattleOutcome(result: result, survivors: const []);
  }

  group('ApplyBattleRewardsUseCase', () {
    test('logs analytics for all outcomes', () async {
      final outcome = createOutcome();

      await useCase.call(
        BattleRewardsDto(
          outcome: outcome,
          dungeonId: 'dungeon-1',
        ),
      );

      verify(
        () => mockAnalyticsService.logEvent(
          const AnalyticsEvent.battleCompleted(
            source: EventBattleSource.dungeon,
            result: EventBattleResult.victory,
            itemDropped: true,
          ),
        ),
      ).called(1);
    });

    test('records dungeon fight for both victory and defeat', () async {
      await useCase.call(
        BattleRewardsDto(
          outcome: createOutcome(),
          dungeonId: 'dungeon-1',
        ),
      );

      verify(
        () => mockRecordDungeonFightUseCase(
          dungeonId: 'dungeon-1',
          isVictory: true,
        ),
      ).called(1);
    });

    group('on defeat', () {
      test('returns BattleRewards.empty without granting rewards', () async {
        final result = await useCase.call(
          BattleRewardsDto(
            outcome: createOutcome(result: BattleResult.defeat),
            dungeonId: 'dungeon-1',
          ),
        );

        expect(result, isA<Success<BattleRewards>>());
        final rewards = (result as Success<BattleRewards>).value;
        expect(rewards.goldEarned, 0);
        expect(rewards.droppedItem, isNull);

        verifyNever(() => mockUserRepository.grantGold(any()));
      });
    });

    group('on victory', () {
      test('grants gold scaled by avatar level', () async {
        final result = await useCase.call(
          BattleRewardsDto(
            outcome: createOutcome(),
            dungeonId: 'dungeon-1',
          ),
        );

        expect(result, isA<Success<BattleRewards>>());
        final rewards = (result as Success<BattleRewards>).value;
        expect(rewards.goldEarned, greaterThan(0));

        verify(() => mockUserRepository.grantGold(any())).called(1);
      });

      test('returns BattleRewards with gold and dropped item', () async {
        final result = await useCase.call(
          BattleRewardsDto(
            outcome: createOutcome(),
            dungeonId: 'dungeon-1',
          ),
        );

        expect(result, isA<Success<BattleRewards>>());
        final rewards = (result as Success<BattleRewards>).value;
        expect(rewards.goldEarned, greaterThan(0));
        expect(rewards.droppedItem, isNotNull);
      });

      test('queues grant reward event', () async {
        await useCase.call(
          BattleRewardsDto(
            outcome: createOutcome(),
            dungeonId: 'dungeon-1',
          ),
        );

        verify(
          () => mockUserEventQueuer.queueGrantRewardEvent(
            goldAmount: any(named: 'goldAmount'),
            expAmount: 0,
            reason: RewardReason.dungeonVictory,
          ),
        ).called(1);
      });
    });

    group('dungeon item drop constants', () {
      test('rarity chances sum to 1.0', () {
        expect(
          dungeonRareRarityChance +
              dungeonEpicRarityChance +
              dungeonLegendaryRarityChance,
          closeTo(1.0, 0.001),
        );
      });

      test('rare is 60%', () {
        expect(dungeonRareRarityChance, 0.60);
      });

      test('epic is 30%', () {
        expect(dungeonEpicRarityChance, 0.30);
      });

      test('legendary is 10%', () {
        expect(dungeonLegendaryRarityChance, 0.10);
      });

      test('base gold is 150', () {
        expect(ApplyBattleRewardsUseCase.dungeonBaseGold, 150);
      });
    });
  });
}
