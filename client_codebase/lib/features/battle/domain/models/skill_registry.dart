import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/damage_type.dart';
import 'package:scope/features/battle/domain/models/effect_delivery_mode.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';
import 'package:scope/features/battle/domain/models/target_scope.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';

part 'skills/soldier_skill_definitions.dart';
part 'skills/monster_skill_definitions.dart';
part 'skills/monster_skill_loadouts.dart';
part 'skills/avatar_skill_definitions.dart';

abstract class SkillRegistry {
  static const SkillDefinition shieldStrike = _shieldStrike;
  static const SkillDefinition taunt = _taunt;
  static const SkillDefinition heavyBlow = _heavyBlow;
  static const SkillDefinition shieldWall = _shieldWall;

  static const SkillDefinition arcaneBolt = _arcaneBolt;
  static const SkillDefinition fireball = _fireball;
  static const SkillDefinition frostSpike = _frostSpike;
  static const SkillDefinition arcaneSurge = _arcaneSurge;

  static const SkillDefinition staffStrike = _staffStrike;
  static const SkillDefinition healingTouch = _healingTouch;
  static const SkillDefinition purify = _purify;
  static const SkillDefinition healerComeCloser = _healerComeCloser;

  static const SkillDefinition inspiringStrike = _inspiringStrike;
  static const SkillDefinition warCry = _warCry;
  static const SkillDefinition discordantNote = _discordantNote;
  static const SkillDefinition rallyingAnthem = _rallyingAnthem;

  static const SkillDefinition monsterBaseBrawlerStrike =
      _monsterBaseBrawlerStrike;
  static const SkillDefinition monsterBaseMagicalBeastVoidBolt =
      _monsterBaseMagicalBeastVoidBolt;
  static const SkillDefinition monsterBaseFlyingSwoop = _monsterBaseFlyingSwoop;
  static const SkillDefinition monsterBaseShamanHexStrike =
      _monsterBaseShamanHexStrike;

  static const SkillDefinition monsterCrushingBlow = _monsterCrushingBlow;
  static const SkillDefinition monsterDarkBurst = _monsterDarkBurst;
  static const SkillDefinition monsterShadowDive = _monsterShadowDive;
  static const SkillDefinition monsterCorrosiveVenom = _monsterCorrosiveVenom;
  static const SkillDefinition monsterDarkMend = _monsterDarkMend;
  static const SkillDefinition monsterSoulSiphon = _monsterSoulSiphon;

  static const SkillDefinition monsterRendingClaw = _monsterRendingClaw;
  static const SkillDefinition monsterFrostNova = _monsterFrostNova;
  static const SkillDefinition monsterVenomCloud = _monsterVenomCloud;
  static const SkillDefinition monsterBlindingFlash = _monsterBlindingFlash;

  static const SkillDefinition monsterManaSiphon = _monsterManaSiphon;

  static const SkillDefinition monsterUnwillingPull = _monsterUnwillingPull;

  static const SkillDefinition avatarKnightBasicAttack =
      _avatarKnightBasicAttack;
  static const SkillDefinition avatarWizardBasicAttack =
      _avatarWizardBasicAttack;
  static const SkillDefinition avatarArcherBasicAttack =
      _avatarArcherBasicAttack;
  static const SkillDefinition avatarRogueBasicAttack = _avatarRogueBasicAttack;

  static const Map<AvatarClass, SkillDefinition> avatarBasicAttackByClass = {
    AvatarClass.knight: avatarKnightBasicAttack,
    AvatarClass.wizard: avatarWizardBasicAttack,
    AvatarClass.archer: avatarArcherBasicAttack,
    AvatarClass.rogue: avatarRogueBasicAttack,
  };

  static const String monsterGoblinScoutId = _monsterGoblinScoutId;
  static const String monsterSkeletonWarriorId = _monsterSkeletonWarriorId;
  static const String monsterDarkMageId = _monsterDarkMageId;
  static const String monsterForestTrollId = _monsterForestTrollId;
  static const String monsterShadowBatId = _monsterShadowBatId;
  static const String monsterSwampWitchId = _monsterSwampWitchId;
  static const String monsterVenomousSpiderId = _monsterVenomousSpiderId;
  static const String monsterStoneGolemId = _monsterStoneGolemId;
  static const String monsterFireDrakeId = _monsterFireDrakeId;
  static const String monsterLichId = _monsterLichId;

  static const String monsterGoblinGruntId = _monsterGoblinGruntId;
  static const String monsterSwampRatId = _monsterSwampRatId;
  static const String monsterMushroomSporeId = _monsterMushroomSporeId;
  static const String monsterSkeletonArcherId = _monsterSkeletonArcherId;
  static const String monsterImpId = _monsterImpId;
  static const String monsterCaveBeetleId = _monsterCaveBeetleId;
  static const String monsterFeralWolfId = _monsterFeralWolfId;
  static const String monsterBogWitchId = _monsterBogWitchId;
  static const String monsterFireSpriteId = _monsterFireSpriteId;
  static const String monsterMossGolemId = _monsterMossGolemId;
  static const String monsterHarpyId = _monsterHarpyId;
  static const String monsterOrcWarriorId = _monsterOrcWarriorId;
  static const String monsterShadowWraithId = _monsterShadowWraithId;
  static const String monsterDireBatId = _monsterDireBatId;
  static const String monsterTunnelCrawlerId = _monsterTunnelCrawlerId;
  static const String monsterCursedShamanId = _monsterCursedShamanId;
  static const String monsterWyvernId = _monsterWyvernId;
  static const String monsterBoneRevenantId = _monsterBoneRevenantId;
  static const String monsterNagaSorcererId = _monsterNagaSorcererId;
  static const String monsterPlagueBearerId = _monsterPlagueBearerId;
  static const String monsterOgreBruteId = _monsterOgreBruteId;
  static const String monsterGargoyleId = _monsterGargoyleId;
  static const String monsterNecromancerId = _monsterNecromancerId;
  static const String monsterWarShamanId = _monsterWarShamanId;
  static const String monsterBasiliskId = _monsterBasiliskId;
  static const String monsterIronGolemId = _monsterIronGolemId;
  static const String monsterPhoenixHatchlingId = _monsterPhoenixHatchlingId;
  static const String monsterTrollBerserkerId = _monsterTrollBerserkerId;
  static const String monsterSpecterId = _monsterSpecterId;
  static const String monsterCyclopsId = _monsterCyclopsId;
  static const String monsterElderWyrmId = _monsterElderWyrmId;
  static const String monsterLichAcolyteId = _monsterLichAcolyteId;

  static final Map<String, SkillDefinition> all = {
    for (final skill in _allSkills) skill.id: skill,
  };

  static final Map<SoldierClassType, List<SkillDefinition>> byClass = {
    SoldierClassType.knight: [shieldStrike, taunt, heavyBlow, shieldWall],
    SoldierClassType.mage: [arcaneBolt, fireball, frostSpike, arcaneSurge],
    SoldierClassType.healer: [
      staffStrike,
      healingTouch,
      purify,
      healerComeCloser,
    ],
    SoldierClassType.bard: [
      inspiringStrike,
      warCry,
      discordantNote,
      rallyingAnthem,
    ],
  };

  static final Map<MonsterClassType, SkillDefinition> monsterBaseSkillByClass =
      {
        MonsterClassType.brawler: monsterBaseBrawlerStrike,
        MonsterClassType.magicalBeast: monsterBaseMagicalBeastVoidBolt,
        MonsterClassType.flying: monsterBaseFlyingSwoop,
        MonsterClassType.shaman: monsterBaseShamanHexStrike,
      };

  static final Map<String, List<SkillDefinition>> monsterLoadoutByMonsterId =
      _monsterLoadoutByMonsterId;

  static SkillDefinition? basicAttackForSkillIds(Iterable<String> skillIds) {
    for (final id in skillIds) {
      final def = all[id];
      if (def != null && def.isBasicAttack) {
        return def;
      }
    }
    return null;
  }

  static List<String> monsterSkillIds({
    required String monsterId,
    required MonsterClassType monsterClass,
  }) {
    final configuredLoadout = monsterLoadoutByMonsterId[monsterId];
    if (configuredLoadout != null && configuredLoadout.isNotEmpty) {
      return configuredLoadout.map((skill) => skill.id).toList();
    }

    final baseSkill = monsterBaseSkillByClass[monsterClass];
    if (baseSkill == null) {
      return const [];
    }
    return [baseSkill.id];
  }

  static const List<SkillDefinition> _allSkills = [
    // Soldier Level 1
    shieldStrike,
    taunt,
    arcaneBolt,
    fireball,
    staffStrike,
    healingTouch,
    inspiringStrike,
    warCry,
    // Soldier Level 5
    heavyBlow,
    frostSpike,
    purify,
    discordantNote,
    // Soldier Level 10
    shieldWall,
    arcaneSurge,
    healerComeCloser,
    rallyingAnthem,
    // Monster base attacks (4)
    monsterBaseBrawlerStrike,
    monsterBaseMagicalBeastVoidBolt,
    monsterBaseFlyingSwoop,
    monsterBaseShamanHexStrike,
    // Monster specials - kept
    monsterCrushingBlow,
    monsterDarkBurst,
    monsterShadowDive,
    monsterCorrosiveVenom,
    monsterDarkMend,
    monsterSoulSiphon,
    // Monster specials - new
    monsterRendingClaw,
    monsterFrostNova,
    monsterVenomCloud,
    monsterBlindingFlash,
    // Monster specials - resource denial
    monsterManaSiphon,
    // Monster specials - position manipulation
    monsterUnwillingPull,
    // Avatar basic attacks (boss phase 1v1)
    avatarKnightBasicAttack,
    avatarWizardBasicAttack,
    avatarArcherBasicAttack,
    avatarRogueBasicAttack,
  ];
}
