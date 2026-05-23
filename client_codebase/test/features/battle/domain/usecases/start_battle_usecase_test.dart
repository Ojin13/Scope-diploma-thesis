import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/battle/domain/engine/battle_engine.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/usecases/crud/start_battle_usecase.dart';
import 'package:scope/features/battle/domain/usecases/dto/soldier_load_result.dart';
import 'package:scope/features/battle/domain/usecases/dto/start_battle_dto.dart';
import 'package:scope/features/monsters/domain/models/premade_dungeon.dart';
import 'package:scope/features/monsters/domain/models/premade_dungeon_encounter.dart';
import 'package:scope/features/monsters/domain/models/premade_dungeon_monster.dart';
import 'package:scope/features/monsters/domain/models/premade_monster.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/mocks.dart';

void main() {
  late StartBattleUseCase useCase;
  late MockBattleSetupService mockBattleSetupService;
  late MockBattleLoadingService mockBattleLoadingService;
  late MockPremadeDungeonEncounterRepository mockDungeonEncounterRepository;
  late MockPremadeDungeonMonsterRepository mockDungeonMonsterRepository;
  late MockPremadeMonsterRepository mockMonsterRepository;
  late MockPremadeDungeonRepository mockDungeonRepository;
  late MockBattleRealLifeStatsService mockBattleRealLifeStatsService;
  late MockAnalyticsService mockAnalyticsService;

  setUpAll(() {
    registerFallbackValue(FormationPosition.front);
    registerFallbackValue(
      PremadeMonster(
        id: '',
        name: '',
        description: '',
        monsterClass: MonsterClassType.brawler,
        armorWeight: 0,
        strengthWeight: 0,
        intelligenceWeight: 0,
        speedWeight: 0,
        luckWeight: 0,
        vitalityWeight: 0,
        imagePath: '',
        isDeleted: false,
      ),
    );
    registerFallbackValue(
      const AnalyticsEvent.battleStarted(
        source: EventBattleSource.dungeon,
        squadSize: 0,
        avatarLevel: 1,
      ),
    );
  });

  setUp(() {
    mockBattleSetupService = MockBattleSetupService();
    mockBattleLoadingService = MockBattleLoadingService();
    mockDungeonEncounterRepository = MockPremadeDungeonEncounterRepository();
    mockDungeonMonsterRepository = MockPremadeDungeonMonsterRepository();
    mockMonsterRepository = MockPremadeMonsterRepository();
    mockDungeonRepository = MockPremadeDungeonRepository();
    mockBattleRealLifeStatsService = MockBattleRealLifeStatsService();
    mockAnalyticsService = MockAnalyticsService();
    when(
      () => mockAnalyticsService.logEvent(any()),
    ).thenAnswer((_) async {});

    useCase = StartBattleUseCase(
      mockBattleSetupService,
      mockBattleLoadingService,
      mockDungeonEncounterRepository,
      mockDungeonMonsterRepository,
      mockMonsterRepository,
      mockDungeonRepository,
      mockBattleRealLifeStatsService,
      mockAnalyticsService,
    );

    when(() => mockDungeonRepository.getById(any())).thenAnswer(
      (_) async => Success(
        PremadeDungeon(
          id: 'dungeon-1',
          name: 'Test Dungeon',
          description: '',
          isDeleted: false,
        ),
      ),
    );

    when(
      () => mockBattleLoadingService.loadCurrentUser(),
    ).thenAnswer(
      (_) async => AppUser(
        id: 'test-user-id',
        userName: 'Test User',
        isAnonymous: false,
        email: 'test@example.com',
        isDeleted: false,
        goldAmount: 0,
        expAmount: 0,
      ),
    );

    when(
      () => mockBattleRealLifeStatsService.computeFromCompletionLogs(
        registrationDate: any(named: 'registrationDate'),
        completionLogs: any(named: 'completionLogs'),
      ),
    ).thenReturn(
      RealLifeStats(
        strength: 50,
        intelligence: 50,
        social: 50,
        vitality: 50,
        clarity: 50,
        charisma: 50,
        willpower: 50,
      ),
    );
  });

  PremadeMonster createMonster({
    String id = 'monster-1',
    MonsterClassType monsterClass = MonsterClassType.brawler,
  }) {
    return PremadeMonster(
      id: id,
      name: 'Test Monster',
      description: 'A test monster',
      monsterClass: monsterClass,
      armorWeight: 10,
      strengthWeight: 12,
      intelligenceWeight: 4,
      speedWeight: 6,
      luckWeight: 5,
      vitalityWeight: 8,
      imagePath: 'lib/app/assets/images/monsters/monster_test.png',
      isDeleted: false,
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

  PremadeDungeonEncounter createDungeonEncounter({
    String id = 'encounter-1',
    String dungeonId = 'dungeon-1',
    int sortOrder = 0,
  }) {
    return PremadeDungeonEncounter(
      id: id,
      premadeDungeonId: dungeonId,
      sortOrder: sortOrder,
    );
  }

  PremadeDungeonMonster createDungeonMonster({
    String id = 'dm-1',
    String encounterId = 'encounter-1',
    String monsterId = 'monster-1',
    int level = 1,
    int position = 0,
    bool isBoss = false,
  }) {
    return PremadeDungeonMonster(
      id: id,
      premadeDungeonEncounterId: encounterId,
      premadeMonsterId: monsterId,
      level: level,
      position: position,
      isBoss: isBoss,
    );
  }

  void stubSoldierLoading(BattleUnit playerUnit) {
    when(
      () => mockBattleLoadingService.loadPlayerSoldiers(any()),
    ).thenAnswer(
      (_) async => SoldierLoadResult(
        battleUnits: [playerUnit],
        completionLogs: const [],
      ),
    );
  }

  void stubSquadAndEngine({
    required BattleUnit playerUnit,
    required BattleUnit enemyUnit,
    List<PremadeDungeonEncounter>? dungeonEncounters,
    List<PremadeDungeonMonster>? dungeonMonsters,
    PremadeMonster? monster,
  }) {
    when(
      () => mockDungeonEncounterRepository.getByDungeonId(any()),
    ).thenAnswer(
      (_) async => Success(dungeonEncounters ?? [createDungeonEncounter()]),
    );

    when(
      () => mockDungeonMonsterRepository.getByEncounterId(any()),
    ).thenAnswer(
      (_) async => Success(dungeonMonsters ?? [createDungeonMonster()]),
    );

    if (monster != null) {
      when(
        () => mockMonsterRepository.getById(monster.id),
      ).thenAnswer((_) async => Success(monster));
    }

    when(
      () => mockBattleSetupService.monsterToBattleUnit(
        monster: any(named: 'monster'),
        level: any(named: 'level'),
        position: any(named: 'position'),
        powerScalar: any(named: 'powerScalar'),
        isBoss: any(named: 'isBoss'),
        random: any(named: 'random'),
      ),
    ).thenReturn(enemyUnit);

    when(
      () => mockBattleSetupService.createEngine(
        playerUnits: any(named: 'playerUnits'),
        enemyUnits: any(named: 'enemyUnits'),
        random: any(named: 'random'),
      ),
    ).thenReturn(
      BattleEngine(
        playerUnits: [playerUnit],
        enemyUnits: [enemyUnit],
        effectSystem: EffectSystem(),
      ),
    );
  }

  group('success path', () {
    test('creates BattleSession with loaded data', () async {
      final playerUnit = createBattleUnit();
      final enemyUnit = createBattleUnit(
        id: 'enemy-1',
        side: BattleUnitSide.enemy,
      );
      stubSoldierLoading(playerUnit);
      stubSquadAndEngine(
        playerUnit: playerUnit,
        enemyUnit: enemyUnit,
        monster: createMonster(),
      );

      final result = await useCase.call(
        const StartBattleDto(
          dungeonId: 'dungeon-1',
          squadIndex: 0,
          soldierIds: ['soldier-1'],
        ),
      );

      expect(result, isA<Success<BattleSession>>());
      switch (result) {
        case Success(value: final session):
          expect(session.currentUser.id, 'test-user-id');
          expect(session.hasBossPhase, isFalse);
        case Failure():
          fail('Expected Success but got Failure');
      }
    });

    test('separates boss from regular monsters in squad', () async {
      final playerUnit = createBattleUnit();
      final enemyUnit = createBattleUnit(
        id: 'enemy-1',
        side: BattleUnitSide.enemy,
      );
      stubSoldierLoading(playerUnit);

      final regularMonster = createMonster(id: 'regular-1');
      final bossMonster = createMonster(id: 'boss-1');

      when(
        () => mockDungeonEncounterRepository.getByDungeonId(any()),
      ).thenAnswer(
        (_) async => Success([createDungeonEncounter()]),
      );

      when(
        () => mockDungeonMonsterRepository.getByEncounterId(any()),
      ).thenAnswer(
        (_) async => Success([
          createDungeonMonster(monsterId: 'regular-1'),
          createDungeonMonster(
            id: 'dm-2',
            monsterId: 'boss-1',
            position: 1,
            isBoss: true,
          ),
        ]),
      );

      when(
        () => mockMonsterRepository.getById('regular-1'),
      ).thenAnswer((_) async => Success(regularMonster));
      when(
        () => mockMonsterRepository.getById('boss-1'),
      ).thenAnswer((_) async => Success(bossMonster));

      when(
        () => mockBattleSetupService.monsterToBattleUnit(
          monster: any(named: 'monster'),
          level: any(named: 'level'),
          position: any(named: 'position'),
          powerScalar: any(named: 'powerScalar'),
          isBoss: any(named: 'isBoss'),
          random: any(named: 'random'),
        ),
      ).thenReturn(enemyUnit);

      when(
        () => mockBattleSetupService.createEngine(
          playerUnits: any(named: 'playerUnits'),
          enemyUnits: any(named: 'enemyUnits'),
          random: any(named: 'random'),
        ),
      ).thenReturn(
        BattleEngine(
          playerUnits: [playerUnit],
          enemyUnits: [enemyUnit],
          effectSystem: EffectSystem(),
        ),
      );

      final result = await useCase.call(
        const StartBattleDto(
          dungeonId: 'dungeon-1',
          squadIndex: 0,
          soldierIds: ['soldier-1'],
        ),
      );

      switch (result) {
        case Success(value: final session):
          expect(session.hasBossPhase, isTrue);
          expect(session.bossMonster, bossMonster);
          expect(session.bossLevel, 1);
        case Failure():
          fail('Expected Success but got Failure');
      }
    });
  });

  group('failure paths', () {
    test('returns Failure when current user cannot be loaded', () async {
      when(
        () => mockBattleLoadingService.loadCurrentUser(),
      ).thenAnswer((_) async => null);

      final result = await useCase.call(
        const StartBattleDto(
          dungeonId: 'dungeon-1',
          squadIndex: 0,
          soldierIds: ['soldier-1'],
        ),
      );

      expect(result, isA<Failure<BattleSession>>());
    });

    test('returns Failure when soldier loading fails', () async {
      when(
        () => mockBattleLoadingService.loadPlayerSoldiers(any()),
      ).thenAnswer((_) async => null);

      final result = await useCase.call(
        const StartBattleDto(
          dungeonId: 'dungeon-1',
          squadIndex: 0,
          soldierIds: ['soldier-1'],
        ),
      );

      expect(result, isA<Failure<BattleSession>>());
    });

    test('returns Failure when dungeon squad members fail to load', () async {
      final playerUnit = createBattleUnit();
      stubSoldierLoading(playerUnit);

      when(
        () => mockDungeonEncounterRepository.getByDungeonId(any()),
      ).thenAnswer((_) async => const Failure('DB error'));

      final result = await useCase.call(
        const StartBattleDto(
          dungeonId: 'dungeon-1',
          squadIndex: 0,
          soldierIds: ['soldier-1'],
        ),
      );

      expect(result, isA<Failure<BattleSession>>());
    });

    test('returns Failure when squad index is out of range', () async {
      final playerUnit = createBattleUnit();
      stubSoldierLoading(playerUnit);

      when(
        () => mockDungeonEncounterRepository.getByDungeonId(any()),
      ).thenAnswer(
        (_) async => Success([createDungeonEncounter()]),
      );

      final result = await useCase.call(
        const StartBattleDto(
          dungeonId: 'dungeon-1',
          squadIndex: 5,
          soldierIds: ['soldier-1'],
        ),
      );

      expect(result, isA<Failure<BattleSession>>());
    });

    test('returns Failure when monster load fails', () async {
      final playerUnit = createBattleUnit();
      stubSoldierLoading(playerUnit);

      when(
        () => mockDungeonEncounterRepository.getByDungeonId(any()),
      ).thenAnswer(
        (_) async => Success([createDungeonEncounter()]),
      );

      when(
        () => mockDungeonMonsterRepository.getByEncounterId(any()),
      ).thenAnswer(
        (_) async => Success([createDungeonMonster()]),
      );

      when(
        () => mockMonsterRepository.getById('monster-1'),
      ).thenAnswer((_) async => const Failure('Monster not found'));

      final result = await useCase.call(
        const StartBattleDto(
          dungeonId: 'dungeon-1',
          squadIndex: 0,
          soldierIds: ['soldier-1'],
        ),
      );

      expect(result, isA<Failure<BattleSession>>());
    });
  });
}
