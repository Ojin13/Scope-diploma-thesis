import 'package:scope/features/battle/domain/engine/battle_state_handle.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/battle_event.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/effect_registry.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';

class ResourceManager {
  ResourceManager({required this.handle});

  final BattleStateHandle handle;

  // Skill Cooldowns

  // Returns whether skillId is currently available for caster.
  bool isSkillReady(BattleUnit caster, String skillId) {
    final remainingTurns = caster.skillCooldownTurns[skillId] ?? 0;
    return remainingTurns <= 0;
  }

  void setSkillCooldown({
    required String casterId,
    required SkillDefinition skillDef,
  }) {
    if (!skillDef.hasCooldown) {
      return;
    }

    final caster = handle.unit(casterId);
    final updatedCooldowns = Map<String, int>.from(caster.skillCooldownTurns);
    updatedCooldowns[skillDef.id] = skillDef.cooldownTurns;
    handle.updateUnit(caster.copyWith(skillCooldownTurns: updatedCooldowns));
  }

  void tickSkillCooldowns(BattleUnit unit) {
    if (unit.skillCooldownTurns.isEmpty) {
      return;
    }

    var changed = false;
    final updatedCooldowns = <String, int>{};
    for (final entry in unit.skillCooldownTurns.entries) {
      final decremented = entry.value > 0 ? entry.value - 1 : 0;
      updatedCooldowns[entry.key] = decremented;
      if (decremented != entry.value) {
        changed = true;
      }
    }

    if (!changed) {
      return;
    }

    handle.updateUnit(unit.copyWith(skillCooldownTurns: updatedCooldowns));
  }

  void grantTurnStartCharges(BattleUnit unit, List<BattleEvent> events) {
    _grantCharges(unit.id, getChargeGainOnTurnStart(unit), events);
  }

  void grantActionCharges(
    BattleUnit attacker,
    List<BattleEvent> events,
  ) {
    _grantCharges(attacker.id, BattleConstants.actionChargeGain, events);
  }

  // Shared clamp+emit path for every charge grant. Honors the
  // EffectDefinition.blocksChargeGain guard and skips the event when the clamp is a no-op
  // (already at max).
  void _grantCharges(String unitId, int gain, List<BattleEvent> events) {
    if (gain <= 0) return;

    final unit = handle.unit(unitId);
    if (_isChargeGainBlocked(unit)) return;

    final newCharges = (unit.currentCharges + gain).clamp(0, unit.maxCharges);
    if (newCharges == unit.currentCharges) return;

    handle.updateUnit(unit.copyWith(currentCharges: newCharges));
    events.add(
      ChargesChanged(
        unitId: unitId,
        newCharges: newCharges,
        change: newCharges - unit.currentCharges,
      ),
    );
  }

  // Returns the charge gain for a unit at turn start. Extensible for future items/effects that
  // modify charge gain.
  int getChargeGainOnTurnStart(BattleUnit unit) {
    return BattleConstants.turnStartChargeGain;
  }

  // True when unit has an active effect that prevents all charge gain (detected via
  // EffectDefinition.blocksChargeGain, currently only the monster Mana Siphon debuff). Both
  // turn-start and post-action grants honor this guard.
  bool _isChargeGainBlocked(BattleUnit unit) {
    return unit.activeEffects.any(
      (effect) => EffectRegistry.lookup(effect.id)?.blocksChargeGain ?? false,
    );
  }
}
