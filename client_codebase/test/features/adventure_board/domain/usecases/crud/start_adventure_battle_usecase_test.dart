import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest_monster.dart';
import 'package:scope/features/adventure_board/domain/usecases/crud/start_adventure_battle_usecase.dart';
import 'package:scope/features/adventure_board/domain/usecases/dto/start_adventure_battle_dto.dart';
import 'package:scope/features/battle/domain/engine/battle_engine.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_session.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/usecases/dto/soldier_load_result.dart';
import 'package:scope/features/monsters/domain/models/premade_monster.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/builders/adventure_quest_builder.dart';
import '../../../../../helpers/mocks.dart';

void main() {
  late StartAdventureBattleUseCase useCase;
  late MockAdventureQuestRepository mockQuestRepository;
  late MockBattleSetupService mockBattleSetupService;
  late MockBattleLoadingService mockBattleLoadingService;
  late MockAdventureQuestMonsterRepository mockAdventureQuestMonsterRepository;
  late MockPremadeMonsterRepository mockMonsterRepository;
  late MockBattleRealLifeStatsService mockBattleRealLifeStatsService;
  late MockAnalyticsService mockAnalyticsService;

  setUpAll(() {
    registerFallbackValue(FormationPosition.front);
    registerFallbackValue(PremadeMonster.empty(''));
    registerFallbackValue(
      const AnalyticsEvent.battleStarted(
        source: EventBattleSource.quest,
        squadSize: 0,
        avatarLevel: 1,
      ),
    );
  });

  setUp(() {
    mockQuestRepository = MockAdventureQuestRepository();
    mockBattleSetupService = MockBattleSetupService();
    mockBattleLoadingService = MockBattleLoadingService();
    mockAdventureQuestMonsterRepository = MockAdventureQuestMonsterRepository();
    mockMonsterRepository = MockPremadeMonsterRepository();
    mockBattleRealLifeStatsService = MockBattleRealLifeStatsService();
    mockAnalyticsService = MockAnalyticsService();
    when(
      () => mockAnalyticsService.logEvent(any()),
    ).thenAnswer((_) async {});

    useCase = StartAdventureBattleUseCase(
      mockQuestRepository,
      mockBattleSetupService,
      mockBattleLoadingService,
      mockAdventureQuestMonsterRepository,
      mockMonsterRepository,
      mockBattleRealLifeStatsService,
      mockAnalyticsService,
    );

    when(
      () => mockBattleRealLifeStatsService.computeFromCompletionLogs(
        registrationDate: any(named: 'registrationDate'),
        completionLogs: any(named: 'completionLogs'),
      ),
    ).thenReturn(RealLifeStats.empty());

    when(
      () => mockBattleRealLifeStatsService.computeFromRepositories(
        registrationDate: any(named: 'registrationDate'),
      ),
    ).thenAnswer((_) async => RealLifeStats.empty());
  });

  final defaultUser = AppUser(
    id: 'user-1',
    userName: 'Test User',
    isAnonymous: false,
    email: 'test@example.com',
    isDeleted: false,
    goldAmount: 0,
    expAmount: 100,
  );

  PremadeMonster createMonster({
    String id = 'monster-1',
  }) {
    return PremadeMonster(
      id: id,
      name: 'Monster',
      description: 'A monster',
      monsterClass: MonsterClassType.brawler,
      armorWeight: 10,
      strengthWeight: 12,
      intelligenceWeight: 4,
      speedWeight: 6,
      luckWeight: 5,
      vitalityWeight: 8,
      imagePath: 'monster.png',
      isDeleted: false,
    );
  }

  AdventureQuestMonster createQuestMonster({
    String id = 'aqm-1',
    String questId = 'test-quest-id',
    String monsterId = 'monster-1',
    int position = 0,
    double powerScalar = 1.0,
    bool isBoss = false,
  }) {
    return AdventureQuestMonster(
      id: id,
      adventureQuestId: questId,
      premadeMonsterId: monsterId,
      userId: 'user-1',
      level: 1,
      position: position,
      powerScalar: powerScalar,
      isBoss: isBoss,
    );
  }

  BattleUnit createBattleUnit({
    String id = 'unit-1',
    BattleUnitSide side = BattleUnitSide.player,
  }) {
    return BattleUnit(
      id: id,
      name: 'Unit',
      imagePath: '',
      side: side,
      sourceType: side == BattleUnitSide.player
          ? BattleUnitType.soldier
          : BattleUnitType.monster,
      baseStats: const BattleCombatStats(
        armor: 10,
        strength: 15,
        intelligence: 5,
        speed: 8,
        luck: 6,
        vitality: 10,
      ),
      combatSheet: const CombatSheet(
        attackPower: 100,
        magicPower: 50,
        armorRating: 80,
        magicDefenseRating: 25,
        maxHp: 500,
        speedRating: 60,
        critChance: 0.1,
        dodgeChance: 0.05,
      ),
      currentHp: 100,
      maxHp: 100,
      position: FormationPosition.front,
      classAttackConfig: const ClassAttackConfig(),
    );
  }

  void stubUser([AppUser? user]) {
    when(() => mockBattleLoadingService.loadCurrentUser()).thenAnswer(
      (_) async => user ?? defaultUser,
    );
  }

  void stubSoldierLoading({BattleUnit? playerUnit}) {
    when(() => mockBattleLoadingService.loadPlayerSoldiers(any())).thenAnswer(
      (_) async => SoldierLoadResult(
        battleUnits: [playerUnit ?? createBattleUnit()],
        completionLogs: const [],
      ),
    );
  }

  void stubSoldierLoadingFailure() {
    when(() => mockBattleLoadingService.loadPlayerSoldiers(any())).thenAnswer(
      (_) async => null,
    );
  }

  void stubQuestMonsters(List<AdventureQuestMonster> members) {
    when(() => mockAdventureQuestMonsterRepository.getSnapshot()).thenAnswer(
      (_) async => Success(members),
    );
  }

  void stubMonster(PremadeMonster monster) {
    when(() => mockMonsterRepository.getById(monster.id)).thenAnswer(
      (_) async => Success(monster),
    );
  }

  void stubBattleSetupForMonster() {
    when(
      () => mockBattleSetupService.monsterToBattleUnit(
        monster: any(named: 'monster'),
        level: any(named: 'level'),
        powerScalar: any(named: 'powerScalar'),
        isBoss: any(named: 'isBoss'),
        position: any(named: 'position'),
        random: any(named: 'random'),
      ),
    ).thenReturn(createBattleUnit(id: 'enemy', side: BattleUnitSide.enemy));
  }

  void stubCreateEngine() {
    when(
      () => mockBattleSetupService.createEngine(
        playerUnits: any(named: 'playerUnits'),
        enemyUnits: any(named: 'enemyUnits'),
        random: any(named: 'random'),
      ),
    ).thenReturn(
      BattleEngine(
        playerUnits: [],
        enemyUnits: [],
        effectSystem: EffectSystem(),
      ),
    );
  }

  group('failure paths', () {
    test('returns Failure when quest loading fails', () async {
      when(() => mockQuestRepository.getById(any())).thenAnswer(
        (_) async => const Failure('not found'),
      );

      final result = await useCase(
        const StartAdventureBattleDto(questId: 'quest-1'),
      );

      expect(result, isA<Failure<BattleSession>>());
    });

    test('returns Failure when current user is null', () async {
      final quest = AdventureQuestBuilder().build();
      when(() => mockQuestRepository.getById(any())).thenAnswer(
        (_) async => Success(quest),
      );
      when(() => mockBattleLoadingService.loadCurrentUser()).thenAnswer(
        (_) async => null,
      );

      final result = await useCase(
        const StartAdventureBattleDto(questId: 'quest-1'),
      );

      expect(result, isA<Failure<BattleSession>>());
    });

    test('returns Failure when soldier loading fails', () async {
      final quest = AdventureQuestBuilder().withSoldierPhase().build();
      when(() => mockQuestRepository.getById(any())).thenAnswer(
        (_) async => Success(quest),
      );
      stubUser();
      stubSoldierLoadingFailure();

      final result = await useCase(
        const StartAdventureBattleDto(
          questId: 'quest-1',
          soldierIds: ['soldier-1'],
        ),
      );

      expect(result, isA<Failure<BattleSession>>());
    });

    test('returns Failure when quest monster loading fails', () async {
      final quest = AdventureQuestBuilder().build();
      when(() => mockQuestRepository.getById(any())).thenAnswer(
        (_) async => Success(quest),
      );
      stubUser();
      when(() => mockAdventureQuestMonsterRepository.getSnapshot()).thenAnswer(
        (_) async => const Failure('db error'),
      );

      final result = await useCase(
        const StartAdventureBattleDto(questId: 'quest-1'),
      );

      expect(result, isA<Failure<BattleSession>>());
    });

    test('returns Failure when monster loading fails', () async {
      final quest = AdventureQuestBuilder().build();
      when(() => mockQuestRepository.getById(any())).thenAnswer(
        (_) async => Success(quest),
      );
      stubUser();
      stubQuestMonsters([createQuestMonster()]);
      when(() => mockMonsterRepository.getById(any())).thenAnswer(
        (_) async => const Failure('not found'),
      );

      final result = await useCase(
        const StartAdventureBattleDto(questId: 'quest-1'),
      );

      expect(result, isA<Failure<BattleSession>>());
    });
  });

  group('avatar level locking', () {
    test(
      'uses avatarLevelAtActivation instead of current user level',
      () async {
        final quest = AdventureQuestBuilder()
            .withAvatarLevelAtActivation(5)
            .build();
        when(() => mockQuestRepository.getById(any())).thenAnswer(
          (_) async => Success(quest),
        );
        stubUser();

        final regularMonster = createMonster();
        stubQuestMonsters([createQuestMonster()]);
        stubMonster(regularMonster);
        stubBattleSetupForMonster();
        stubCreateEngine();

        final result = await useCase(
          const StartAdventureBattleDto(questId: 'quest-1'),
        );

        expect(result, isA<Success<BattleSession>>());
        final session = (result as Success<BattleSession>).value;
        expect(session.bossLevel, greaterThanOrEqualTo(4));
        expect(session.bossLevel, lessThanOrEqualTo(6));
      },
    );

    test(
      'falls back to current user level when avatarLevelAtActivation is null',
      () async {
        final quest = AdventureQuestBuilder().build();
        when(() => mockQuestRepository.getById(any())).thenAnswer(
          (_) async => Success(quest),
        );
        stubUser();

        final regularMonster = createMonster();
        stubQuestMonsters([createQuestMonster()]);
        stubMonster(regularMonster);
        stubBattleSetupForMonster();
        stubCreateEngine();

        final result = await useCase(
          const StartAdventureBattleDto(questId: 'quest-1'),
        );

        expect(result, isA<Success<BattleSession>>());
        final session = (result as Success<BattleSession>).value;
        expect(session.bossLevel, greaterThanOrEqualTo(1));
        expect(session.bossLevel, lessThanOrEqualTo(3));
      },
    );
  });

  group('success paths', () {
    test('boss-only quest returns session without soldier phase', () async {
      final quest = AdventureQuestBuilder().build();
      when(() => mockQuestRepository.getById(any())).thenAnswer(
        (_) async => Success(quest),
      );
      stubUser();

      final regularMonster = createMonster();
      stubQuestMonsters([createQuestMonster()]);
      stubMonster(regularMonster);
      stubBattleSetupForMonster();
      stubCreateEngine();

      final result = await useCase(
        const StartAdventureBattleDto(questId: 'quest-1'),
      );

      expect(result, isA<Success<BattleSession>>());
      final session = (result as Success<BattleSession>).value;
      expect(session.hasSoldierPhase, isFalse);
      expect(session.adventureQuest, quest);
    });

    test('multi-phase quest loads soldiers and enemies', () async {
      final quest = AdventureQuestBuilder().withSoldierPhase().build();
      when(() => mockQuestRepository.getById(any())).thenAnswer(
        (_) async => Success(quest),
      );
      stubUser();
      stubSoldierLoading();

      final regularMonster = createMonster();
      stubQuestMonsters([createQuestMonster()]);
      stubMonster(regularMonster);
      stubBattleSetupForMonster();
      stubCreateEngine();

      final result = await useCase(
        const StartAdventureBattleDto(
          questId: 'quest-1',
          soldierIds: ['soldier-1'],
        ),
      );

      expect(result, isA<Success<BattleSession>>());
      final session = (result as Success<BattleSession>).value;
      expect(session.hasSoldierPhase, isTrue);
      expect(session.playerUnits, hasLength(1));

      verify(
        () => mockBattleLoadingService.loadPlayerSoldiers(['soldier-1']),
      ).called(1);
    });

    test('separates boss from regular enemies in squad', () async {
      final quest = AdventureQuestBuilder().build();
      when(() => mockQuestRepository.getById(any())).thenAnswer(
        (_) async => Success(quest),
      );
      stubUser();

      final regularMonster = createMonster(id: 'regular-1');
      final bossMonster = createMonster(id: 'boss-1');
      stubQuestMonsters([
        createQuestMonster(monsterId: 'regular-1'),
        createQuestMonster(
          id: 'aqm-2',
          monsterId: 'boss-1',
          position: 1,
          powerScalar: 1.5,
          isBoss: true,
        ),
      ]);
      stubMonster(regularMonster);
      stubMonster(bossMonster);
      stubBattleSetupForMonster();
      stubCreateEngine();

      final result = await useCase(
        const StartAdventureBattleDto(questId: 'quest-1'),
      );

      expect(result, isA<Success<BattleSession>>());
      final session = (result as Success<BattleSession>).value;
      expect(session.bossMonster, isNotNull);
      expect(session.bossMonster!.id, 'boss-1');
      expect(session.bossPowerScalar, 1.5);
    });
  });
}
