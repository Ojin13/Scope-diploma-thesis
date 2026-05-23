import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/models/damage_type.dart';
import 'package:scope/features/battle/domain/models/effect_registry.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';
import 'package:scope/features/battle/domain/models/target_scope.dart';

void main() {
  group('SkillDefinition', () {
    test('costsCharges returns true when chargeCost > 0', () {
      const skill = SkillDefinition(
        id: 'test',
        name: 'Test',
        description: 'desc',
        imagePath: 'lib/app/assets/images/skills/test.png',

        targetScope: TargetScope.singleFrontOnly,
        chargeCost: 3,
        effects: [],
      );

      expect(skill.costsCharges, isTrue);
    });

    test('costsCharges returns false when chargeCost is 0', () {
      const skill = SkillDefinition(
        id: 'test',
        name: 'Test',
        description: 'desc',
        imagePath: 'lib/app/assets/images/skills/test.png',

        targetScope: TargetScope.singleFrontOnly,
        effects: [],
      );

      expect(skill.costsCharges, isFalse);
    });

    test('chargeCost defaults to 0', () {
      const skill = SkillDefinition(
        id: 'test',
        name: 'Test',
        description: 'desc',
        imagePath: 'lib/app/assets/images/skills/test.png',

        targetScope: TargetScope.singleFrontOnly,
        effects: [],
      );

      expect(skill.chargeCost, 0);
    });

    test('cooldownTurns defaults to 0', () {
      const skill = SkillDefinition(
        id: 'test',
        name: 'Test',
        description: 'desc',
        imagePath: 'lib/app/assets/images/skills/test.png',

        targetScope: TargetScope.singleFrontOnly,
        effects: [],
      );

      expect(skill.cooldownTurns, 0);
      expect(skill.hasCooldown, isFalse);
    });

    test('hasCooldown returns true when cooldownTurns > 0', () {
      const skill = SkillDefinition(
        id: 'test',
        name: 'Test',
        description: 'desc',
        imagePath: 'lib/app/assets/images/skills/test.png',

        targetScope: TargetScope.singleFrontOnly,
        cooldownTurns: 2,
        effects: [],
      );

      expect(skill.cooldownTurns, 2);
      expect(skill.hasCooldown, isTrue);
    });
  });

  group('SkillEffect sealed class', () {
    test('all variants are constructable and pattern-matchable', () {
      final effects = <SkillEffect>[
        const DealDamage(
          damageType: DamageType.physical,
          multiplier: 1,
        ),
        const ApplyHeal(
          scalingStat: StatType.intelligence,
          multiplier: 1,
          maxHpCapPercent: 0.50,
        ),
        const ApplyStatus(
          effectId: EffectRegistry.warCryId,
          category: EffectCategory.buff,
          duration: 2,
          modType: ModifierType.percent,
          magnitude: 0.20,
          statTarget: StatType.strength,
        ),
        const ForceTarget(duration: 1),
        const RemoveStatus(
          targetCategory: EffectCategory.debuff,
          count: 1,
        ),
      ];

      expect(effects, hasLength(5));
    });

    test('switch is exhaustive over all variants', () {
      String describe(SkillEffect effect) {
        return switch (effect) {
          DealDamage() => 'deal_damage',
          ApplyHeal() => 'heal',
          ApplyStatus() => 'status',
          ForceTarget() => 'force_target',
          RemoveStatus() => 'remove_status',
          ForcePositionSwap() => 'force_position_swap',
        };
      }

      expect(
        describe(
          const DealDamage(
            damageType: DamageType.physical,
            multiplier: 1,
          ),
        ),
        'deal_damage',
      );
      expect(
        describe(
          const RemoveStatus(
            targetCategory: EffectCategory.debuff,
            count: 1,
          ),
        ),
        'remove_status',
      );
    });

    test('RemoveStatus stores targetCategory and count', () {
      const effect = RemoveStatus(
        targetCategory: EffectCategory.debuff,
        count: 2,
      );

      expect(effect.targetCategory, EffectCategory.debuff);
      expect(effect.count, 2);
    });

    test('DealDamage stores damageType and multiplier', () {
      const effect = DealDamage(
        damageType: DamageType.magical,
        multiplier: 0.6,
      );

      expect(effect.damageType, DamageType.magical);
      expect(effect.multiplier, 0.6);
    });

    test('ApplyHeal stores scaling fields', () {
      const effect = ApplyHeal(
        scalingStat: StatType.intelligence,
        multiplier: 1,
        maxHpCapPercent: 0.50,
      );

      expect(effect.scalingStat, StatType.intelligence);
      expect(effect.multiplier, 1);
      expect(effect.maxHpCapPercent, 0.50);
    });

    test('ApplyStatus stores all fields with defaults', () {
      const effect = ApplyStatus(
        effectId: 'test_buff',
        category: EffectCategory.buff,
        duration: 2,
        modType: ModifierType.percent,
        magnitude: 0.20,
      );

      expect(effect.effectId, 'test_buff');
      expect(effect.category, EffectCategory.buff);
      expect(effect.duration, 2);
      expect(effect.statTarget, isNull);
      expect(effect.modType, ModifierType.percent);
      expect(effect.magnitude, 0.20);
      expect(effect.chance, 1.0);
    });

    test('ForceTarget stores duration', () {
      const effect = ForceTarget(duration: 1);
      expect(effect.duration, 1);
    });
  });

  group('ActiveEffect', () {
    test('copyWith produces new instance with updated remainingTurns', () {
      const original = ActiveEffect(
        id: 'buff',
        sourceSkillId: 'skill_1',
        sourceUnitId: 'unit_1',
        category: EffectCategory.buff,
        modType: ModifierType.percent,
        magnitude: 0.20,
        remainingTurns: 3,
        stackBehavior: StackBehavior.refreshDuration,
        isDispellable: true,
      );

      final updated = original.copyWith(remainingTurns: 1);

      expect(updated.remainingTurns, 1);
      expect(updated.id, 'buff');
      expect(updated.category, EffectCategory.buff);
      expect(original.remainingTurns, 3);
    });

    test('copyWith without arguments returns equivalent instance', () {
      const original = ActiveEffect(
        id: 'test',
        sourceSkillId: 'skill_2',
        sourceUnitId: 'unit_2',
        category: EffectCategory.debuff,
        remainingTurns: 2,
        stackBehavior: StackBehavior.refreshDuration,
        isDispellable: true,
        statTarget: StatType.armor,
        modType: ModifierType.percent,
        magnitude: -0.30,
      );

      final copy = original.copyWith();

      expect(copy.id, original.id);
      expect(copy.category, original.category);
      expect(copy.remainingTurns, original.remainingTurns);
      expect(copy.statTarget, original.statTarget);
      expect(copy.modType, original.modType);
      expect(copy.magnitude, original.magnitude);
    });
  });
}
