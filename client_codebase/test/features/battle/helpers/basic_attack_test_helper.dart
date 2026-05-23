import 'package:scope/features/battle/domain/models/battle_action.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/damage_type.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/battle/domain/models/target_scope.dart';

String basicAttackSkillIdFor(String unitId) => 'test_basic_$unitId';

SkillDefinition buildTestBasicAttackSkill({
  required String unitId,
  TargetScope targetScope = TargetScope.singleFrontOnly,
  DamageType damageType = DamageType.physical,
  double damageMultiplier = 1,
}) {
  return SkillDefinition(
    id: basicAttackSkillIdFor(unitId),
    name: 'Basic Attack',
    description: '',
    imagePath: '',
    targetScope: targetScope,
    isBasicAttack: true,
    effects: [
      DealDamage(damageType: damageType, multiplier: damageMultiplier),
    ],
  );
}

BattleAction basicAttackAction(
  BattleUnit attacker, {
  required String targetId,
}) {
  return basicAttackActionById(attacker.id, targetId: targetId);
}

BattleAction basicAttackActionById(
  String attackerId, {
  required String targetId,
}) {
  return BattleAction(
    sourceId: attackerId,
    type: ActionType.useSkill,
    skillId: basicAttackSkillIdFor(attackerId),
    targetId: targetId,
  );
}
