import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/class_combat_profile.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope/features/battle/domain/services/combat_sheet_service.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope_core/utils/uuid_util.dart';

@injectable
class SoldierUnitFactory {
  SoldierUnitFactory(this._combatSheetService);

  final CombatSheetService _combatSheetService;

  // Convert a Soldier to a BattleUnit for the soldier phase. The soldier's starting HP in
  // battle is determined by habitHpPercent, a fraction (0.0–1.0) representing the habit's
  // current HP consistency. A soldier whose habit is at 60% HP enters battle at 60% of max HP.
  BattleUnit create({
    required Soldier soldier,
    required FormationPosition position,
    required double habitHpPercent,
  }) {
    final identityAttributes = BattleCombatStats(
      armor: soldier.armor,
      strength: soldier.strength,
      intelligence: soldier.intelligence,
      speed: soldier.speed,
      luck: soldier.luck,
      vitality: soldier.vitality,
    );
    final profile = ClassCombatProfile.soldierProfiles[soldier.soldierClass]!;
    final combatSheet = _combatSheetService.derive(
      baseline: profile.toBaseline(),
      identityAttributes: identityAttributes,
    );
    final maxHp = combatSheet.maxHp;
    final currentHp = (maxHp * habitHpPercent).round().clamp(1, maxHp);

    final classSkills = SkillRegistry.byClass[soldier.soldierClass] ?? [];
    final availableSkillIds = classSkills.map((skill) => skill.id).toList();
    final skillCooldownTurns = <String, int>{
      for (final skillId in availableSkillIds) skillId: 0,
    };

    return BattleUnit(
      id: createUuid(),
      name: soldier.name,
      imagePath: soldier.imagePath,
      side: BattleUnitSide.player,
      sourceType: BattleUnitType.soldier,
      baseStats: identityAttributes,
      combatSheet: combatSheet,
      currentHp: currentHp,
      maxHp: maxHp,
      position: position,
      classAttackConfig:
          ClassAttackConfig.soldierAttacks[soldier.soldierClass]!,
      sourceEntityId: soldier.habitId,
      soldierClassType: soldier.soldierClass,
      level: soldier.level,
      skillIds: availableSkillIds,
      skillCooldownTurns: skillCooldownTurns,
      currentCharges: BattleConstants.startingCharges,
    );
  }
}
