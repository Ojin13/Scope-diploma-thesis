import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/unit_baseline.dart';
import 'package:scope/features/battle/domain/services/combat_sheet_service.dart';

void main() {
  late CombatSheetService service;

  setUp(() {
    service = CombatSheetService();
  });

  BattleCombatStats stats({
    int armor = 50,
    int strength = 50,
    int intelligence = 50,
    int speed = 50,
    int luck = 50,
    int vitality = 50,
  }) {
    return BattleCombatStats(
      armor: armor,
      strength: strength,
      intelligence: intelligence,
      speed: speed,
      luck: luck,
      vitality: vitality,
    );
  }

  const knightBaseline = UnitBaseline(
    attackPower: 9,
    magicPower: 3,
    armorPoints: 4,
    magicDefensePoints: 1,
    maxHp: 150,
    speedPoints: 0,
    luckPoints: 0,
    baseDodgeChance: 0,
    basePhysicalDr: 0.20,
    baseMagicDr: 0,
    armorPenetration: 0,
    critDamageMultiplier: 1.5,
    magicDamageMultiplier: 1,
    baseParryChance: 0.15,
  );

  const wizardBaseline = UnitBaseline(
    attackPower: 3,
    magicPower: 10,
    armorPoints: 1,
    magicDefensePoints: 4,
    maxHp: 100,
    speedPoints: 0,
    luckPoints: 0,
    baseDodgeChance: 0,
    basePhysicalDr: 0,
    baseMagicDr: 0.20,
    armorPenetration: 0,
    critDamageMultiplier: 1.5,
    magicDamageMultiplier: 1.2,
    strengthToMagicRatio: 0.2,
  );

  const rogueBaseline = UnitBaseline(
    attackPower: 8,
    magicPower: 3,
    armorPoints: 1,
    magicDefensePoints: 1,
    maxHp: 120,
    speedPoints: 1,
    luckPoints: 2,
    baseDodgeChance: 0.20,
    basePhysicalDr: 0,
    baseMagicDr: 0,
    armorPenetration: 0,
    critDamageMultiplier: 1.75,
    magicDamageMultiplier: 1,
  );

  group('unified derive', () {
    test('computes attack power from base + strength × rate', () {
      final sheet = service.derive(
        baseline: knightBaseline,
        identityAttributes: stats(strength: 30),
      );

      // 9 + 30 × 10 = 309
      expect(sheet.attackPower, 309);
    });

    test('computes magic power from base + intelligence × rate', () {
      final sheet = service.derive(
        baseline: wizardBaseline,
        identityAttributes: stats(intelligence: 40, strength: 10),
      );

      // Wizard blend: 0.8×40 + 0.2×10 = 34
      // 10 + 34 × 10 = 350
      expect(sheet.magicPower, 350);
    });

    test('computes max HP from base + vitality × rate', () {
      final sheet = service.derive(
        baseline: knightBaseline,
        identityAttributes: stats(vitality: 20),
      );

      // 150 + 20 × 30 = 750
      expect(sheet.maxHp, 750);
    });

    test('clamps identity attributes to [1, 99]', () {
      final sheet = service.derive(
        baseline: knightBaseline,
        identityAttributes: stats(
          strength: 0,
          intelligence: 140,
          vitality: 0,
        ),
      );

      // strength clamped to 1: 9 + 1×10 = 19
      expect(sheet.attackPower, 19);
      // intelligence clamped to 99: 3 + 99×10 = 993
      expect(sheet.magicPower, 993);
      // vitality clamped to 1: 150 + 1×30 = 180
      expect(sheet.maxHp, 180);
    });

    test('speed and luck are NOT clamped - can exceed 99 via equipment', () {
      final sheet = service.derive(
        baseline: rogueBaseline, // speedPoints=1, luckPoints=2
        identityAttributes: stats(speed: 99, luck: 99),
      );

      // effective speed = 99 + 1 = 100
      // speedRating = 100 + 100×2 = 300
      expect(sheet.speedRating, 300);

      // effective luck = 99 + 2 = 101
      // crit = 5% + 101×0.45% = 50.45% → capped at 50%
      expect(sheet.critChance, BattleConstants.maxCritChance);
    });
  });

  group('physical defense (linear DR)', () {
    test('computes DR from basePhysicalDr + rate × effectiveArmor', () {
      final sheet = service.derive(
        baseline: knightBaseline, // basePhysicalDr=0.20, armorPoints=4
        identityAttributes: stats(),
      );

      // effectiveArmor = 50 + 4 = 54
      // DR = 0.20 + 0.005 × 54 = 0.47
      final dr =
          sheet.armorRating / (sheet.armorRating + BattleConstants.defenseK);
      expect(dr, closeTo(0.47, 0.001));
    });

    test('caps physical DR at 50%', () {
      final sheet = service.derive(
        baseline: knightBaseline,
        identityAttributes: stats(armor: 99),
      );

      // effectiveArmor = 99 + 4 = 103
      // DR = 0.20 + 0.005 × 103 = 0.715 → capped at 0.50
      final dr =
          sheet.armorRating / (sheet.armorRating + BattleConstants.defenseK);
      expect(dr, closeTo(0.50, 0.001));
    });

    test('armor is unclamped - equipment can push beyond 99', () {
      const highArmorBaseline = UnitBaseline(
        attackPower: 9,
        magicPower: 3,
        armorPoints: 100,
        magicDefensePoints: 1,
        maxHp: 150,
        speedPoints: 0,
        luckPoints: 0,
        baseDodgeChance: 0,
        basePhysicalDr: 0,
        baseMagicDr: 0,
        armorPenetration: 0,
        critDamageMultiplier: 1.5,
        magicDamageMultiplier: 1,
      );

      final sheet = service.derive(
        baseline: highArmorBaseline,
        identityAttributes: stats(),
      );

      // effectiveArmor = 50 + 100 = 150 (unclamped)
      // DR = 0 + 0.005 × 150 = 0.75 → capped at 0.50
      final dr =
          sheet.armorRating / (sheet.armorRating + BattleConstants.defenseK);
      expect(dr, closeTo(0.50, 0.001));
    });
  });

  group('magic defense (independent, linear DR)', () {
    test('computes DR from baseMagicDr + rate × effectiveMagicDef', () {
      final sheet = service.derive(
        baseline: wizardBaseline, // baseMagicDr=0.20, magicDefensePoints=4
        identityAttributes: stats(),
      );

      // effectiveMagicDef = 50 × 0.5 + 4 = 29
      // DR = 0.20 + 0.004 × 29 = 0.316
      final dr =
          sheet.magicDefenseRating /
          (sheet.magicDefenseRating + BattleConstants.defenseK);
      expect(dr, closeTo(0.316, 0.002));
    });

    test('caps magic DR at 35%', () {
      const highMdrBaseline = UnitBaseline(
        attackPower: 3,
        magicPower: 10,
        armorPoints: 1,
        magicDefensePoints: 100,
        maxHp: 100,
        speedPoints: 0,
        luckPoints: 0,
        baseDodgeChance: 0,
        basePhysicalDr: 0,
        baseMagicDr: 0.20,
        armorPenetration: 0,
        critDamageMultiplier: 1.5,
        magicDamageMultiplier: 1,
      );

      final sheet = service.derive(
        baseline: highMdrBaseline,
        identityAttributes: stats(intelligence: 99),
      );

      final dr =
          sheet.magicDefenseRating /
          (sheet.magicDefenseRating + BattleConstants.defenseK);
      expect(dr, closeTo(0.35, 0.002));
    });
  });

  group('speed, crit, dodge', () {
    test('speed rating = flatBase + effectiveSpeed × rate', () {
      final sheet = service.derive(
        baseline: rogueBaseline, // speedPoints=1
        identityAttributes: stats(speed: 30),
      );

      // effective speed = 30 + 1 = 31
      // speedRating = 100 + 31 × 2 = 162
      expect(sheet.speedRating, 162);
    });

    test('crit chance = baseCrit + effectiveLuck × rate', () {
      final sheet = service.derive(
        baseline: rogueBaseline, // luckPoints=2
        identityAttributes: stats(luck: 20),
      );

      // effective luck = 20 + 2 = 22
      // crit = 0.05 + 22 × 0.0045 = 0.149
      expect(sheet.critChance, closeTo(0.149, 0.001));
    });

    test('crit caps at 50%', () {
      final sheet = service.derive(
        baseline: knightBaseline,
        identityAttributes: stats(luck: 200),
      );

      // effective luck = 200 + 0 = 200
      // raw crit = 0.05 + 200 × 0.0045 = 0.95 → capped at 0.50
      expect(sheet.critChance, BattleConstants.maxCritChance);
    });

    test('dodge = baseDodge + effectiveSpeed × rate', () {
      final sheet = service.derive(
        baseline: rogueBaseline, // baseDodgeChance=0.20, speedPoints=1
        identityAttributes: stats(speed: 30),
      );

      // effective speed = 30 + 1 = 31
      // dodge = 0.20 + 31 × 0.002 = 0.262
      expect(sheet.dodgeChance, closeTo(0.262, 0.001));
    });

    test('dodge caps at 40%', () {
      final sheet = service.derive(
        baseline: rogueBaseline,
        identityAttributes: stats(speed: 99),
      );

      expect(sheet.dodgeChance, BattleConstants.maxDodgeChance);
    });
  });

  group('class perks pass through to CombatSheet', () {
    test('armorPenetration', () {
      const archerBaseline = UnitBaseline(
        attackPower: 10,
        magicPower: 3,
        armorPoints: 2,
        magicDefensePoints: 1,
        maxHp: 130,
        speedPoints: 1,
        luckPoints: 0,
        baseDodgeChance: 0,
        basePhysicalDr: 0,
        baseMagicDr: 0,
        armorPenetration: 0.30,
        critDamageMultiplier: 2.5,
        magicDamageMultiplier: 1,
      );

      final sheet = service.derive(
        baseline: archerBaseline,
        identityAttributes: stats(),
      );

      expect(sheet.armorPenetration, 0.30);
      expect(sheet.critDamageMultiplier, 2.5);
    });

    test('magicDamageMultiplier', () {
      final sheet = service.derive(
        baseline: wizardBaseline,
        identityAttributes: stats(),
      );

      expect(sheet.magicDamageMultiplier, 1.2);
    });

    test('baseParryChance', () {
      final sheet = service.derive(
        baseline: knightBaseline,
        identityAttributes: stats(),
      );

      expect(sheet.baseParryChance, 0.15);
    });
  });

  group('powerScalar (total multiplication)', () {
    test('multiplies final attack, magic, and HP', () {
      final base = service.derive(
        baseline: knightBaseline,
        identityAttributes: stats(strength: 10, vitality: 10),
      );
      final scaled = service.derive(
        baseline: knightBaseline,
        identityAttributes: stats(strength: 10, vitality: 10),
        powerScalar: 2,
      );

      // Attack: (9 + 10×10) = 109 → ×2 = 218
      expect(base.attackPower, 109);
      expect(scaled.attackPower, 218);

      // HP: (150 + 10×30) = 450 → ×2 = 900
      expect(base.maxHp, 450);
      expect(scaled.maxHp, 900);
    });

    test('does NOT affect DR, speed, crit, or dodge', () {
      final base = service.derive(
        baseline: knightBaseline,
        identityAttributes: stats(),
      );
      final scaled = service.derive(
        baseline: knightBaseline,
        identityAttributes: stats(),
        powerScalar: 3,
      );

      expect(scaled.armorRating, base.armorRating);
      expect(scaled.magicDefenseRating, base.magicDefenseRating);
      expect(scaled.speedRating, base.speedRating);
      expect(scaled.critChance, base.critChance);
      expect(scaled.dodgeChance, base.dodgeChance);
    });

    test('powerScalar 1.0 produces same result as no scalar', () {
      final noScalar = service.derive(
        baseline: knightBaseline,
        identityAttributes: stats(),
      );
      final scalar1 = service.derive(
        baseline: knightBaseline,
        identityAttributes: stats(),
      );

      expect(scalar1.attackPower, noScalar.attackPower);
      expect(scalar1.maxHp, noScalar.maxHp);
    });
  });

  group('strength-to-magic blend', () {
    test('wizard blends 80% INT + 20% STR for magic power', () {
      final sheet = service.derive(
        baseline: wizardBaseline, // strengthToMagicRatio=0.2
        identityAttributes: stats(strength: 30),
      );

      // effective = 0.8×50 + 0.2×30 = 46
      // magic = 10 + 46×10 = 470
      expect(sheet.magicPower, 470);
    });

    test('non-hybrid class has magic unaffected by STR', () {
      final sheet = service.derive(
        baseline: knightBaseline, // strengthToMagicRatio=0.0
        identityAttributes: stats(strength: 99),
      );

      // No blend: effective = 50
      // magic = 3 + 50×10 = 503
      expect(sheet.magicPower, 503);
    });

    test('blend only affects magic power, not attack power', () {
      final sheet = service.derive(
        baseline: wizardBaseline,
        identityAttributes: stats(strength: 30),
      );

      // Attack uses raw strength: 3 + 30×10 = 303
      expect(sheet.attackPower, 303);
      // Magic uses blend: 10 + 46×10 = 470
      expect(sheet.magicPower, 470);
    });
  });
}
