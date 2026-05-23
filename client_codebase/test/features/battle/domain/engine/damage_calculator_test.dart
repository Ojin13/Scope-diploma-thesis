import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/engine/damage_calculator.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope/features/battle/domain/models/damage_type.dart';
import 'package:scope/features/battle/domain/models/effect_registry.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';

BattleUnit _createUnit({
  String id = 'unit-1',
  int attackPower = 100,
  int magicPower = 100,
  int armorRating = 0,
  int magicDefenseRating = 0,
  int maxHp = 100,
  int speedRating = 100,
  double critChance = 0,
  double dodgeChance = 0,
  double armorPenetration = 0.0,
  double critDamageMultiplier = 1.5,
  double magicDamageMultiplier = 1.0,
  BattleUnitSide side = BattleUnitSide.player,
}) {
  return BattleUnit(
    id: id,
    name: 'Test Unit',
    imagePath: 'test.png',
    side: side,
    sourceType: BattleUnitType.soldier,
    baseStats: const BattleCombatStats(
      armor: 10,
      strength: 10,
      intelligence: 10,
      speed: 10,
      luck: 10,
      vitality: 10,
    ),
    combatSheet: CombatSheet(
      attackPower: attackPower,
      magicPower: magicPower,
      armorRating: armorRating,
      magicDefenseRating: magicDefenseRating,
      maxHp: maxHp,
      speedRating: speedRating,
      critChance: critChance,
      dodgeChance: dodgeChance,
      armorPenetration: armorPenetration,
      critDamageMultiplier: critDamageMultiplier,
      magicDamageMultiplier: magicDamageMultiplier,
    ),
    currentHp: maxHp,
    maxHp: maxHp,
    position: FormationPosition.front,
    classAttackConfig: const ClassAttackConfig(),
  );
}

class _FixedRandom implements Random {
  _FixedRandom(this._value);

  final double _value;

  @override
  double nextDouble() => _value;

  @override
  int nextInt(int max) => 0;

  @override
  bool nextBool() => false;
}

void main() {
  group('DamageCalculator', () {
    group('raw damage', () {
      test('physical damage uses attackPower', () {
        final attacker = _createUnit(attackPower: 500);
        final defender = _createUnit();

        final context = DamageContext(
          effectSystem: EffectSystem(),
          attacker: attacker,
          defender: defender,
          damageType: DamageType.physical,
          skillMultiplier: 1.2,
          random: Random(0),
        );

        final result = RawDamageCalculator().modify(0, context);
        expect(result, 600);
      });

      test('magical damage uses magicPower', () {
        final attacker = _createUnit(magicPower: 420);
        final defender = _createUnit();

        final context = DamageContext(
          effectSystem: EffectSystem(),
          attacker: attacker,
          defender: defender,
          damageType: DamageType.magical,
          skillMultiplier: 0.5,
          random: Random(0),
        );

        final result = RawDamageCalculator().modify(0, context);
        expect(result, 210);
      });

      test('wizard spell amplification multiplies magic damage by 1.2x', () {
        final attacker = _createUnit(
          magicPower: 500,
          magicDamageMultiplier: 1.2,
        );
        final defender = _createUnit();

        final context = DamageContext(
          effectSystem: EffectSystem(),
          attacker: attacker,
          defender: defender,
          damageType: DamageType.magical,
          skillMultiplier: 1,
          random: Random(0),
        );

        final result = RawDamageCalculator().modify(0, context);
        // 500 * 1.0 = 500, then * 1.2 = 600
        expect(result, 600);
      });

      test('spell amplification does not affect physical damage', () {
        final attacker = _createUnit(
          attackPower: 500,
          magicDamageMultiplier: 1.2,
        );
        final defender = _createUnit();

        final context = DamageContext(
          effectSystem: EffectSystem(),
          attacker: attacker,
          defender: defender,
          damageType: DamageType.physical,
          skillMultiplier: 1,
          random: Random(0),
        );

        final result = RawDamageCalculator().modify(0, context);
        // Physical damage is NOT amplified by magicDamageMultiplier.
        expect(result, 500);
      });

      test(
        'default magicDamageMultiplier (1.0) does not change magic damage',
        () {
          final attacker = _createUnit(magicPower: 500);
          final defender = _createUnit();

          final context = DamageContext(
            effectSystem: EffectSystem(),
            attacker: attacker,
            defender: defender,
            damageType: DamageType.magical,
            skillMultiplier: 1,
            random: Random(0),
          );

          final result = RawDamageCalculator().modify(0, context);
          expect(result, 500);
        },
      );
    });

    group('defense reduction', () {
      test('physical uses armorRating with K=5000', () {
        final attacker = _createUnit();
        final defender = _createUnit(armorRating: 1500);

        final context = DamageContext(
          effectSystem: EffectSystem(),
          attacker: attacker,
          defender: defender,
          damageType: DamageType.physical,
          skillMultiplier: 1,
          random: Random(0),
        );

        final reduced = DefenseReductionModifier().modify(1000, context);
        // 1000 * (1 - 1500/(1500+5000)) = 769.23 -> 769
        expect(reduced, 769);
      });

      test('magical uses magicDefenseRating with K=5000', () {
        final attacker = _createUnit();
        final defender = _createUnit(magicDefenseRating: 1200);

        final context = DamageContext(
          effectSystem: EffectSystem(),
          attacker: attacker,
          defender: defender,
          damageType: DamageType.magical,
          skillMultiplier: 1,
          random: Random(0),
        );

        final reduced = DefenseReductionModifier().modify(1000, context);
        // 1000 * (1 - 1200/(1200+5000)) = 806.45 -> 806
        expect(reduced, 806);
      });

      test('split mitigation produces different outcomes for same target', () {
        final attacker = _createUnit(attackPower: 1200, magicPower: 1200);
        final defender = _createUnit(
          armorRating: 2000,
          magicDefenseRating: 300,
        );

        final calculator = DamageCalculator(
          effectSystem: EffectSystem(),
          random: _FixedRandom(0.99),
        );

        final physical = calculator.calculate(
          attacker: attacker,
          defender: defender,
          damageType: DamageType.physical,
          skillMultiplier: 1,
        );
        final magical = calculator.calculate(
          attacker: attacker,
          defender: defender,
          damageType: DamageType.magical,
          skillMultiplier: 1,
        );

        expect(physical.damage, lessThan(magical.damage));
      });
    });

    group('damage variance', () {
      test('applies variance between 0.8x and 1.0x based on random roll', () {
        final attacker = _createUnit(attackPower: 1000);
        final defender = _createUnit();

        final lowRoll = DamageContext(
          effectSystem: EffectSystem(),
          attacker: attacker,
          defender: defender,
          damageType: DamageType.physical,
          skillMultiplier: 1,
          random: _FixedRandom(0),
        );
        final highRoll = DamageContext(
          effectSystem: EffectSystem(),
          attacker: attacker,
          defender: defender,
          damageType: DamageType.physical,
          skillMultiplier: 1,
          random: _FixedRandom(1),
        );

        final modifier = DamageVarianceModifier();

        // roll=0 -> factor=0.8 -> 1000*0.8=800
        expect(modifier.modify(1000, lowRoll), 800);
        // roll=1 -> factor=1.0 -> 1000*1.0=1000
        expect(modifier.modify(1000, highRoll), 1000);
      });

      test('mid-range roll produces expected value', () {
        final attacker = _createUnit(attackPower: 500);
        final defender = _createUnit();

        final context = DamageContext(
          effectSystem: EffectSystem(),
          attacker: attacker,
          defender: defender,
          damageType: DamageType.physical,
          skillMultiplier: 1,
          random: _FixedRandom(0.5),
        );

        final modifier = DamageVarianceModifier();

        // roll=0.5 -> factor=0.9 -> 500*0.9=450
        expect(modifier.modify(500, context), 450);
      });
    });

    group('crit and dodge', () {
      test('critical hit uses combatSheet critChance', () {
        final attacker = _createUnit(critChance: 0.20);
        final defender = _createUnit();

        final context = DamageContext(
          effectSystem: EffectSystem(),
          attacker: attacker,
          defender: defender,
          damageType: DamageType.physical,
          skillMultiplier: 1,
          random: _FixedRandom(0.10),
        );

        final modified = CriticalHitModifier().modify(100, context);
        expect(context.isCritical, isTrue);
        expect(modified, 150);
      });

      test('dodge uses combatSheet dodgeChance', () {
        final attacker = _createUnit();
        final defender = _createUnit(dodgeChance: 0.25);

        final context = DamageContext(
          effectSystem: EffectSystem(),
          attacker: attacker,
          defender: defender,
          damageType: DamageType.physical,
          skillMultiplier: 1,
          random: _FixedRandom(0.20),
        );

        final modified = DodgeModifier().modify(300, context);
        expect(context.wasDodged, isTrue);
        expect(modified, 0);
      });
    });

    group('armor penetration', () {
      test('reduces effective physical armor by penetration fraction', () {
        final attacker = _createUnit(armorPenetration: 0.30);
        final defender = _createUnit(armorRating: 1500);

        final context = DamageContext(
          effectSystem: EffectSystem(),
          attacker: attacker,
          defender: defender,
          damageType: DamageType.physical,
          skillMultiplier: 1,
          random: Random(0),
        );

        final reduced = DefenseReductionModifier().modify(1000, context);
        // Effective armor = 1500 * (1 - 0.30) = 1050
        // 1000 * (1 - 1050/(1050+5000)) = 1000 * (1 - 0.1736) = 826.4 -> 826
        expect(reduced, 826);
      });

      test('zero penetration does not change defense reduction', () {
        final attacker = _createUnit();
        final defender = _createUnit(armorRating: 1500);

        final context = DamageContext(
          effectSystem: EffectSystem(),
          attacker: attacker,
          defender: defender,
          damageType: DamageType.physical,
          skillMultiplier: 1,
          random: Random(0),
        );

        final reduced = DefenseReductionModifier().modify(1000, context);
        // 1000 * (1 - 1500/(1500+5000)) = 769.23 -> 769
        expect(reduced, 769);
      });

      test('does not apply penetration to magical damage', () {
        final attacker = _createUnit(armorPenetration: 0.30);
        final defender = _createUnit(magicDefenseRating: 1500);

        final context = DamageContext(
          effectSystem: EffectSystem(),
          attacker: attacker,
          defender: defender,
          damageType: DamageType.magical,
          skillMultiplier: 1,
          random: Random(0),
        );

        final reduced = DefenseReductionModifier().modify(1000, context);
        // Penetration should not affect magical defense.
        // 1000 * (1 - 1500/(1500+5000)) = 769.23 -> 769
        expect(reduced, 769);
      });
    });

    group('enhanced crit damage', () {
      test('uses per-unit crit damage multiplier', () {
        final attacker = _createUnit(
          critChance: 1,
          critDamageMultiplier: 2.5,
        );
        final defender = _createUnit();

        final context = DamageContext(
          effectSystem: EffectSystem(),
          attacker: attacker,
          defender: defender,
          damageType: DamageType.physical,
          skillMultiplier: 1,
          random: _FixedRandom(0),
        );

        final modified = CriticalHitModifier().modify(100, context);
        expect(context.isCritical, isTrue);
        expect(modified, 250);
      });

      test('default crit multiplier produces 1.5x', () {
        final attacker = _createUnit(critChance: 1);
        final defender = _createUnit();

        final context = DamageContext(
          effectSystem: EffectSystem(),
          attacker: attacker,
          defender: defender,
          damageType: DamageType.physical,
          skillMultiplier: 1,
          random: _FixedRandom(0),
        );

        final modified = CriticalHitModifier().modify(100, context);
        expect(context.isCritical, isTrue);
        expect(modified, 150);
      });
    });

    group('pipeline', () {
      test('enforces minimum damage floor when not dodged', () {
        final attacker = _createUnit(attackPower: 1);
        final defender = _createUnit(armorRating: 50000);

        final calculator = DamageCalculator(
          effectSystem: EffectSystem(),
          random: _FixedRandom(0.99),
        );

        final result = calculator.calculate(
          attacker: attacker,
          defender: defender,
          damageType: DamageType.physical,
          skillMultiplier: 1,
        );

        expect(result.wasDodged, isFalse);
        expect(result.damage, 1);
      });

      test('dodged hit stays at 0 (minimum damage not applied)', () {
        final attacker = _createUnit(attackPower: 900);
        final defender = _createUnit(dodgeChance: 1);

        final calculator = DamageCalculator(
          effectSystem: EffectSystem(),
          random: _FixedRandom(0),
        );

        final result = calculator.calculate(
          attacker: attacker,
          defender: defender,
          damageType: DamageType.physical,
          skillMultiplier: 1,
        );

        expect(result.wasDodged, isTrue);
        expect(result.damage, 0);
      });

      test('applies damage reduction after defense mitigation', () {
        final effectSystem = EffectSystem();
        final attacker = _createUnit(attackPower: 1000);
        final defenderWithReduction = effectSystem.applyEffect(
          _createUnit(),
          const ActiveEffect(
            id: 'shield-wall',
            sourceSkillId: EffectRegistry.shieldWallId,
            sourceUnitId: 'caster',
            category: EffectCategory.buff,
            statTarget: StatType.damageReduction,
            modType: ModifierType.percent,
            magnitude: 0.5,
            remainingTurns: 1,
            stackBehavior: StackBehavior.refreshDuration,
            isDispellable: true,
          ),
        );

        final calculator = DamageCalculator(
          effectSystem: effectSystem,
          random: _FixedRandom(0.99),
        );

        final result = calculator.calculate(
          attacker: attacker,
          defender: defenderWithReduction,
          damageType: DamageType.physical,
          skillMultiplier: 1,
        );

        // Raw 1000 -> variance (×0.998) => 998 -> defense (0) => 998
        // -> DR 50% => 499.
        expect(result.damage, 499);
      });
    });
  });
}
