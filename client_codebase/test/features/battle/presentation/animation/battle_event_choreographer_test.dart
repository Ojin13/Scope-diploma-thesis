import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_event.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope/features/battle/domain/models/damage_type.dart';
import 'package:scope/features/battle/domain/models/effect_delivery_mode.dart';
import 'package:scope/features/battle/domain/models/effect_registry.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_config.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_display_state.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_step.dart';
import 'package:scope/features/battle/presentation/animation/battle_event_choreographer.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';

void main() {
  group('BattleEventChoreographer', () {
    test('critical player damage includes hitstop and screen shake impact', () {
      final registry = BattleAnimationDisplayState();
      final attacker = _createUnit(
        id: 'player_knight',
        side: BattleUnitSide.player,
        soldierClassType: SoldierClassType.knight,
      );
      final target = _createUnit(
        id: 'enemy_target',
        side: BattleUnitSide.enemy,
      );
      registry.displayedUnits[attacker.id] = attacker;
      registry.displayedUnits[target.id] = target;

      final choreographer = BattleEventChoreographer(registry);
      final steps = choreographer.choreograph(
        const DamageDealt(
          attackerId: 'player_knight',
          targetId: 'enemy_target',
          damage: 42,
          damageType: DamageType.physical,
          isCritical: true,
          wasDodged: false,
          wasParried: false,
          isKillShot: false,
        ),
      );

      expect(steps.any((step) => step is LungeStep), isTrue);
      expect(steps.any((step) => step is HitstopStep), isTrue);

      final projectile = steps.whereType<ProjectileStep>().single;
      expect(projectile.projectileType, ProjectileType.meleeProjectile);

      final parallel = steps.whereType<ParallelStep>().single;
      expect(parallel.steps.any((step) => step is ScreenShakeStep), isTrue);
      expect(parallel.steps.any((step) => step is HapticStep), isTrue);
    });

    test(
      'enemy physical attack lunges and renders a melee projectile',
      () {
        final registry = BattleAnimationDisplayState();
        final attacker = _createUnit(
          id: 'enemy_attacker',
          side: BattleUnitSide.enemy,
        );
        final target = _createUnit(
          id: 'player_target',
          side: BattleUnitSide.player,
        );
        registry.displayedUnits[attacker.id] = attacker;
        registry.displayedUnits[target.id] = target;

        final choreographer = BattleEventChoreographer(registry);
        final steps = choreographer.choreograph(
          const DamageDealt(
            attackerId: 'enemy_attacker',
            targetId: 'player_target',
            damage: 10,
            damageType: DamageType.physical,
            isCritical: false,
            wasDodged: false,
            wasParried: false,
            isKillShot: false,
          ),
        );

        expect(steps.any((step) => step is LungeStep), isTrue);
        expect(steps.any((step) => step is HitstopStep), isTrue);

        final projectile = steps.whereType<ProjectileStep>().single;
        expect(projectile.isInstantOnTarget, isFalse);
        expect(
          projectile.projectileType,
          ProjectileType.meleeProjectile,
        );

        final impactParallel =
            steps.firstWhere((step) => step is ParallelStep) as ParallelStep;
        expect(
          impactParallel.steps.whereType<ProjectileStep>(),
          isEmpty,
        );
        expect(impactParallel.steps.any((step) => step is FlashStep), isTrue);
        expect(impactParallel.steps.any((step) => step is ShakeStep), isTrue);
      },
    );

    test('bard buff effect uses magic projectile and aura pulse', () {
      final registry = BattleAnimationDisplayState();
      final bard = _createUnit(
        id: 'bard',
        side: BattleUnitSide.player,
        soldierClassType: SoldierClassType.bard,
      );
      final ally = _createUnit(
        id: 'ally',
        side: BattleUnitSide.player,
      );
      registry.displayedUnits[bard.id] = bard;
      registry.displayedUnits[ally.id] = ally;

      final choreographer = BattleEventChoreographer(registry);
      final steps = choreographer.choreograph(
        const EffectApplied(
          sourceId: 'bard',
          targetId: 'ally',
          effectId: EffectRegistry.warCryId,
          category: EffectCategory.buff,
        ),
      );

      final projectile = steps.whereType<ProjectileStep>().single;
      expect(projectile.projectileType, ProjectileType.magicProjectile);

      final parallel = steps.whereType<ParallelStep>().single;
      final aura = parallel.steps.whereType<AuraPulseStep>().single;
      expect(aura.auraType, AuraType.green);

      final applyState = steps.whereType<ApplyStateStep>().single;
      applyState.apply();
      final updatedAlly = registry.displayedUnits['ally']!;
      expect(
        updatedAlly.activeEffects.any(
          (effect) => effect.id == EffectRegistry.warCryId,
        ),
        isFalse,
      );
    });

    test('bard debuff effect uses magic projectile', () {
      final registry = BattleAnimationDisplayState();
      final bard = _createUnit(
        id: 'bard',
        side: BattleUnitSide.player,
        soldierClassType: SoldierClassType.bard,
      );
      final enemy = _createUnit(
        id: 'enemy',
        side: BattleUnitSide.enemy,
      );
      registry.displayedUnits[bard.id] = bard;
      registry.displayedUnits[enemy.id] = enemy;

      final choreographer = BattleEventChoreographer(registry);
      final steps = choreographer.choreograph(
        const EffectApplied(
          sourceId: 'bard',
          targetId: 'enemy',
          effectId: 'discordant_note',
          category: EffectCategory.debuff,
        ),
      );

      final projectile = steps.whereType<ProjectileStep>().single;
      expect(projectile.projectileType, ProjectileType.magicProjectile);
    });

    test('on-hit debuff effect does not spawn follow-up projectile', () {
      final registry = BattleAnimationDisplayState();
      final enemy = _createUnit(
        id: 'enemy_source',
        side: BattleUnitSide.enemy,
      );
      final player = _createUnit(
        id: 'player_target',
        side: BattleUnitSide.player,
      );
      registry.displayedUnits[enemy.id] = enemy;
      registry.displayedUnits[player.id] = player;

      final choreographer = BattleEventChoreographer(registry);
      final steps = choreographer.choreograph(
        const EffectApplied(
          sourceId: 'enemy_source',
          targetId: 'player_target',
          effectId: 'shadow_dive_slow',
          category: EffectCategory.debuff,
          deliveryMode: EffectDeliveryMode.onHit,
        ),
      );

      expect(steps.whereType<ProjectileStep>(), isEmpty);
    });

    test('enemy debuff spawns projectile when delivery mode is projectile', () {
      final registry = BattleAnimationDisplayState();
      final enemy = _createUnit(
        id: 'enemy_source',
        side: BattleUnitSide.enemy,
      );
      final player = _createUnit(
        id: 'player_target',
        side: BattleUnitSide.player,
      );
      registry.displayedUnits[enemy.id] = enemy;
      registry.displayedUnits[player.id] = player;

      final choreographer = BattleEventChoreographer(registry);
      final steps = choreographer.choreograph(
        const EffectApplied(
          sourceId: 'enemy_source',
          targetId: 'player_target',
          effectId: 'shadow_dive_slow',
          category: EffectCategory.debuff,
        ),
      );

      final projectile = steps.whereType<ProjectileStep>().single;
      expect(projectile.projectileType, ProjectileType.magicProjectile);
    });

    test(
      'effect expired removes indicator from displayed unit immediately',
      () {
        final registry = BattleAnimationDisplayState();
        final unit =
            _createUnit(
              id: 'unit_with_effect',
              side: BattleUnitSide.player,
            ).copyWith(
              activeEffects: [
                ActiveEffect(
                  id: EffectRegistry.warCryId,
                  sourceSkillId: SkillRegistry.warCry.id,
                  sourceUnitId: 'bard',
                  category: EffectCategory.buff,
                  modType: ModifierType.percent,
                  magnitude: 0.2,
                  remainingTurns: 1,
                  stackBehavior: StackBehavior.refreshDuration,
                  isDispellable: true,
                  statTarget: StatType.strength,
                ),
              ],
            );
        registry.displayedUnits[unit.id] = unit;

        final choreographer = BattleEventChoreographer(registry);
        final steps = choreographer.choreograph(
          const EffectExpired(
            unitId: 'unit_with_effect',
            effectId: EffectRegistry.warCryId,
          ),
        );

        final applyState = steps.whereType<ApplyStateStep>().single;
        applyState.apply();
        final updatedUnit = registry.displayedUnits['unit_with_effect']!;
        expect(
          updatedUnit.activeEffects.any(
            (effect) => effect.id == EffectRegistry.warCryId,
          ),
          isFalse,
        );
      },
    );

    test('damage batch choreography applies one shared impact beat', () {
      final registry = BattleAnimationDisplayState();
      final mage = _createUnit(
        id: 'mage',
        side: BattleUnitSide.player,
        soldierClassType: SoldierClassType.mage,
      );
      final enemyA = _createUnit(
        id: 'enemy_a',
        side: BattleUnitSide.enemy,
      );
      final enemyB = _createUnit(
        id: 'enemy_b',
        side: BattleUnitSide.enemy,
      );
      registry.displayedUnits[mage.id] = mage;
      registry.displayedUnits[enemyA.id] = enemyA;
      registry.displayedUnits[enemyB.id] = enemyB;

      final choreographer = BattleEventChoreographer(registry);
      final steps = choreographer.choreographDamageBatch([
        const DamageDealt(
          attackerId: 'mage',
          targetId: 'enemy_a',
          damage: 12,
          damageType: DamageType.magical,
          isCritical: false,
          wasDodged: false,
          wasParried: false,
          isKillShot: false,
        ),
        const DamageDealt(
          attackerId: 'mage',
          targetId: 'enemy_b',
          damage: 14,
          damageType: DamageType.magical,
          isCritical: false,
          wasDodged: false,
          wasParried: false,
          isKillShot: false,
        ),
      ]);

      final projectileParallel =
          steps.firstWhere((step) => step is ParallelStep) as ParallelStep;
      expect(projectileParallel.steps.whereType<ProjectileStep>().length, 2);
      expect(
        projectileParallel.steps.whereType<ProjectileStep>().every(
          (projectile) =>
              projectile.projectileType == ProjectileType.magicProjectile,
        ),
        isTrue,
      );

      final impactParallel = steps.whereType<ParallelStep>().skip(1).first;
      expect(impactParallel.steps.whereType<HpDrainStep>().length, 2);
      expect(impactParallel.steps.whereType<DamageNumberStep>().length, 2);
    });

    test('unit defeated triggers death without screen shake', () {
      final registry = BattleAnimationDisplayState();
      final choreographer = BattleEventChoreographer(registry);

      final steps = choreographer.choreograph(
        const UnitDefeated(
          unitId: 'dead_unit',
          killerId: 'killer',
        ),
      );

      expect(steps.any((step) => step is DeathStep), isTrue);
      expect(steps.whereType<ScreenShakeStep>(), isEmpty);
      expect(
        steps.whereType<HapticStep>().single.intensity,
        HapticIntensity.heavy,
      );
    });

    test('kill shot marks unit as dying until death step completes', () {
      final registry = BattleAnimationDisplayState();
      final attacker = _createUnit(
        id: 'attacker',
        side: BattleUnitSide.player,
      );
      final target = _createUnit(
        id: 'target',
        side: BattleUnitSide.enemy,
      );
      registry.displayedUnits[attacker.id] = attacker;
      registry.displayedUnits[target.id] = target;
      final choreographer = BattleEventChoreographer(registry);

      final damageSteps = choreographer.choreograph(
        const DamageDealt(
          attackerId: 'attacker',
          targetId: 'target',
          damage: 999,
          damageType: DamageType.physical,
          isCritical: false,
          wasDodged: false,
          wasParried: false,
          isKillShot: true,
        ),
      );
      for (final step in _collectApplyStateSteps(damageSteps)) {
        step.apply();
      }
      expect(registry.dyingUnitIds.contains('target'), isTrue);

      final deathSteps = choreographer.choreograph(
        const UnitDefeated(
          unitId: 'target',
          killerId: 'attacker',
        ),
      );
      final clearDyingStep = _collectApplyStateSteps(deathSteps).single;
      clearDyingStep.apply();
      expect(registry.dyingUnitIds.contains('target'), isFalse);
    });

    test('critical kill shot does not add screen shake on impact', () {
      final registry = BattleAnimationDisplayState();
      final attacker = _createUnit(
        id: 'attacker',
        side: BattleUnitSide.player,
      );
      final target = _createUnit(
        id: 'target',
        side: BattleUnitSide.enemy,
      );
      registry.displayedUnits[attacker.id] = attacker;
      registry.displayedUnits[target.id] = target;
      final choreographer = BattleEventChoreographer(registry);

      final steps = choreographer.choreograph(
        const DamageDealt(
          attackerId: 'attacker',
          targetId: 'target',
          damage: 999,
          damageType: DamageType.physical,
          isCritical: true,
          wasDodged: false,
          wasParried: false,
          isKillShot: true,
        ),
      );

      final impactParallel =
          steps.firstWhere((step) => step is ParallelStep) as ParallelStep;
      expect(impactParallel.steps.whereType<ScreenShakeStep>(), isEmpty);
    });

    test('skill used event creates unit callout text step', () {
      final registry = BattleAnimationDisplayState();
      registry.displayedUnits['soldier_1'] = _createUnit(
        id: 'soldier_1',
        side: BattleUnitSide.player,
      );
      final choreographer = BattleEventChoreographer(registry);

      final steps = choreographer.choreograph(
        SkillUsed(
          casterId: 'soldier_1',
          skillId: SkillRegistry.fireball.id,
          skillName: 'Fireball',
        ),
      );

      expect(steps.first, isA<SetBattleStatusTextStep>());
      final textStep = steps.first as SetBattleStatusTextStep;
      expect(textStep.text, 'soldier_1 used Fireball');
      expect(steps[1], isA<WaitStep>());
      final waitStep = steps[1] as WaitStep;
      expect(waitStep.duration, BattleAnimationConfig.statusIndicatorPause);
      expect(steps.last, isA<ClearBattleStatusTextStep>());
    });

    test('player turn started does not emit a status banner', () {
      final registry = BattleAnimationDisplayState();
      registry.displayedUnits['soldier_1'] = _createUnit(
        id: 'soldier_1',
        side: BattleUnitSide.player,
      );
      final choreographer = BattleEventChoreographer(registry);

      final steps = choreographer.choreograph(
        const TurnStarted(unitId: 'soldier_1'),
      );

      expect(steps.whereType<SetBattleStatusTextStep>(), isEmpty);
      expect(steps.whereType<ClearBattleStatusTextStep>(), isEmpty);
    });
  });
}

List<ApplyStateStep> _collectApplyStateSteps(List<AnimationStep> steps) {
  final collected = <ApplyStateStep>[];
  for (final step in steps) {
    switch (step) {
      case ApplyStateStep():
        collected.add(step);
      case ParallelStep(:final steps):
        collected.addAll(_collectApplyStateSteps(steps));
      default:
        break;
    }
  }
  return collected;
}

BattleUnit _createUnit({
  required String id,
  required BattleUnitSide side,
  SoldierClassType? soldierClassType,
}) {
  final classType = soldierClassType ?? SoldierClassType.knight;
  final attackConfig = ClassAttackConfig.soldierAttacks[classType]!;
  return BattleUnit(
    id: id,
    name: id,
    imagePath: 'image.png',
    side: side,
    sourceType: side == BattleUnitSide.player
        ? BattleUnitType.soldier
        : BattleUnitType.monster,
    baseStats: const BattleCombatStats(
      strength: 20,
      armor: 10,
      intelligence: 10,
      vitality: 100,
      luck: 10,
      speed: 10,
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
    classAttackConfig: attackConfig,
    soldierClassType: soldierClassType,
  );
}
