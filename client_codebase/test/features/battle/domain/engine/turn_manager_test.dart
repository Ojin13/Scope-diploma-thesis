import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/engine/turn_manager.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';

BattleUnit _unit({
  required String id,
  int speedRating = 100,
  double ticksRemaining = 0,
  BattleUnitSide side = BattleUnitSide.player,
  int currentHp = 100,
  List<ActiveEffect> activeEffects = const [],
}) {
  return BattleUnit(
    id: id,
    name: id,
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
      attackPower: 100,
      magicPower: 100,
      armorRating: 100,
      magicDefenseRating: 50,
      maxHp: 100,
      speedRating: speedRating,
      critChance: 0.1,
      dodgeChance: 0.1,
    ),
    currentHp: currentHp,
    maxHp: 100,
    position: FormationPosition.front,
    ticksRemaining: ticksRemaining,
    activeEffects: activeEffects,
    classAttackConfig: const ClassAttackConfig(),
  );
}

ActiveEffect _speedEffect(double magnitude) {
  return ActiveEffect(
    id: 'speed_$magnitude',
    sourceSkillId: 'skill',
    sourceUnitId: 'caster',
    category: EffectCategory.buff,
    modType: ModifierType.percent,
    magnitude: magnitude,
    remainingTurns: 2,
    stackBehavior: StackBehavior.refreshDuration,
    isDispellable: true,
    statTarget: StatType.speed,
  );
}

void main() {
  late TurnManager turnManager;
  late EffectSystem effectSystem;

  setUp(() {
    turnManager = TurnManager();
    effectSystem = EffectSystem();
  });

  group('calculateTickCost', () {
    test('uses baseTicks / speedRating', () {
      final unit = _unit(id: 'u');

      final cost = turnManager.calculateTickCost(unit, effectSystem);
      // 10000 / 100 = 100.0
      expect(cost, 100.0);
    });

    test('applies speed buffs on derived speed layer', () {
      final unit = _unit(
        id: 'u',
        activeEffects: [_speedEffect(0.5)],
      );

      final cost = turnManager.calculateTickCost(unit, effectSystem);
      // 100 * 1.5 = 150 -> 10000/150 = 66.666...
      expect(cost, closeTo(66.667, 0.01));
    });

    test('applies speed debuffs on derived speed layer', () {
      final unit = _unit(
        id: 'u',
        activeEffects: [_speedEffect(-0.5)],
      );

      final cost = turnManager.calculateTickCost(unit, effectSystem);
      // 100 * 0.5 = 50 -> 10000/50 = 200.0
      expect(cost, 200.0);
    });
  });

  group('turn ordering', () {
    test('finds unit with lowest ticks remaining', () {
      final units = {
        'a': _unit(id: 'a', ticksRemaining: 120),
        'b': _unit(id: 'b', ticksRemaining: 30),
      };

      expect(turnManager.findNextUnit(units)?.id, 'b');
    });

    test('tiebreaker prefers player side then id', () {
      final units = {
        'enemy': _unit(
          id: 'enemy',
          side: BattleUnitSide.enemy,
          ticksRemaining: 20,
        ),
        'player': _unit(id: 'player', ticksRemaining: 20),
      };

      expect(turnManager.findNextUnit(units)?.id, 'player');
    });

    test('advanceTicks updates only alive units', () {
      final units = {
        'alive': _unit(id: 'alive', ticksRemaining: 100),
        'dead': _unit(id: 'dead', ticksRemaining: 50, currentHp: 0),
      };

      final updated = turnManager.advanceTicks(units, 40);
      expect(updated['alive']?.ticksRemaining, 60.0);
      expect(updated['dead']?.ticksRemaining, 50.0);
    });
  });

  group('preview', () {
    test('faster unit appears more often in preview', () {
      final fast = _unit(id: 'fast', speedRating: 200, ticksRemaining: 50);
      final slow = _unit(id: 'slow', ticksRemaining: 100);

      final preview = turnManager.generatePreview(
        {'fast': fast, 'slow': slow},
        effectSystem,
        count: 8,
      );

      final fastTurns = preview.where((entry) => entry.unitId == 'fast').length;
      final slowTurns = preview.where((entry) => entry.unitId == 'slow').length;
      expect(fastTurns, greaterThan(slowTurns));
    });

    test('equal ticks use tiebreaker (player before enemy)', () {
      final player = _unit(id: 'p', ticksRemaining: 100);
      final enemy = _unit(
        id: 'e',
        side: BattleUnitSide.enemy,
        ticksRemaining: 100,
      );

      final preview = turnManager.generatePreview(
        {'p': player, 'e': enemy},
        effectSystem,
        count: 1,
      );

      expect(preview.single.unitId, 'p');
    });
  });

  group('recalculateTicksOnSpeedChange', () {
    test('rescales proportionally', () {
      final result = turnManager.recalculateTicksOnSpeedChange(120, 100, 200);
      expect(result, 60);
    });

    test('returns original value when speeds are invalid', () {
      final result = turnManager.recalculateTicksOnSpeedChange(120, 0, 200);
      expect(result, 120);
    });
  });
}
