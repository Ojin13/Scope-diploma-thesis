import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope/features/battle/domain/engine/battle_engine.dart';
import 'package:scope/features/battle/domain/engine/damage_calculator.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/engine/monster_ai.dart';
import 'package:scope/features/battle/domain/engine/soldier_ai.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_outcome.dart';
import 'package:scope/features/battle/domain/models/battle_rewards.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/battle/domain/services/battle_facade.dart';
import 'package:scope/features/battle/domain/usecases/crud/start_battle_usecase.dart';
import 'package:scope/features/battle/domain/usecases/crud/start_boss_phase_usecase.dart';
import 'package:scope/features/battle/domain/usecases/dto/battle_rewards_dto.dart';
import 'package:scope/features/battle/domain/usecases/dto/boss_phase_dto.dart';
import 'package:scope/features/battle/domain/usecases/dto/start_battle_dto.dart';
import 'package:scope/features/battle/presentation/pages/battle_page/bloc/battle_bloc.dart';
import 'package:scope/features/monsters/domain/models/premade_monster.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../../helpers/mocks.dart';
import '../../../../helpers/basic_attack_test_helper.dart';

void main() {
  late BattleBloc bloc;
  late MockStartBattleUseCase mockStartBattleUseCase;
  late MockApplyBattleRewardsUseCase mockApplyBattleRewardsUseCase;
  late MockStartAdventureBattleUseCase mockStartAdventureBattleUseCase;
  late MockCompleteAdventureQuestUseCase mockCompleteAdventureQuestUseCase;
  late MockStartBossPhaseUseCase mockStartBossPhaseUseCase;
  late MockSnackBarService mockSnackBarService;
  late MockAchievementCheckService mockAchievementCheckService;

  setUpAll(() {
    registerFallbackValue(
      const StartBattleDto(
        dungeonId: '',
        squadIndex: 0,
        soldierIds: [],
      ),
    );
    registerFallbackValue(
      const BattleRewardsDto(
        outcome: BattleOutcome(
          result: BattleResult.victory,
          survivors: [],
        ),
        dungeonId: '',
      ),
    );
    registerFallbackValue(FormationPosition.front);
    registerFallbackValue(
      const AchievementTrigger.battleCompleted(
        isVictory: true,
        events: [],
        initialPlayerUnitCount: 0,
        hasBossPhase: false,
      ),
    );
    registerFallbackValue(
      BossPhaseDto(
        engine: BattleEngine(
          playerUnits: [],
          enemyUnits: [],
          effectSystem: EffectSystem(),
        ),
        bossMonster: PremadeMonster.empty(''),
        bossLevel: 1,
        currentUser: AppUser.empty(''),
      ),
    );
    registerFallbackValue(SnackBarType.error);
    registerFallbackValue(PremadeMonster.empty(''));
    registerFallbackValue(AppUser.empty(''));
  });

  setUp(() {
    mockStartBattleUseCase = MockStartBattleUseCase();
    mockApplyBattleRewardsUseCase = MockApplyBattleRewardsUseCase();
    mockStartAdventureBattleUseCase = MockStartAdventureBattleUseCase();
    mockCompleteAdventureQuestUseCase = MockCompleteAdventureQuestUseCase();
    mockStartBossPhaseUseCase = MockStartBossPhaseUseCase();
    mockSnackBarService = MockSnackBarService();
    mockAchievementCheckService = MockAchievementCheckService();
    when(
      () => mockAchievementCheckService.checkAchievements(any()),
    ).thenAnswer((_) async => []);

    bloc = BattleBloc(
      battleFacade: BattleFacade(
        mockStartBattleUseCase,
        mockApplyBattleRewardsUseCase,
        mockStartAdventureBattleUseCase,
        mockCompleteAdventureQuestUseCase,
        mockStartBossPhaseUseCase,
        mockAchievementCheckService,
      ),
      snackBarService: mockSnackBarService,
      soldierAI: const HeuristicSoldierAI(),
    );
  });

  tearDown(() => bloc.close());

  final testSkillDefs = <String, SkillDefinition>{};

  BattleUnit createPlayerUnit({
    String id = 'player-1',
    int speed = 10,
    int currentHp = 100,
    int maxHp = 100,
    FormationPosition position = FormationPosition.front,
  }) {
    const config = ClassAttackConfig();
    final basicSkill = buildTestBasicAttackSkill(unitId: id);
    testSkillDefs[basicSkill.id] = basicSkill;
    return BattleUnit(
      id: id,
      name: 'Player Unit',
      imagePath: '',
      side: BattleUnitSide.player,
      sourceType: BattleUnitType.soldier,
      baseStats: BattleCombatStats(
        armor: 10,
        strength: 15,
        intelligence: 5,
        speed: speed,
        luck: 6,
        vitality: 10,
      ),
      combatSheet: CombatSheet(
        attackPower: 100,
        magicPower: 50,
        armorRating: 80,
        magicDefenseRating: 25,
        maxHp: 500,
        speedRating: speed * 10,
        critChance: 0,
        dodgeChance: 0,
      ),
      currentHp: currentHp,
      maxHp: maxHp,
      position: position,
      classAttackConfig: config,
      skillIds: [basicSkill.id],
    );
  }

  BattleUnit createEnemyUnit({
    String id = 'enemy-1',
    int speed = 5,
    int currentHp = 50,
    int maxHp = 50,
    FormationPosition position = FormationPosition.front,
  }) {
    const attackConfig = ClassAttackConfig();
    final basicSkill = buildTestBasicAttackSkill(unitId: id);
    testSkillDefs[basicSkill.id] = basicSkill;
    return BattleUnit(
      id: id,
      name: 'Enemy Unit',
      imagePath: '',
      side: BattleUnitSide.enemy,
      sourceType: BattleUnitType.monster,
      baseStats: BattleCombatStats(
        armor: 5,
        strength: 10,
        intelligence: 4,
        speed: speed,
        luck: 3,
        vitality: 8,
      ),
      combatSheet: CombatSheet(
        attackPower: 100,
        magicPower: 50,
        armorRating: 80,
        magicDefenseRating: 25,
        maxHp: 500,
        speedRating: speed * 10,
        critChance: 0,
        dodgeChance: 0,
      ),
      currentHp: currentHp,
      maxHp: maxHp,
      position: position,
      classAttackConfig: attackConfig,
      aiStrategy: ScoringAI(
        weights: MonsterAIWeights.getProfile(MonsterClassType.brawler),
        random: Random(0),
        attackConfig: attackConfig,
        damageCalculator: DamageCalculator(effectSystem: EffectSystem()),
        skillDefinitions: testSkillDefs,
      ),
      skillIds: [basicSkill.id],
    );
  }

  PremadeMonster createBossMonster() {
    return PremadeMonster(
      id: 'boss-1',
      name: 'Test Boss',
      description: 'A test boss',
      monsterClass: MonsterClassType.brawler,
      armorWeight: 15,
      strengthWeight: 20,
      intelligenceWeight: 8,
      speedWeight: 10,
      luckWeight: 7,
      vitalityWeight: 12,
      imagePath: 'lib/app/assets/images/monsters/monster_test.png',
      isDeleted: false,
    );
  }

  AppUser createUser({
    String id = 'user-1',
    String userName = 'Player',
    int expAmount = 0,
    int armor = 10,
    int strength = 12,
    int intelligence = 8,
    int speed = 7,
    int luck = 6,
    int vitality = 5,
  }) {
    return AppUser(
      id: id,
      userName: userName,
      isAnonymous: false,
      email: 'player@example.com',
      isDeleted: false,
      goldAmount: 0,
      expAmount: expAmount,
      armor: armor,
      strength: strength,
      intelligence: intelligence,
      speed: speed,
      luck: luck,
      vitality: vitality,
    );
  }

  BattleSession createSession({
    required BattleEngine engine,
    required List<BattleUnit> playerUnits,
    AppUser? currentUser,
    PremadeMonster? bossMonster,
    int? bossLevel,
  }) {
    return BattleSession(
      engine: engine,
      playerUnits: playerUnits,
      currentUser: currentUser ?? createUser(),
      bossMonster: bossMonster,
      bossLevel: bossLevel,
    );
  }

  BattleEngine createEngine({
    required List<BattleUnit> playerUnits,
    required List<BattleUnit> enemyUnits,
    int? seed,
  }) {
    return BattleEngine(
      playerUnits: playerUnits,
      enemyUnits: enemyUnits,
      effectSystem: EffectSystem(),
      random: Random(seed ?? 42),
      skillDefinitions: testSkillDefs,
    );
  }

  const testDto = StartBattleDto(
    dungeonId: 'dungeon-1',
    squadIndex: 0,
    soldierIds: ['soldier-1'],
  );

  group('BattleStarted', () {
    test('success emits animating with events', () async {
      final playerUnit = createPlayerUnit();
      final enemyUnit = createEnemyUnit();
      final engine = createEngine(
        playerUnits: [playerUnit],
        enemyUnits: [enemyUnit],
      );

      when(
        () => mockStartBattleUseCase.call(any()),
      ).thenAnswer(
        (_) async => Success(
          createSession(
            engine: engine,
            playerUnits: [playerUnit],
          ),
        ),
      );

      bloc.add(const BattleBlocEvent.battleStarted(dto: testDto));
      await bloc.stream.first;

      expect(bloc.state.phase, BattleBlocPhase.animating);
      expect(bloc.state.animationQueue, isNotEmpty);
      expect(bloc.state.playerUnits, hasLength(1));
      expect(bloc.state.enemyUnits, hasLength(1));
    });

    test('failure emits error', () async {
      when(
        () => mockStartBattleUseCase.call(any()),
      ).thenAnswer(
        (_) async => const Failure('Load failed'),
      );

      bloc.add(const BattleBlocEvent.battleStarted(dto: testDto));
      await bloc.stream.first;

      expect(bloc.state.phase, BattleBlocPhase.error);
      expect(bloc.state.errorMessage, isNotNull);
    });
  });

  group('PlayerActionSelected', () {
    test('emits animating with action events', () async {
      final playerUnit = createPlayerUnit(speed: 20);
      final enemyUnit = createEnemyUnit(speed: 1);
      final engine = createEngine(
        playerUnits: [playerUnit],
        enemyUnits: [enemyUnit],
        seed: 42,
      );

      when(
        () => mockStartBattleUseCase.call(any()),
      ).thenAnswer(
        (_) async => Success(
          createSession(
            engine: engine,
            playerUnits: [playerUnit],
          ),
        ),
      );

      bloc.add(const BattleBlocEvent.battleStarted(dto: testDto));
      await bloc.stream.first;

      bloc.add(const BattleBlocEvent.animationCompleted());
      await bloc.stream.first;

      expect(bloc.state.phase, BattleBlocPhase.awaitingInput);
      expect(bloc.state.activeUnit, isNotNull);
      expect(bloc.state.validTargets, isNotEmpty);

      final action = basicAttackActionById(
        bloc.state.activeUnit!.id,
        targetId: bloc.state.validTargets.first.id,
      );

      bloc.add(BattleBlocEvent.playerActionSelected(action: action));
      await bloc.stream.first;

      expect(bloc.state.phase, BattleBlocPhase.animating);
      expect(bloc.state.animationQueue, isNotEmpty);
    });
  });

  group('AnimationCompleted', () {
    test('awaitingAction → emits awaitingInput with valid targets', () async {
      final playerUnit = createPlayerUnit(speed: 99);
      final enemyUnit = createEnemyUnit(speed: 1);
      final engine = createEngine(
        playerUnits: [playerUnit],
        enemyUnits: [enemyUnit],
      );

      when(
        () => mockStartBattleUseCase.call(any()),
      ).thenAnswer(
        (_) async => Success(
          createSession(
            engine: engine,
            playerUnits: [playerUnit],
          ),
        ),
      );

      bloc.add(const BattleBlocEvent.battleStarted(dto: testDto));
      await bloc.stream.first;

      bloc.add(const BattleBlocEvent.animationCompleted());
      await bloc.stream.first;

      expect(bloc.state.phase, BattleBlocPhase.awaitingInput);
      expect(bloc.state.activeUnit, isNotNull);
      expect(bloc.state.validTargets, isNotEmpty);
      expect(bloc.state.animationQueue, isEmpty);
    });

    test(
      'victory with boss → emits bossPhase transition',
      () async {
        final playerUnit = createPlayerUnit(speed: 99);
        final enemyUnit = createEnemyUnit(speed: 1, currentHp: 1, maxHp: 1);
        final bossMonster = createBossMonster();
        final engine = createEngine(
          playerUnits: [playerUnit],
          enemyUnits: [enemyUnit],
          seed: 100,
        );

        when(
          () => mockStartBattleUseCase.call(any()),
        ).thenAnswer(
          (_) async => Success(
            createSession(
              engine: engine,
              playerUnits: [playerUnit],
              bossMonster: bossMonster,
              bossLevel: 1,
            ),
          ),
        );

        bloc.add(const BattleBlocEvent.battleStarted(dto: testDto));
        await bloc.stream.first;

        bloc.add(const BattleBlocEvent.animationCompleted());
        await bloc.stream.first;

        final action = basicAttackActionById(
          bloc.state.activeUnit!.id,
          targetId: bloc.state.validTargets.first.id,
        );
        bloc.add(BattleBlocEvent.playerActionSelected(action: action));
        await bloc.stream.first;

        bloc.add(const BattleBlocEvent.animationCompleted());
        await bloc.stream.first;

        expect(bloc.state.phase, BattleBlocPhase.bossPhase);
        expect(bloc.state.animationQueue, isEmpty);
      },
    );

    test('victory without boss → emits result with rewards', () async {
      final playerUnit = createPlayerUnit(speed: 99);
      final enemyUnit = createEnemyUnit(speed: 1, currentHp: 1, maxHp: 1);
      final engine = createEngine(
        playerUnits: [playerUnit],
        enemyUnits: [enemyUnit],
        seed: 100,
      );

      when(
        () => mockStartBattleUseCase.call(any()),
      ).thenAnswer(
        (_) async => Success(
          createSession(
            engine: engine,
            playerUnits: [playerUnit],
          ),
        ),
      );

      when(
        () => mockApplyBattleRewardsUseCase.call(any()),
      ).thenAnswer(
        (_) async => const Success(BattleRewards.empty),
      );

      bloc.add(const BattleBlocEvent.battleStarted(dto: testDto));
      await bloc.stream.first;

      bloc.add(const BattleBlocEvent.animationCompleted());
      await bloc.stream.first;

      final action = basicAttackActionById(
        bloc.state.activeUnit!.id,
        targetId: bloc.state.validTargets.first.id,
      );
      bloc.add(BattleBlocEvent.playerActionSelected(action: action));
      await bloc.stream.first;

      bloc.add(const BattleBlocEvent.animationCompleted());
      await bloc.stream.first;

      expect(bloc.state.phase, BattleBlocPhase.result);
      expect(bloc.state.outcome, isNotNull);
      expect(bloc.state.outcome!.result, BattleResult.victory);
      expect(bloc.state.rewards, isNotNull);
    });

    test('defeat → emits result', () async {
      final playerUnit = createPlayerUnit(speed: 1, currentHp: 1, maxHp: 1);
      final enemyUnit = createEnemyUnit(speed: 99, currentHp: 999, maxHp: 999);
      final engine = createEngine(
        playerUnits: [playerUnit],
        enemyUnits: [enemyUnit],
        seed: 100,
      );

      when(
        () => mockStartBattleUseCase.call(any()),
      ).thenAnswer(
        (_) async => Success(
          createSession(
            engine: engine,
            playerUnits: [playerUnit],
          ),
        ),
      );

      bloc.add(const BattleBlocEvent.battleStarted(dto: testDto));
      await bloc.stream.first;

      bloc.add(const BattleBlocEvent.animationCompleted());
      await bloc.stream.first;

      expect(bloc.state.phase, BattleBlocPhase.result);
      expect(bloc.state.outcome, isNotNull);
      expect(bloc.state.outcome!.result, BattleResult.defeat);
    });
  });

  group('BossPhaseStarted', () {
    test(
      'creates avatar, runs boss phase, emits bossPhase with events',
      () async {
        final playerUnit = createPlayerUnit(speed: 99);
        final enemyUnit = createEnemyUnit(speed: 1, currentHp: 1, maxHp: 1);
        final bossMonster = createBossMonster();
        final engine = createEngine(
          playerUnits: [playerUnit],
          enemyUnits: [enemyUnit],
          seed: 100,
        );

        when(
          () => mockStartBattleUseCase.call(any()),
        ).thenAnswer(
          (_) async => Success(
            createSession(
              engine: engine,
              playerUnits: [playerUnit],
              bossMonster: bossMonster,
              bossLevel: 1,
            ),
          ),
        );

        final bossUnit = createEnemyUnit(
          id: 'boss-unit',
          currentHp: 200,
          maxHp: 200,
        );
        final avatarUnit = createPlayerUnit(id: 'avatar');

        when(
          () => mockStartBossPhaseUseCase.call(any()),
        ).thenAnswer((_) async {
          final bossEngine = BattleEngine(
            playerUnits: [avatarUnit],
            enemyUnits: [bossUnit],
            effectSystem: EffectSystem(),
          );
          final turnResult = bossEngine.executeBossPhase(
            avatar: avatarUnit,
            boss: bossUnit,
          );
          return BossPhaseResult(
            turnResult: turnResult,
            bossUnit: bossUnit,
            avatarUnit: avatarUnit,
          );
        });

        bloc.add(const BattleBlocEvent.battleStarted(dto: testDto));
        await bloc.stream.first;
        bloc.add(const BattleBlocEvent.animationCompleted());
        await bloc.stream.first;

        final action = basicAttackActionById(
          bloc.state.activeUnit!.id,
          targetId: bloc.state.validTargets.first.id,
        );
        bloc.add(BattleBlocEvent.playerActionSelected(action: action));
        await bloc.stream.first;
        bloc.add(const BattleBlocEvent.animationCompleted());
        await bloc.stream.first;

        expect(bloc.state.phase, BattleBlocPhase.bossPhase);

        bloc.add(const BattleBlocEvent.bossPhaseStarted());
        await bloc.stream.first;

        expect(bloc.state.phase, BattleBlocPhase.bossPhase);
        expect(bloc.state.animationQueue, isNotEmpty);
        expect(bloc.state.outcome, isNotNull);
        expect(bloc.state.bossUnit, isNotNull);
        expect(bloc.state.avatarUnit, isNotNull);

        verify(
          () => mockStartBossPhaseUseCase.call(any()),
        ).called(1);
      },
    );
  });

  group('BattleExited', () {
    test('victory → calls ApplyBattleRewardsUseCase at battle-end', () async {
      final playerUnit = createPlayerUnit(speed: 99);
      final enemyUnit = createEnemyUnit(speed: 1, currentHp: 1, maxHp: 1);
      final engine = createEngine(
        playerUnits: [playerUnit],
        enemyUnits: [enemyUnit],
        seed: 100,
      );

      when(
        () => mockStartBattleUseCase.call(any()),
      ).thenAnswer(
        (_) async => Success(
          createSession(
            engine: engine,
            playerUnits: [playerUnit],
          ),
        ),
      );

      when(
        () => mockApplyBattleRewardsUseCase.call(any()),
      ).thenAnswer(
        (_) async => const Success(BattleRewards.empty),
      );

      bloc.add(const BattleBlocEvent.battleStarted(dto: testDto));
      await bloc.stream.first;
      bloc.add(const BattleBlocEvent.animationCompleted());
      await bloc.stream.first;

      final action = basicAttackActionById(
        bloc.state.activeUnit!.id,
        targetId: bloc.state.validTargets.first.id,
      );
      bloc.add(BattleBlocEvent.playerActionSelected(action: action));
      await bloc.stream.first;
      bloc.add(const BattleBlocEvent.animationCompleted());
      await bloc.stream.first;

      expect(bloc.state.phase, BattleBlocPhase.result);
      expect(bloc.state.outcome!.result, BattleResult.victory);

      verify(() => mockApplyBattleRewardsUseCase.call(any())).called(1);
    });

    test('defeat → calls ApplyBattleRewardsUseCase on Continue tap', () async {
      final playerUnit = createPlayerUnit(speed: 1, currentHp: 1, maxHp: 1);
      final enemyUnit = createEnemyUnit(speed: 99, currentHp: 999, maxHp: 999);
      final engine = createEngine(
        playerUnits: [playerUnit],
        enemyUnits: [enemyUnit],
        seed: 100,
      );

      when(
        () => mockStartBattleUseCase.call(any()),
      ).thenAnswer(
        (_) async => Success(
          createSession(
            engine: engine,
            playerUnits: [playerUnit],
          ),
        ),
      );

      when(
        () => mockApplyBattleRewardsUseCase.call(any()),
      ).thenAnswer(
        (_) async => const Success(BattleRewards.empty),
      );

      bloc.add(const BattleBlocEvent.battleStarted(dto: testDto));
      await bloc.stream.first;
      bloc.add(const BattleBlocEvent.animationCompleted());
      await bloc.stream.first;

      expect(bloc.state.phase, BattleBlocPhase.result);
      expect(bloc.state.outcome!.result, BattleResult.defeat);

      bloc.add(const BattleBlocEvent.battleExited());
      await Future<void>.delayed(Duration.zero);

      verify(() => mockApplyBattleRewardsUseCase.call(any())).called(1);
    });

    test('reward failure → shows snackbar', () async {
      final playerUnit = createPlayerUnit(speed: 99);
      final enemyUnit = createEnemyUnit(speed: 1, currentHp: 1, maxHp: 1);
      final engine = createEngine(
        playerUnits: [playerUnit],
        enemyUnits: [enemyUnit],
        seed: 100,
      );

      when(
        () => mockStartBattleUseCase.call(any()),
      ).thenAnswer(
        (_) async => Success(
          createSession(
            engine: engine,
            playerUnits: [playerUnit],
          ),
        ),
      );

      when(
        () => mockApplyBattleRewardsUseCase.call(any()),
      ).thenAnswer((_) async => const Failure('DB error'));

      when(
        () => mockSnackBarService.showSnackBar(
          message: any(named: 'message'),
          type: any(named: 'type'),
        ),
      ).thenReturn(null);

      bloc.add(const BattleBlocEvent.battleStarted(dto: testDto));
      await bloc.stream.first;
      bloc.add(const BattleBlocEvent.animationCompleted());
      await bloc.stream.first;

      final action = basicAttackActionById(
        bloc.state.activeUnit!.id,
        targetId: bloc.state.validTargets.first.id,
      );
      bloc.add(BattleBlocEvent.playerActionSelected(action: action));
      await bloc.stream.first;
      bloc.add(const BattleBlocEvent.animationCompleted());
      await bloc.stream.first;

      verify(
        () => mockSnackBarService.showSnackBar(
          message: any(named: 'message'),
          type: SnackBarType.error,
        ),
      ).called(1);
    });
  });
}
