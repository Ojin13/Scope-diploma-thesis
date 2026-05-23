import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/battle/domain/engine/battle_engine.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/usecases/crud/start_boss_phase_usecase.dart';
import 'package:scope/features/battle/domain/usecases/dto/boss_phase_dto.dart';
import 'package:scope/features/monsters/domain/models/premade_monster.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/mocks.dart';

void main() {
  late StartBossPhaseUseCase useCase;
  late MockBattleSetupService mockBattleSetupService;

  setUpAll(() {
    registerFallbackValue(PremadeMonster.empty(''));
    registerFallbackValue(FormationPosition.front);
    registerFallbackValue(AppUser.empty(''));
    registerFallbackValue(RealLifeStats.empty());
  });

  setUp(() {
    mockBattleSetupService = MockBattleSetupService();
    useCase = StartBossPhaseUseCase(mockBattleSetupService);
  });

  BattleUnit createUnit({
    String id = 'unit-1',
    BattleUnitSide side = BattleUnitSide.player,
    int currentHp = 100,
    int maxHp = 100,
  }) {
    return BattleUnit(
      id: id,
      name: side == BattleUnitSide.player ? 'Avatar' : 'Boss',
      imagePath: '',
      side: side,
      sourceType: side == BattleUnitSide.player
          ? BattleUnitType.avatar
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
      currentHp: currentHp,
      maxHp: maxHp,
      position: FormationPosition.front,
      classAttackConfig: const ClassAttackConfig(),
    );
  }

  PremadeMonster createBossMonster() {
    return PremadeMonster(
      id: 'boss-1',
      name: 'Test Boss',
      description: 'A boss',
      monsterClass: MonsterClassType.brawler,
      armorWeight: 10,
      strengthWeight: 15,
      intelligenceWeight: 5,
      speedWeight: 8,
      luckWeight: 6,
      vitalityWeight: 10,
      imagePath: 'boss.png',
      isDeleted: false,
    );
  }

  AppUser createUser() {
    return AppUser(
      id: 'user-1',
      userName: 'Test User',
      isAnonymous: false,
      email: 'test@example.com',
      isDeleted: false,
      goldAmount: 0,
      expAmount: 100,
    );
  }

  test('creates boss and avatar units via BattleSetupService', () async {
    final bossMonster = createBossMonster();
    final user = createUser();
    final bossUnit = createUnit(id: 'boss', side: BattleUnitSide.enemy);
    final avatarUnit = createUnit(id: 'avatar');

    when(
      () => mockBattleSetupService.monsterToBattleUnit(
        monster: any(named: 'monster'),
        level: any(named: 'level'),
        powerScalar: any(named: 'powerScalar'),
        isBoss: any(named: 'isBoss'),
        position: any(named: 'position'),
      ),
    ).thenReturn(bossUnit);

    when(
      () => mockBattleSetupService.createAvatarFromUser(
        user: any(named: 'user'),
        level: any(named: 'level'),
        realLifeStats: any(named: 'realLifeStats'),
      ),
    ).thenAnswer((_) async => avatarUnit);

    final engine = BattleEngine(
      playerUnits: [avatarUnit],
      enemyUnits: [bossUnit],
      effectSystem: EffectSystem(),
    );

    final result = await useCase(
      BossPhaseDto(
        engine: engine,
        bossMonster: bossMonster,
        bossLevel: 5,
        currentUser: user,
      ),
    );

    expect(result.bossUnit.id, 'boss');
    expect(result.avatarUnit.id, 'avatar');
    expect(result.turnResult.battleEnded, isTrue);
  });

  test(
    'passes powerScalar and isBoss to monsterToBattleUnit',
    () async {
      final bossMonster = createBossMonster();
      final user = createUser();
      final bossUnit = createUnit(id: 'boss', side: BattleUnitSide.enemy);
      final avatarUnit = createUnit(id: 'avatar');

      when(
        () => mockBattleSetupService.monsterToBattleUnit(
          monster: any(named: 'monster'),
          level: any(named: 'level'),
          powerScalar: any(named: 'powerScalar'),
          isBoss: any(named: 'isBoss'),
          position: any(named: 'position'),
        ),
      ).thenReturn(bossUnit);

      when(
        () => mockBattleSetupService.createAvatarFromUser(
          user: any(named: 'user'),
          level: any(named: 'level'),
          realLifeStats: any(named: 'realLifeStats'),
        ),
      ).thenAnswer((_) async => avatarUnit);

      final engine = BattleEngine(
        playerUnits: [avatarUnit],
        enemyUnits: [bossUnit],
        effectSystem: EffectSystem(),
      );

      await useCase(
        BossPhaseDto(
          engine: engine,
          bossMonster: bossMonster,
          bossLevel: 10,
          currentUser: user,
          bossPowerScalar: 1.5,
        ),
      );

      verify(
        () => mockBattleSetupService.monsterToBattleUnit(
          monster: bossMonster,
          level: 10,
          powerScalar: 1.5,
          isBoss: true,
          position: FormationPosition.front,
        ),
      ).called(1);
    },
  );

  test('passes realLifeStats to createAvatarFromUser', () async {
    final bossMonster = createBossMonster();
    final user = createUser();
    final bossUnit = createUnit(id: 'boss', side: BattleUnitSide.enemy);
    final avatarUnit = createUnit(id: 'avatar');
    final realLifeStats = RealLifeStats(
      strength: 10,
      intelligence: 8,
      social: 5,
      vitality: 7,
      clarity: 6,
      charisma: 4,
      willpower: 9,
    );

    when(
      () => mockBattleSetupService.monsterToBattleUnit(
        monster: any(named: 'monster'),
        level: any(named: 'level'),
        powerScalar: any(named: 'powerScalar'),
        isBoss: any(named: 'isBoss'),
        position: any(named: 'position'),
      ),
    ).thenReturn(bossUnit);

    when(
      () => mockBattleSetupService.createAvatarFromUser(
        user: any(named: 'user'),
        level: any(named: 'level'),
        realLifeStats: any(named: 'realLifeStats'),
      ),
    ).thenAnswer((_) async => avatarUnit);

    final engine = BattleEngine(
      playerUnits: [avatarUnit],
      enemyUnits: [bossUnit],
      effectSystem: EffectSystem(),
    );

    await useCase(
      BossPhaseDto(
        engine: engine,
        bossMonster: bossMonster,
        bossLevel: 5,
        currentUser: user,
        realLifeStats: realLifeStats,
      ),
    );

    verify(
      () => mockBattleSetupService.createAvatarFromUser(
        user: user,
        level: any(named: 'level'),
        realLifeStats: realLifeStats,
      ),
    ).called(1);
  });
}
