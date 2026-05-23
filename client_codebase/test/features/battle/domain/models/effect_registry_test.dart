import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/models/effect_registry.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';

void main() {
  test(
    'every ApplyStatus.effectId in SkillRegistry.all is in EffectRegistry.all',
    () {
      final missing = <String>{};
      for (final skill in SkillRegistry.all.values) {
        for (final effect in skill.effects) {
          if (effect is ApplyStatus) {
            if (!EffectRegistry.all.containsKey(effect.effectId)) {
              missing.add('${skill.id} → ${effect.effectId}');
            }
          }
        }
      }
      expect(
        missing,
        isEmpty,
        reason:
            'Found ApplyStatus entries whose effectId has no EffectRegistry '
            'entry. Register them in EffectRegistry.all so behavior flags '
            'and visuals stay in sync. Missing: $missing',
      );
    },
  );

  test('taunt and manaSiphon id constants match their registry entries', () {
    final taunt = EffectRegistry.lookup(EffectRegistry.tauntId);
    expect(taunt, isNotNull);
    expect(taunt!.isTaunt, isTrue);

    final manaSiphon = EffectRegistry.lookup(EffectRegistry.manaSiphonId);
    expect(manaSiphon, isNotNull);
    expect(manaSiphon!.blocksChargeGain, isTrue);
  });

  test('each behavior flag is set on at most one effect', () {
    final taunts = EffectRegistry.all.values
        .where((def) => def.isTaunt)
        .toList();
    final chargeBlockers = EffectRegistry.all.values
        .where((def) => def.blocksChargeGain)
        .toList();

    expect(taunts, hasLength(1));
    expect(chargeBlockers, hasLength(1));
  });
}
