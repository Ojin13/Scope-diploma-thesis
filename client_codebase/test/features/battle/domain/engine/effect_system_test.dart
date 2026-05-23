import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/battle_event.dart';
import 'package:scope/features/battle/domain/models/battle_state.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/effect_registry.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';
import 'package:scope/features/battle/domain/models/trigger_types.dart';
import 'package:scope/features/battle/domain/models/unit_baseline.dart';
import 'package:scope/features/battle/domain/services/combat_sheet_service.dart';

final _combatSheetService = CombatSheetService();

const _defaultBaseline = UnitBaseline(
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

const _baseStats = BattleCombatStats(
  armor: 10,
  strength: 15,
  intelligence: 8,
  speed: 12,
  luck: 5,
  vitality: 20,
);

BattleUnit _createUnit({
  String id = 'unit-1',
  BattleUnitSide side = BattleUnitSide.player,
  int currentHp = 50,
  List<ActiveEffect> activeEffects = const [],
}) {
  return BattleUnit(
    id: id,
    name: 'Test Unit',
    imagePath: 'test.png',
    side: side,
    sourceType: BattleUnitType.soldier,
    baseStats: _baseStats,
    combatSheet: _combatSheetService.derive(
      baseline: _defaultBaseline,
      identityAttributes: _baseStats,
    ),
    currentHp: currentHp,
    maxHp: 50,
    position: FormationPosition.front,
    classAttackConfig: const ClassAttackConfig(),
    activeEffects: activeEffects,
  );
}

ActiveEffect _createEffect({
  String id = 'test_effect',
  EffectCategory category = EffectCategory.buff,
  int remainingTurns = 3,
  StackBehavior stackBehavior = StackBehavior.refreshDuration,
  StatType? statTarget,
  ModifierType modType = ModifierType.percent,
  double magnitude = 0.0,
}) {
  return ActiveEffect(
    id: id,
    sourceSkillId: 'skill_$id',
    sourceUnitId: 'caster-1',
    category: category,
    remainingTurns: remainingTurns,
    stackBehavior: stackBehavior,
    statTarget: statTarget,
    modType: modType,
    magnitude: magnitude,
    isDispellable: true,
  );
}

BattleState _createSingleUnitState(BattleUnit unit) {
  return BattleState(
    phase: BattlePhase.turnStart,
    units: {unit.id: unit},
    playerUnitIds: [unit.id],
    enemyUnitIds: [],
    activeUnitId: unit.id,
  );
}

void main() {
  late EffectSystem effectSystem;

  setUp(() {
    effectSystem = EffectSystem();
  });

  group('EffectSystem', () {
    group('resolveTriggers', () {
      test('returns empty list for turnStart trigger', () {
        final unit = _createUnit();
        final context = TriggerContext(
          sourceUnit: unit,
          state: _createSingleUnitState(unit),
        );

        final events = effectSystem.resolveTriggers(
          TriggerType.turnStart,
          context,
        );

        expect(events, isEmpty);
      });

      test('returns empty list for postDamage trigger', () {
        final unit = _createUnit();
        final context = TriggerContext(
          sourceUnit: unit,
          state: _createSingleUnitState(unit),
          damageDealt: 10,
        );

        final events = effectSystem.resolveTriggers(
          TriggerType.postDamage,
          context,
        );

        expect(events, isEmpty);
      });

      test('returns empty list for onDeath trigger', () {
        final unit = _createUnit();
        final context = TriggerContext(
          sourceUnit: unit,
          state: _createSingleUnitState(unit),
        );

        final events = effectSystem.resolveTriggers(
          TriggerType.onDeath,
          context,
        );

        expect(events, isEmpty);
      });
    });

    group('shouldSkipTurn', () {
      test('returns false with no active effects', () {
        final unit = _createUnit();
        expect(effectSystem.shouldSkipTurn(unit), isFalse);
      });

      test('returns true with crowdControl effect present', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: 'bribed',
              category: EffectCategory.crowdControl,
            ),
          ],
        );

        expect(effectSystem.shouldSkipTurn(unit), isTrue);
      });

      test('returns false with only buff effects', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: EffectRegistry.warCryId,
              statTarget: StatType.strength,
              magnitude: 0.20,
            ),
          ],
        );

        expect(effectSystem.shouldSkipTurn(unit), isFalse);
      });

      test('returns false with only debuff effects', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: 'weaken',
              category: EffectCategory.debuff,
              statTarget: StatType.armor,
              magnitude: -0.30,
            ),
          ],
        );

        expect(effectSystem.shouldSkipTurn(unit), isFalse);
      });
    });

    group('getEffectiveStat', () {
      test('returns base armor value with no effects', () {
        final unit = _createUnit();
        expect(
          effectSystem.getEffectiveStat(StatType.armor, unit),
          unit.combatSheet.armorRating,
        );
      });

      test('returns base damage value with no effects', () {
        final unit = _createUnit();
        expect(
          effectSystem.getEffectiveStat(StatType.strength, unit),
          unit.combatSheet.attackPower,
        );
      });

      test('returns base intelligence value with no effects', () {
        final unit = _createUnit();
        expect(
          effectSystem.getEffectiveStat(StatType.intelligence, unit),
          unit.combatSheet.magicPower,
        );
      });

      test('returns base speed value with no effects', () {
        final unit = _createUnit();
        expect(
          effectSystem.getEffectiveStat(StatType.speed, unit),
          unit.combatSheet.speedRating,
        );
      });

      test('returns 0 for luck (handled by getEffectiveCritChance)', () {
        final unit = _createUnit();
        expect(effectSystem.getEffectiveStat(StatType.luck, unit), 0);
      });

      test('returns 0 for vitality (handled by getEffectiveMaxHp)', () {
        final unit = _createUnit();
        expect(effectSystem.getEffectiveStat(StatType.vitality, unit), 0);
      });

      test('+20% damage buff increases damage by 20%', () {
        final baseUnit = _createUnit();
        final base = baseUnit.combatSheet.attackPower;
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: EffectRegistry.warCryId,
              statTarget: StatType.strength,
              magnitude: 0.20,
            ),
          ],
        );

        expect(
          effectSystem.getEffectiveStat(StatType.strength, unit),
          (base * 1.20).round(),
        );
      });

      test('-30% armor debuff reduces armor by 30%', () {
        final baseUnit = _createUnit();
        final base = baseUnit.combatSheet.armorRating;
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: 'armor_break',
              category: EffectCategory.debuff,
              statTarget: StatType.armor,
              magnitude: -0.30,
            ),
          ],
        );

        expect(
          effectSystem.getEffectiveStat(StatType.armor, unit),
          (base * 0.70).round(),
        );
      });

      test('multiple effects on same stat stack additively', () {
        final baseUnit = _createUnit();
        final base = baseUnit.combatSheet.attackPower;
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: EffectRegistry.warCryId,
              statTarget: StatType.strength,
              magnitude: 0.20,
            ),
            _createEffect(
              id: 'inspire',
              statTarget: StatType.strength,
              magnitude: 0.10,
            ),
          ],
        );

        // +20% and +10% = +30% net
        expect(
          effectSystem.getEffectiveStat(StatType.strength, unit),
          (base * 1.30).round(),
        );
      });

      test('effects on different stats do not interfere', () {
        final baseUnit = _createUnit();
        // +20% damage buff should not affect armor
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: EffectRegistry.warCryId,
              statTarget: StatType.strength,
              magnitude: 0.20,
            ),
          ],
        );

        // Armor should remain at base combatSheet value
        expect(
          effectSystem.getEffectiveStat(StatType.armor, unit),
          baseUnit.combatSheet.armorRating,
        );
        // Damage should be buffed by +20%
        expect(
          effectSystem.getEffectiveStat(StatType.strength, unit),
          (baseUnit.combatSheet.attackPower * 1.20).round(),
        );
      });

      test('buff and debuff on same stat stack additively', () {
        final baseUnit = _createUnit();
        final base = baseUnit.combatSheet.armorRating;
        // +20% buff and -50% debuff = -30% net
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: 'fortify',
              statTarget: StatType.armor,
              magnitude: 0.20,
            ),
            _createEffect(
              id: 'armor_shred',
              category: EffectCategory.debuff,
              statTarget: StatType.armor,
              magnitude: -0.50,
            ),
          ],
        );

        expect(
          effectSystem.getEffectiveStat(StatType.armor, unit),
          (base * 0.70).round(),
        );
      });
    });

    group('getEffectiveCritChance', () {
      test('returns base crit chance with no effects', () {
        final unit = _createUnit();
        expect(
          effectSystem.getEffectiveCritChance(unit),
          unit.combatSheet.critChance,
        );
      });

      test('+20% luck buff increases crit chance by 20%', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: 'lucky_charm',
              statTarget: StatType.luck,
              magnitude: 0.20,
            ),
          ],
        );

        final expected = unit.combatSheet.critChance * 1.20;
        expect(effectSystem.getEffectiveCritChance(unit), expected);
      });

      test('-50% luck debuff reduces crit chance by 50%', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: 'unlucky',
              category: EffectCategory.debuff,
              statTarget: StatType.luck,
              magnitude: -0.50,
            ),
          ],
        );

        final expected = unit.combatSheet.critChance * 0.50;
        expect(effectSystem.getEffectiveCritChance(unit), expected);
      });

      test('crit chance is capped at maxCritChance', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: 'mega_luck',
              statTarget: StatType.luck,
              magnitude: 50,
            ),
          ],
        );

        expect(
          effectSystem.getEffectiveCritChance(unit),
          BattleConstants.maxCritChance,
        );
      });

      test('crit chance does not go below 0', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: 'cursed',
              category: EffectCategory.debuff,
              statTarget: StatType.luck,
              magnitude: -2,
            ),
          ],
        );

        expect(effectSystem.getEffectiveCritChance(unit), 0.0);
      });
    });

    group('getEffectiveMaxHp', () {
      test('returns base max HP with no effects', () {
        final unit = _createUnit();
        expect(
          effectSystem.getEffectiveMaxHp(unit),
          unit.combatSheet.maxHp,
        );
      });

      test('+20% vitality buff increases max HP by 20%', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: 'fortitude',
              statTarget: StatType.vitality,
              magnitude: 0.20,
            ),
          ],
        );

        final expected = (unit.combatSheet.maxHp * 1.20).round();
        expect(effectSystem.getEffectiveMaxHp(unit), expected);
      });

      test('-30% vitality debuff reduces max HP by 30%', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: 'wither',
              category: EffectCategory.debuff,
              statTarget: StatType.vitality,
              magnitude: -0.30,
            ),
          ],
        );

        final expected = (unit.combatSheet.maxHp * 0.70).round();
        expect(effectSystem.getEffectiveMaxHp(unit), expected);
      });

      test('multiple vitality effects stack additively', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: 'fortitude',
              statTarget: StatType.vitality,
              magnitude: 0.20,
            ),
            _createEffect(
              id: 'endurance',
              statTarget: StatType.vitality,
              magnitude: 0.10,
            ),
          ],
        );

        final expected = (unit.combatSheet.maxHp * 1.30).round();
        expect(effectSystem.getEffectiveMaxHp(unit), expected);
      });

      test('non-vitality effects do not affect max HP', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: EffectRegistry.warCryId,
              statTarget: StatType.strength,
              magnitude: 0.20,
            ),
          ],
        );

        expect(
          effectSystem.getEffectiveMaxHp(unit),
          unit.combatSheet.maxHp,
        );
      });
    });

    group('applyEffect', () {
      test('new effect added to empty activeEffects', () {
        final unit = _createUnit();
        final effect = _createEffect(
          id: EffectRegistry.warCryId,
          statTarget: StatType.strength,
          magnitude: 0.20,
        );

        final updated = effectSystem.applyEffect(unit, effect);

        expect(updated.activeEffects, hasLength(1));
        expect(updated.activeEffects.first.id, EffectRegistry.warCryId);
        expect(updated.activeEffects.first.magnitude, 0.20);
        expect(updated.activeEffects.first.remainingTurns, 3);
      });

      test(
        'duplicate effect with refreshDuration refreshes the duration',
        () {
          final existingEffect = _createEffect(
            id: EffectRegistry.warCryId,
            statTarget: StatType.strength,
            magnitude: 0.20,
            remainingTurns: 1,
          );
          final unit = _createUnit(activeEffects: [existingEffect]);

          final refreshedEffect = _createEffect(
            id: EffectRegistry.warCryId,
            statTarget: StatType.strength,
            magnitude: 0.20,
          );

          final updated = effectSystem.applyEffect(unit, refreshedEffect);

          expect(updated.activeEffects, hasLength(1));
          expect(updated.activeEffects.first.id, EffectRegistry.warCryId);
          expect(updated.activeEffects.first.remainingTurns, 3);
        },
      );

      test('different effect IDs coexist', () {
        final existingEffect = _createEffect(
          id: EffectRegistry.warCryId,
          statTarget: StatType.strength,
          magnitude: 0.20,
        );
        final unit = _createUnit(activeEffects: [existingEffect]);

        final newEffect = _createEffect(
          id: 'fortify',
          statTarget: StatType.armor,
          magnitude: 0.15,
        );

        final updated = effectSystem.applyEffect(unit, newEffect);

        expect(updated.activeEffects, hasLength(2));
        expect(updated.activeEffects[0].id, EffectRegistry.warCryId);
        expect(updated.activeEffects[1].id, 'fortify');
      });

      test('does not mutate the original unit', () {
        final unit = _createUnit();
        final effect = _createEffect(id: EffectRegistry.warCryId);

        final updated = effectSystem.applyEffect(unit, effect);

        expect(unit.activeEffects, isEmpty);
        expect(updated.activeEffects, hasLength(1));
      });
    });

    group('getTauntTarget', () {
      test('returns taunting unit when one has active taunt effect', () {
        final taunter = _createUnit(
          id: 'taunter',
          side: BattleUnitSide.enemy,
          activeEffects: [
            _createEffect(
              id: EffectRegistry.tauntId,
              remainingTurns: 2,
            ),
          ],
        );
        final other = _createUnit(
          id: 'other',
          side: BattleUnitSide.enemy,
        );

        final result = effectSystem.getTauntTarget([taunter, other]);

        expect(result, isNotNull);
        expect(result!.id, 'taunter');
      });

      test('returns null when no taunt effects', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: EffectRegistry.warCryId,
              statTarget: StatType.strength,
              magnitude: 0.20,
            ),
          ],
        );

        final result = effectSystem.getTauntTarget([unit]);

        expect(result, isNull);
      });

      test('ignores dead units with taunt', () {
        final deadTaunter = _createUnit(
          id: 'dead-taunter',
          currentHp: 0,
          activeEffects: [
            _createEffect(
              id: EffectRegistry.tauntId,
              remainingTurns: 2,
            ),
          ],
        );
        final aliveUnit = _createUnit(id: 'alive-unit');

        final result = effectSystem.getTauntTarget([deadTaunter, aliveUnit]);

        expect(result, isNull);
      });

      test('returns first alive taunter when multiple have taunt', () {
        final taunterA = _createUnit(
          id: 'taunter-a',
          activeEffects: [
            _createEffect(id: EffectRegistry.tauntId),
          ],
        );
        final taunterB = _createUnit(
          id: 'taunter-b',
          activeEffects: [
            _createEffect(id: EffectRegistry.tauntId),
          ],
        );

        final result = effectSystem.getTauntTarget([taunterA, taunterB]);

        expect(result, isNotNull);
        expect(result!.id, 'taunter-a');
      });

      test('returns null for empty unit list', () {
        final result = effectSystem.getTauntTarget([]);

        expect(result, isNull);
      });
    });

    group('getDamageReductionPercent', () {
      test('returns 0 with no effects', () {
        final unit = _createUnit();
        expect(effectSystem.getDamageReductionPercent(unit), 0.0);
      });

      test('returns correct value for single DR effect', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: EffectRegistry.shieldWallId,
              statTarget: StatType.damageReduction,
              magnitude: 0.50,
            ),
          ],
        );
        expect(effectSystem.getDamageReductionPercent(unit), 0.50);
      });

      test('stacks additively from multiple DR effects', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: EffectRegistry.shieldWallId,
              statTarget: StatType.damageReduction,
              magnitude: 0.50,
            ),
            _createEffect(
              id: 'hire_bodyguard',
              statTarget: StatType.damageReduction,
              magnitude: 0.40,
            ),
          ],
        );
        // 0.50 + 0.40 = 0.90, capped at 0.75
        expect(effectSystem.getDamageReductionPercent(unit), 0.75);
      });

      test('caps at 75%', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: 'dr_1',
              statTarget: StatType.damageReduction,
              magnitude: 0.80,
            ),
          ],
        );
        expect(effectSystem.getDamageReductionPercent(unit), 0.75);
      });

      test('ignores non-DR effects', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: EffectRegistry.warCryId,
              statTarget: StatType.strength,
              magnitude: 0.20,
            ),
          ],
        );
        expect(effectSystem.getDamageReductionPercent(unit), 0.0);
      });
    });

    group('removeFirstEffect', () {
      test('removes first debuff from unit', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: 'debuff_1',
              category: EffectCategory.debuff,
              statTarget: StatType.armor,
              magnitude: -0.30,
            ),
          ],
        );

        final result = effectSystem.removeFirstEffect(
          unit,
          EffectCategory.debuff,
        );

        expect(result.removed, isNotNull);
        expect(result.removed!.id, 'debuff_1');
        expect(result.unit.activeEffects, isEmpty);
      });

      test('returns null removed when no matching effects', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: 'buff_1',
              statTarget: StatType.strength,
              magnitude: 0.20,
            ),
          ],
        );

        final result = effectSystem.removeFirstEffect(
          unit,
          EffectCategory.debuff,
        );

        expect(result.removed, isNull);
        expect(result.unit.activeEffects, hasLength(1));
      });

      test('only removes dispellable effects', () {
        final unit = _createUnit(
          activeEffects: [
            const ActiveEffect(
              id: 'undispellable',
              sourceSkillId: 'skill_x',
              sourceUnitId: 'caster-1',
              category: EffectCategory.debuff,
              modType: ModifierType.percent,
              magnitude: -0.30,
              remainingTurns: 3,
              stackBehavior: StackBehavior.refreshDuration,
              isDispellable: false,
              statTarget: StatType.armor,
            ),
          ],
        );

        final result = effectSystem.removeFirstEffect(
          unit,
          EffectCategory.debuff,
        );

        expect(result.removed, isNull);
        expect(result.unit.activeEffects, hasLength(1));
      });

      test('preserves other effects', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: 'buff_1',
              statTarget: StatType.strength,
              magnitude: 0.20,
            ),
            _createEffect(
              id: 'debuff_1',
              category: EffectCategory.debuff,
              statTarget: StatType.armor,
              magnitude: -0.30,
            ),
            _createEffect(
              id: 'buff_2',
              statTarget: StatType.speed,
              magnitude: 0.10,
            ),
          ],
        );

        final result = effectSystem.removeFirstEffect(
          unit,
          EffectCategory.debuff,
        );

        expect(result.removed!.id, 'debuff_1');
        expect(result.unit.activeEffects, hasLength(2));
        expect(
          result.unit.activeEffects.map((e) => e.id),
          containsAll(['buff_1', 'buff_2']),
        );
      });
    });

    group('tickUnitDurations', () {
      test('non-CC effects have remainingTurns decremented by 1', () {
        final unit = _createUnit(
          id: 'player-1',
          activeEffects: [
            _createEffect(
              id: EffectRegistry.warCryId,
              statTarget: StatType.strength,
              magnitude: 0.20,
            ),
          ],
        );

        final result = effectSystem.tickUnitDurations(unit);

        expect(result.events, isEmpty);
        expect(result.updatedUnit, isNotNull);
        expect(result.updatedUnit!.activeEffects, hasLength(1));
        expect(result.updatedUnit!.activeEffects.first.remainingTurns, 2);
      });

      test('expired effects removed and EffectExpired event emitted', () {
        final unit = _createUnit(
          id: 'player-1',
          activeEffects: [
            _createEffect(
              id: EffectRegistry.warCryId,
              statTarget: StatType.strength,
              magnitude: 0.20,
              remainingTurns: 1,
            ),
          ],
        );

        final result = effectSystem.tickUnitDurations(unit);

        expect(result.events, hasLength(1));
        final event = result.events.first;
        expect(event, isA<EffectExpired>());
        final expired = event as EffectExpired;
        expect(expired.unitId, 'player-1');
        expect(expired.effectId, EffectRegistry.warCryId);

        expect(result.updatedUnit, isNotNull);
        expect(result.updatedUnit!.activeEffects, isEmpty);
      });

      test('CC effects are NOT ticked and preserved', () {
        final unit = _createUnit(
          id: 'player-1',
          activeEffects: [
            _createEffect(
              id: 'bribed',
              category: EffectCategory.crowdControl,
              remainingTurns: 1,
            ),
          ],
        );

        final result = effectSystem.tickUnitDurations(unit);

        expect(result.events, isEmpty);
        expect(result.updatedUnit, isNull);
      });

      test('unit without effects returns no updates', () {
        final unit = _createUnit(id: 'player-1');

        final result = effectSystem.tickUnitDurations(unit);

        expect(result.events, isEmpty);
        expect(result.updatedUnit, isNull);
      });

      test('mixed effects: non-CC ticked, CC preserved, expired removed', () {
        final unit = _createUnit(
          id: 'player-1',
          activeEffects: [
            _createEffect(
              id: EffectRegistry.warCryId,
              statTarget: StatType.strength,
              magnitude: 0.20,
              remainingTurns: 1,
            ),
            _createEffect(
              id: 'bribed',
              category: EffectCategory.crowdControl,
              remainingTurns: 1,
            ),
            _createEffect(
              id: 'fortify',
              statTarget: StatType.armor,
              magnitude: 0.10,
            ),
          ],
        );

        final result = effectSystem.tickUnitDurations(unit);

        expect(result.events, hasLength(1));
        final expired = result.events.first as EffectExpired;
        expect(expired.effectId, EffectRegistry.warCryId);

        expect(result.updatedUnit, isNotNull);
        final updatedUnit = result.updatedUnit!;
        expect(updatedUnit.activeEffects, hasLength(2));

        final ccEffect = updatedUnit.activeEffects.firstWhere(
          (e) => e.id == 'bribed',
        );
        expect(ccEffect.remainingTurns, 1);
        expect(ccEffect.category, EffectCategory.crowdControl);

        final buffEffect = updatedUnit.activeEffects.firstWhere(
          (e) => e.id == 'fortify',
        );
        expect(buffEffect.remainingTurns, 2);
      });

      test('multiple effects expiring emit multiple events', () {
        final unit = _createUnit(
          id: 'player-1',
          activeEffects: [
            _createEffect(
              id: 'buff_a',
              remainingTurns: 1,
            ),
            _createEffect(
              id: 'buff_b',
              category: EffectCategory.debuff,
              remainingTurns: 1,
            ),
          ],
        );

        final result = effectSystem.tickUnitDurations(unit);

        expect(result.events, hasLength(2));
        final expiredIds = result.events
            .cast<EffectExpired>()
            .map((e) => e.effectId)
            .toList();
        expect(expiredIds, containsAll(['buff_a', 'buff_b']));

        expect(result.updatedUnit, isNotNull);
        expect(result.updatedUnit!.activeEffects, isEmpty);
      });
    });

    group('getSpeedModifierProduct', () {
      test('returns 1.0 with no effects', () {
        final unit = _createUnit();
        expect(effectSystem.getSpeedModifierProduct(unit), 1.0);
      });

      test('returns correct product for single speed buff', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: 'speed_buff',
              statTarget: StatType.speed,
              magnitude: 0.25,
            ),
          ],
        );

        // (1 + 0.25) = 1.25
        expect(effectSystem.getSpeedModifierProduct(unit), 1.25);
      });

      test('returns correct product for single speed debuff', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: EffectRegistry.frostSpikeId,
              category: EffectCategory.debuff,
              statTarget: StatType.speed,
              magnitude: -0.50,
            ),
          ],
        );

        // (1 + (-0.50)) = 0.5
        expect(effectSystem.getSpeedModifierProduct(unit), 0.5);
      });

      test('stacks multiplicatively for multiple speed effects', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: 'speed_buff_1',
              statTarget: StatType.speed,
              magnitude: 0.25,
            ),
            _createEffect(
              id: 'speed_buff_2',
              statTarget: StatType.speed,
              magnitude: 0.20,
            ),
          ],
        );

        // (1 + 0.25) * (1 + 0.20) = 1.25 * 1.20 = 1.5
        expect(effectSystem.getSpeedModifierProduct(unit), 1.5);
      });

      test('ignores non-speed effects', () {
        final unit = _createUnit(
          activeEffects: [
            _createEffect(
              id: EffectRegistry.warCryId,
              statTarget: StatType.strength,
              magnitude: 0.20,
            ),
          ],
        );

        expect(effectSystem.getSpeedModifierProduct(unit), 1.0);
      });

      test('ignores effects without statTarget set to speed', () {
        final unit = _createUnit(
          activeEffects: [
            const ActiveEffect(
              id: 'damage_buff',
              sourceSkillId: 'test',
              sourceUnitId: 'caster',
              category: EffectCategory.buff,
              modType: ModifierType.percent,
              magnitude: 0.50,
              remainingTurns: 2,
              stackBehavior: StackBehavior.refreshDuration,
              isDispellable: true,
              statTarget: StatType.strength,
            ),
          ],
        );

        expect(effectSystem.getSpeedModifierProduct(unit), 1.0);
      });
    });
  });
}
