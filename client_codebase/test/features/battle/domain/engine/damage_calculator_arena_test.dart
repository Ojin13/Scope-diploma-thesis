import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/engine/damage_calculator.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/battle_mode.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope/features/battle/domain/models/damage_type.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/unit_baseline.dart';
import 'package:scope/features/battle/domain/services/combat_sheet_service.dart';

const _baseline = UnitBaseline(
  attackPower: 9,
  magicPower: 3,
  armorPoints: 2,
  magicDefensePoints: 1,
  maxHp: 120,
  speedPoints: 0,
  luckPoints: 0,
  baseDodgeChance: 0,
  basePhysicalDr: 0,
  baseMagicDr: 0,
  armorPenetration: 0,
  critDamageMultiplier: 1.5,
  magicDamageMultiplier: 1,
);

class _FixedRandom implements Random {
  _FixedRandom(this._value);
  final double _value;
  @override
  bool nextBool() => false;
  @override
  double nextDouble() => _value;
  @override
  int nextInt(int max) => 0;
}

BattleCombatStats _stats() => const BattleCombatStats(
  armor: 50,
  strength: 50,
  intelligence: 50,
  speed: 50,
  luck: 50,
  vitality: 50,
);

BattleUnit _unit(String id, BattleUnitSide side, CombatSheet sheet) {
  return BattleUnit(
    id: id,
    name: id,
    imagePath: 'test.png',
    side: side,
    sourceType: BattleUnitType.avatar,
    baseStats: _stats(),
    combatSheet: sheet,
    currentHp: sheet.maxHp,
    maxHp: sheet.maxHp,
    position: FormationPosition.front,
    classAttackConfig: const ClassAttackConfig(),
  );
}

void main() {
  late CombatSheetService combatSheetService;
  late DamageCalculator damageCalculator;
  late BattleUnit attacker;
  late BattleUnit defender;

  setUp(() {
    combatSheetService = CombatSheetService();
    // Fixed random at 0.99 → no crit, no dodge, no parry; variance ~1.0×.
    damageCalculator = DamageCalculator(
      effectSystem: EffectSystem(),
      random: _FixedRandom(0.99),
    );
    final sheet = combatSheetService.derive(
      baseline: _baseline,
      identityAttributes: _stats(),
    );
    attacker = _unit('attacker', BattleUnitSide.player, sheet);
    defender = _unit('defender', BattleUnitSide.enemy, sheet);
  });

  group('Arena damage multiplier', () {
    test(
      'arena mode scales final damage by arenaDamageMultiplier vs dungeon mode',
      () {
        final dungeon = damageCalculator.calculate(
          attacker: attacker,
          defender: defender,
          damageType: DamageType.physical,
          skillMultiplier: 1,
        );
        final arena = damageCalculator.calculate(
          attacker: attacker,
          defender: defender,
          damageType: DamageType.physical,
          skillMultiplier: 1,
          mode: BattleMode.arena,
        );

        expect(dungeon.damage, greaterThan(2));
        final expected =
            (dungeon.damage * BattleConstants.arenaDamageMultiplier).round();
        expect(arena.damage, expected);
      },
    );

    test('dungeon mode is the default and applies no multiplier', () {
      final defaultMode = damageCalculator.calculate(
        attacker: attacker,
        defender: defender,
        damageType: DamageType.physical,
        skillMultiplier: 1,
      );
      final arena = damageCalculator.calculate(
        attacker: attacker,
        defender: defender,
        damageType: DamageType.physical,
        skillMultiplier: 1,
        mode: BattleMode.arena,
      );
      expect(defaultMode.damage, greaterThan(arena.damage));
    });

    test('arena multiplier still respects the minimum damage floor', () {
      // Force tiny raw damage with skillMultiplier 0 → arena 0.5×
      // would still floor to minimumDamage (1).
      final arena = damageCalculator.calculate(
        attacker: attacker,
        defender: defender,
        damageType: DamageType.physical,
        skillMultiplier: 0,
        mode: BattleMode.arena,
      );
      expect(arena.damage, greaterThanOrEqualTo(BattleConstants.minimumDamage));
    });
  });
}
