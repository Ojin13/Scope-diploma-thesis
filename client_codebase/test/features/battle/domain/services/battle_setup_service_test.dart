import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope/features/battle/domain/services/avatar_unit_factory.dart';
import 'package:scope/features/battle/domain/services/battle_setup_service.dart';
import 'package:scope/features/battle/domain/services/combat_sheet_service.dart';
import 'package:scope/features/battle/domain/services/encounter_budget_service.dart';
import 'package:scope/features/battle/domain/services/equipment_stats_aggregator.dart';
import 'package:scope/features/battle/domain/services/monster_unit_factory.dart';
import 'package:scope/features/battle/domain/services/soldier_unit_factory.dart';
import 'package:scope/features/inventory/domain/repository/equipment_repository.dart';
import 'package:scope/features/monsters/domain/models/premade_monster.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_core/utils/result.dart';

class MockEquipmentRepository extends Mock implements EquipmentRepository {}

void main() {
  late BattleSetupService service;
  late MockEquipmentRepository mockEquipmentRepository;

  setUp(() {
    mockEquipmentRepository = MockEquipmentRepository();

    when(
      () => mockEquipmentRepository.getHydratedLoadoutSync(),
    ).thenAnswer((_) async => const Success([]));

    final combatSheetService = CombatSheetService();
    final equipmentStatsAggregator = EquipmentStatsAggregator();

    service = BattleSetupService(
      SoldierUnitFactory(combatSheetService),
      MonsterUnitFactory(EncounterBudgetService(combatSheetService)),
      AvatarUnitFactory(
        combatSheetService,
        mockEquipmentRepository,
        equipmentStatsAggregator,
      ),
    );
  });

  Soldier createSoldier({
    String id = 'soldier-1',
    String habitId = 'habit-1',
    String name = 'Test Knight',
    SoldierClassType soldierClass = SoldierClassType.knight,
    int armor = 15,
    int strength = 20,
    int intelligence = 5,
    int speed = 10,
    int luck = 8,
    int vitality = 12,
    int maxHp = 100,
    int currentHp = 80,
    int level = 3,
  }) {
    return Soldier(
      id: id,
      habitId: habitId,
      name: name,
      soldierClass: soldierClass,
      armor: armor,
      strength: strength,
      intelligence: intelligence,
      speed: speed,
      luck: luck,
      vitality: vitality,
      maxHp: maxHp,
      currentHp: currentHp,
      level: level,
      isDeleted: false,
    );
  }

  PremadeMonster createMonster({
    String id = 'monster-1',
    String name = 'Skeleton Warrior',
    MonsterClassType monsterClass = MonsterClassType.brawler,
    int armorWeight = 10,
    int strengthWeight = 12,
    int intelligenceWeight = 4,
    int speedWeight = 6,
    int luckWeight = 5,
    int vitalityWeight = 8,
  }) {
    return PremadeMonster(
      id: id,
      name: name,
      description: 'A test monster',
      monsterClass: monsterClass,
      armorWeight: armorWeight,
      strengthWeight: strengthWeight,
      intelligenceWeight: intelligenceWeight,
      speedWeight: speedWeight,
      luckWeight: luckWeight,
      vitalityWeight: vitalityWeight,
      imagePath: 'lib/app/assets/images/monsters/monster_test.png',
      isDeleted: false,
    );
  }

  AppUser createUser({
    String id = 'user-1',
    String userName = 'Player',
    int armor = 10,
    int strength = 15,
    int intelligence = 6,
    int speed = 8,
    int luck = 7,
    int vitality = 9,
    AvatarClass avatarClass = AvatarClass.knight,
  }) {
    return AppUser(
      id: id,
      userName: userName,
      isAnonymous: false,
      email: 'player@example.com',
      isDeleted: false,
      goldAmount: 0,
      expAmount: 0,
      armor: armor,
      strength: strength,
      intelligence: intelligence,
      speed: speed,
      luck: luck,
      vitality: vitality,
      avatarClass: avatarClass,
    );
  }

  group('soldierToBattleUnit', () {
    test('maps stats correctly from soldier', () {
      final soldier = createSoldier();

      final unit = service.soldierToBattleUnit(
        soldier: soldier,
        position: FormationPosition.front,
        habitHpPercent: 1,
      );

      expect(unit.name, 'Test Knight');
      expect(unit.side, BattleUnitSide.player);
      expect(unit.sourceType, BattleUnitType.soldier);
      expect(unit.position, FormationPosition.front);
      expect(unit.sourceEntityId, 'habit-1');
      expect(unit.aiStrategy, isNull);
      expect(unit.baseStats.armor, 15);
      expect(unit.baseStats.strength, 20);
      expect(unit.baseStats.intelligence, 5);
      expect(unit.baseStats.speed, 10);
      expect(unit.baseStats.luck, 8);
      expect(unit.baseStats.vitality, 12);
      expect(unit.currentCharges, BattleConstants.startingCharges);
      expect(unit.skillCooldownTurns.keys, containsAll(unit.skillIds));
      expect(
        unit.skillCooldownTurns.values.every((cooldown) => cooldown == 0),
        isTrue,
      );
    });

    test('applies habitHpPercent to calculate currentHp', () {
      final soldier = createSoldier();

      final unit = service.soldierToBattleUnit(
        soldier: soldier,
        position: FormationPosition.front,
        habitHpPercent: 0.6,
      );

      expect(unit.maxHp, unit.combatSheet.maxHp);
      expect(unit.currentHp, (unit.maxHp * 0.6).round());
    });

    test('clamps currentHp to minimum of 1 when habitHpPercent is 0', () {
      final soldier = createSoldier();

      final unit = service.soldierToBattleUnit(
        soldier: soldier,
        position: FormationPosition.front,
        habitHpPercent: 0,
      );

      expect(unit.currentHp, 1);
    });

    test('full HP when habitHpPercent is 1.0', () {
      final soldier = createSoldier();

      final unit = service.soldierToBattleUnit(
        soldier: soldier,
        position: FormationPosition.front,
        habitHpPercent: 1,
      );

      expect(unit.currentHp, unit.maxHp);
      expect(unit.maxHp, unit.combatSheet.maxHp);
    });

    test('assigns correct classAttackConfig for each soldier class', () {
      for (final classType in SoldierClassType.values) {
        final soldier = createSoldier(soldierClass: classType);
        final unit = service.soldierToBattleUnit(
          soldier: soldier,
          position: FormationPosition.front,
          habitHpPercent: 1,
        );

        expect(
          unit.classAttackConfig,
          ClassAttackConfig.soldierAttacks[classType],
          reason: 'ClassAttackConfig should match for $classType',
        );
      }
    });

    test('assigns position correctly', () {
      final soldier = createSoldier();

      for (final position in FormationPosition.values) {
        final unit = service.soldierToBattleUnit(
          soldier: soldier,
          position: position,
          habitHpPercent: 1,
        );
        expect(unit.position, position);
      }
    });

    test('generates unique IDs', () {
      final soldier = createSoldier();

      final unit1 = service.soldierToBattleUnit(
        soldier: soldier,
        position: FormationPosition.front,
        habitHpPercent: 1,
      );
      final unit2 = service.soldierToBattleUnit(
        soldier: soldier,
        position: FormationPosition.middle,
        habitHpPercent: 1,
      );

      expect(unit1.id, isNot(unit2.id));
    });
  });

  group('monsterToBattleUnit', () {
    test('maps stats correctly at level 1', () {
      final monster = createMonster();

      final unit = service.monsterToBattleUnit(
        monster: monster,
        level: 1,
        position: FormationPosition.front,
        random: Random(42),
      );

      expect(unit.name, 'Skeleton Warrior');
      expect(unit.side, BattleUnitSide.enemy);
      expect(unit.sourceType, BattleUnitType.monster);
      expect(unit.sourceEntityId, 'monster-1');
    });

    test('starts at 100% HP', () {
      final monster = createMonster();

      final unit = service.monsterToBattleUnit(
        monster: monster,
        level: 1,
        position: FormationPosition.front,
        random: Random(42),
      );

      expect(unit.currentHp, unit.maxHp);
    });

    test('assigns AI strategy', () {
      final monster = createMonster();

      final unit = service.monsterToBattleUnit(
        monster: monster,
        level: 1,
        position: FormationPosition.front,
        random: Random(42),
      );

      expect(unit.aiStrategy, isNotNull);
    });

    test('assigns correct classAttackConfig for each monster class', () {
      for (final classType in MonsterClassType.values) {
        final monster = createMonster(monsterClass: classType);
        final unit = service.monsterToBattleUnit(
          monster: monster,
          level: 1,
          position: FormationPosition.front,
          random: Random(42),
        );

        expect(
          unit.classAttackConfig,
          ClassAttackConfig.monsterAttacks[classType],
          reason: 'ClassAttackConfig should match for $classType',
        );
      }
    });

    test('scales stats at higher levels', () {
      final monster = createMonster(strengthWeight: 10);

      final unitLv1 = service.monsterToBattleUnit(
        monster: monster,
        level: 1,
        position: FormationPosition.front,
        random: Random(42),
      );
      final unitLv5 = service.monsterToBattleUnit(
        monster: monster,
        level: 5,
        position: FormationPosition.front,
        random: Random(42),
      );

      expect(
        unitLv5.combatSheet.attackPower,
        greaterThan(unitLv1.combatSheet.attackPower),
      );
      expect(unitLv5.maxHp, greaterThan(unitLv1.maxHp));
    });

    test('assigns configured skill loadout for known monster id', () {
      final monster = createMonster(
        id: SkillRegistry.monsterDarkMageId,
        monsterClass: MonsterClassType.magicalBeast,
      );

      final unit = service.monsterToBattleUnit(
        monster: monster,
        level: 1,
        position: FormationPosition.front,
        random: Random(42),
      );

      expect(
        unit.skillIds,
        equals([
          SkillRegistry.monsterBaseMagicalBeastVoidBolt.id,
          SkillRegistry.monsterDarkBurst.id,
        ]),
      );
      expect(
        unit.skillCooldownTurns,
        equals({
          SkillRegistry.monsterBaseMagicalBeastVoidBolt.id: 0,
          SkillRegistry.monsterDarkBurst.id: 0,
        }),
      );
    });

    test('falls back to class base attack when monster id is unknown', () {
      final monster = createMonster(
        id: 'unknown-monster',
      );

      final unit = service.monsterToBattleUnit(
        monster: monster,
        level: 1,
        position: FormationPosition.front,
        random: Random(42),
      );

      expect(
        unit.skillIds,
        equals([SkillRegistry.monsterBaseBrawlerStrike.id]),
      );
      expect(
        unit.skillCooldownTurns,
        equals({SkillRegistry.monsterBaseBrawlerStrike.id: 0}),
      );
    });
  });

  group('createAvatarFromUser', () {
    test('maps avatar stats from user game stats', () async {
      final user = createUser(
        armor: 21,
        strength: 22,
        intelligence: 23,
        speed: 24,
        luck: 25,
        vitality: 26,
      );

      final avatar = await service.createAvatarFromUser(user: user, level: 7);

      expect(avatar.sourceType, BattleUnitType.avatar);
      expect(avatar.side, BattleUnitSide.player);
      expect(avatar.position, FormationPosition.front);
      expect(avatar.baseStats.armor, 21);
      expect(avatar.baseStats.strength, 22);
      expect(avatar.baseStats.intelligence, 23);
      expect(avatar.baseStats.speed, 24);
      expect(avatar.baseStats.luck, 25);
      expect(avatar.baseStats.vitality, 26);
      expect(avatar.aiStrategy, isNull);
      expect(avatar.sourceEntityId, user.id);
      expect(avatar.name, user.userName);
    });

    for (final avatarClass in AvatarClass.values) {
      test('uses ${avatarClass.name} avatarAttacks config', () async {
        final user = createUser(avatarClass: avatarClass);
        final avatar = await service.createAvatarFromUser(user: user, level: 1);

        expect(
          avatar.classAttackConfig,
          ClassAttackConfig.avatarAttacks[avatarClass],
        );
      });
    }

    test('uses derived avatar HP from combat sheet', () async {
      final user = createUser(vitality: 10);
      final avatar = await service.createAvatarFromUser(user: user, level: 5);

      expect(avatar.maxHp, avatar.combatSheet.maxHp);
      expect(avatar.currentHp, avatar.maxHp);
      expect(avatar.maxHp, greaterThan(0));
    });

    test('uses equipment path with class base stats', () async {
      final user = createUser(
        strength: 50,
      );

      final avatar = await service.createAvatarFromUser(user: user, level: 5);

      // Knight base attack power = 9, strength stat = 50
      // Flat scaling: 9 + (50 × 10) = 509
      expect(avatar.combatSheet.attackPower, 509);
    });

    test('derives separate attack and magic power baselines', () async {
      final user = createUser(
        avatarClass: AvatarClass.wizard,
        strength: 50,
        intelligence: 50,
      );

      final avatar = await service.createAvatarFromUser(user: user, level: 5);

      // Wizard: attackPower base = 3, magicPower base = 10
      // Flat scaling: attack = 3 + (50 × 10) = 503
      // Magic effective stat = (0.8 × 50) + (0.2 × 50) = 50
      // magic = 10 + (50 × 10) = 510
      expect(avatar.combatSheet.attackPower, 503);
      expect(avatar.combatSheet.magicPower, 510);
    });

    test(
      'derives independent magic defense (not 50% of magic power)',
      () async {
        final user = createUser(
          intelligence: 50,
        );

        final avatar = await service.createAvatarFromUser(user: user, level: 5);

        // Knight magicDefensePoints = 1, magicDefIntRatio = 0.5,
        // baseMagicDr = 0.05
        // effectiveMagicDefStat = (50 × 0.5) + 1 = 26
        // magicDR = min(0.35, 0.05 + 0.004 × 26) = 0.154
        // syntheticMDR = round(5000 × 0.154 / (1 - 0.154)) = 910
        expect(avatar.combatSheet.magicDefenseRating, 910);

        expect(
          avatar.combatSheet.magicDefenseRating,
          isNot((avatar.combatSheet.magicPower * 0.5).round()),
        );
      },
    );

    test('gracefully handles equipment load failure', () async {
      when(
        () => mockEquipmentRepository.getHydratedLoadoutSync(),
      ).thenAnswer((_) async => const Failure('DB error'));

      final user = createUser(strength: 50);
      final avatar = await service.createAvatarFromUser(user: user, level: 5);

      // Knight attackPower base 9, flat scaling: 9 + 50 × 10 = 509.
      expect(avatar.combatSheet.attackPower, 509);
    });
  });

  group('class differentiation via combat profiles', () {
    test('knight has higher attack power and lower magic power than mage', () {
      final knight = createSoldier(
        strength: 50,
        intelligence: 50,
      );
      final mage = createSoldier(
        soldierClass: SoldierClassType.mage,
        strength: 50,
        intelligence: 50,
      );

      final knightUnit = service.soldierToBattleUnit(
        soldier: knight,
        position: FormationPosition.front,
        habitHpPercent: 1,
      );
      final mageUnit = service.soldierToBattleUnit(
        soldier: mage,
        position: FormationPosition.front,
        habitHpPercent: 1,
      );

      expect(
        knightUnit.combatSheet.attackPower,
        greaterThan(mageUnit.combatSheet.attackPower),
        reason: 'Knight should have higher attack power than mage',
      );
      expect(
        mageUnit.combatSheet.magicPower,
        greaterThan(knightUnit.combatSheet.magicPower),
        reason: 'Mage should have higher magic power than knight',
      );
    });

    test('different soldier classes produce different combat sheets', () {
      final sheets = <SoldierClassType, CombatSheet>{};
      for (final classType in SoldierClassType.values) {
        final soldier = createSoldier(
          soldierClass: classType,
          armor: 50,
          strength: 50,
          intelligence: 50,
          speed: 50,
          luck: 50,
          vitality: 50,
        );
        final unit = service.soldierToBattleUnit(
          soldier: soldier,
          position: FormationPosition.front,
          habitHpPercent: 1,
        );
        sheets[classType] = unit.combatSheet;
      }

      final knightAP = sheets[SoldierClassType.knight]!.attackPower;
      final mageAP = sheets[SoldierClassType.mage]!.attackPower;
      expect(
        knightAP,
        greaterThan(mageAP),
        reason: 'Knight attack should be higher than mage attack',
      );
    });

    test('monster classes also produce differentiated combat sheets', () {
      final brawlerMonster = createMonster(
        strengthWeight: 50,
        intelligenceWeight: 50,
      );
      final magicalBeastMonster = createMonster(
        monsterClass: MonsterClassType.magicalBeast,
        strengthWeight: 50,
        intelligenceWeight: 50,
      );

      final brawlerUnit = service.monsterToBattleUnit(
        monster: brawlerMonster,
        level: 5,
        position: FormationPosition.front,
        random: Random(42),
      );
      final magicalBeastUnit = service.monsterToBattleUnit(
        monster: magicalBeastMonster,
        level: 5,
        position: FormationPosition.front,
        random: Random(42),
      );

      expect(
        brawlerUnit.combatSheet,
        isNot(magicalBeastUnit.combatSheet),
      );
    });
  });

  group('class perks via combat profiles', () {
    test('knight soldier gets higher armorRating than mage soldier', () {
      final knight = createSoldier(
        armor: 10,
        strength: 10,
        intelligence: 10,
        luck: 10,
        vitality: 10,
      );
      final mage = createSoldier(
        soldierClass: SoldierClassType.mage,
        armor: 10,
        strength: 10,
        intelligence: 10,
        luck: 10,
        vitality: 10,
      );

      final knightUnit = service.soldierToBattleUnit(
        soldier: knight,
        position: FormationPosition.front,
        habitHpPercent: 1,
      );
      final mageUnit = service.soldierToBattleUnit(
        soldier: mage,
        position: FormationPosition.front,
        habitHpPercent: 1,
      );

      expect(
        knightUnit.combatSheet.armorRating,
        greaterThan(mageUnit.combatSheet.armorRating),
        reason: 'Knight should have higher armor due to base stats + perk',
      );
    });

    test('mage soldier gets magicDamageMultiplier of 1.2', () {
      final mage = createSoldier(
        soldierClass: SoldierClassType.mage,
      );
      final unit = service.soldierToBattleUnit(
        soldier: mage,
        position: FormationPosition.front,
        habitHpPercent: 1,
      );

      expect(unit.combatSheet.magicDamageMultiplier, 1.2);
    });

    test('brawler monster gets basePhysicalDr perk', () {
      final brawler = createMonster();
      final magicalBeast = createMonster(
        monsterClass: MonsterClassType.magicalBeast,
      );

      final brawlerUnit = service.monsterToBattleUnit(
        monster: brawler,
        level: 1,
        position: FormationPosition.front,
        random: Random(42),
      );
      final beastUnit = service.monsterToBattleUnit(
        monster: magicalBeast,
        level: 1,
        position: FormationPosition.front,
        random: Random(42),
      );

      expect(
        brawlerUnit.combatSheet.armorRating,
        greaterThan(beastUnit.combatSheet.armorRating),
      );
    });

    test('flying monster dodge is at least flyingBaseDodgeChance', () {
      final flying = createMonster(
        monsterClass: MonsterClassType.flying,
        speedWeight: 1,
      );

      final unit = service.monsterToBattleUnit(
        monster: flying,
        level: 1,
        position: FormationPosition.front,
        random: Random(42),
      );

      expect(
        unit.combatSheet.dodgeChance,
        greaterThanOrEqualTo(BattleConstants.flyingBaseDodgeChance),
      );
      expect(
        unit.combatSheet.dodgeChance,
        lessThanOrEqualTo(BattleConstants.maxDodgeChance),
      );
    });
  });

  group('createEngine', () {
    test('creates engine with provided units', () {
      final soldier = createSoldier();
      final monster = createMonster();

      final playerUnit = service.soldierToBattleUnit(
        soldier: soldier,
        position: FormationPosition.front,
        habitHpPercent: 1,
      );
      final enemyUnit = service.monsterToBattleUnit(
        monster: monster,
        level: 1,
        position: FormationPosition.front,
        random: Random(42),
      );

      final engine = service.createEngine(
        playerUnits: [playerUnit],
        enemyUnits: [enemyUnit],
        random: Random(42),
      );

      expect(engine, isNotNull);
      expect(engine.state.playerUnits.length, 1);
      expect(engine.state.enemyUnits.length, 1);
    });
  });
}
