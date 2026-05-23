part of '../skill_registry.dart';

const String _monsterGoblinScoutId = 'monster_goblin_scout';
const String _monsterSkeletonWarriorId = 'monster_skeleton_warrior';
const String _monsterDarkMageId = 'monster_dark_mage';
const String _monsterForestTrollId = 'monster_forest_troll';
const String _monsterShadowBatId = 'monster_shadow_bat';
const String _monsterSwampWitchId = 'monster_swamp_witch';
const String _monsterVenomousSpiderId = 'monster_venomous_spider';
const String _monsterStoneGolemId = 'monster_stone_golem';
const String _monsterFireDrakeId = 'monster_fire_drake';
const String _monsterLichId = 'monster_lich';

const String _monsterGoblinGruntId = 'monster_goblin_grunt';
const String _monsterSwampRatId = 'monster_swamp_rat';
const String _monsterMushroomSporeId = 'monster_mushroom_spore';
const String _monsterSkeletonArcherId = 'monster_skeleton_archer';
const String _monsterImpId = 'monster_imp';
const String _monsterCaveBeetleId = 'monster_cave_beetle';
const String _monsterFeralWolfId = 'monster_feral_wolf';
const String _monsterBogWitchId = 'monster_bog_witch';
const String _monsterFireSpriteId = 'monster_fire_sprite';
const String _monsterMossGolemId = 'monster_moss_golem';
const String _monsterHarpyId = 'monster_harpy';
const String _monsterOrcWarriorId = 'monster_orc_warrior';
const String _monsterShadowWraithId = 'monster_shadow_wraith';
const String _monsterDireBatId = 'monster_dire_bat';
const String _monsterTunnelCrawlerId = 'monster_tunnel_crawler';
const String _monsterCursedShamanId = 'monster_cursed_shaman';
const String _monsterWyvernId = 'monster_wyvern';
const String _monsterBoneRevenantId = 'monster_bone_revenant';
const String _monsterNagaSorcererId = 'monster_naga_sorcerer';
const String _monsterPlagueBearerId = 'monster_plague_bearer';
const String _monsterOgreBruteId = 'monster_ogre_brute';
const String _monsterGargoyleId = 'monster_gargoyle';
const String _monsterNecromancerId = 'monster_necromancer';
const String _monsterWarShamanId = 'monster_war_shaman';
const String _monsterBasiliskId = 'monster_basilisk';
const String _monsterIronGolemId = 'monster_iron_golem';
const String _monsterPhoenixHatchlingId = 'monster_phoenix_hatchling';
const String _monsterTrollBerserkerId = 'monster_troll_berserker';
const String _monsterSpecterId = 'monster_specter';
const String _monsterCyclopsId = 'monster_cyclops';
const String _monsterElderWyrmId = 'monster_elder_wyrm';
const String _monsterLichAcolyteId = 'monster_lich_acolyte';

// Monster loadout by premade monster ID

// Monster loadout by premade monster ID. Each regular monster gets [baseAttack,
// specialSkill]. Boss monsters are NOT listed here - they use basic attacks only.
final Map<String, List<SkillDefinition>> _monsterLoadoutByMonsterId = {
  // Existing regular monsters (reclassified)
  _monsterGoblinScoutId: [_monsterBaseFlyingSwoop, _monsterShadowDive],
  _monsterSkeletonWarriorId: [_monsterBaseBrawlerStrike, _monsterManaSiphon],
  _monsterDarkMageId: [_monsterBaseMagicalBeastVoidBolt, _monsterDarkBurst],
  _monsterForestTrollId: [_monsterBaseBrawlerStrike, _monsterUnwillingPull],
  _monsterShadowBatId: [_monsterBaseFlyingSwoop, _monsterBlindingFlash],
  _monsterSwampWitchId: [_monsterBaseShamanHexStrike, _monsterDarkMend],
  _monsterVenomousSpiderId: [
    _monsterBaseMagicalBeastVoidBolt,
    _monsterCorrosiveVenom,
  ],

  // New regular monsters - Tier 1 (minLevel 1-5)
  _monsterGoblinGruntId: [_monsterBaseBrawlerStrike, _monsterUnwillingPull],
  _monsterSwampRatId: [_monsterBaseFlyingSwoop, _monsterShadowDive],
  _monsterMushroomSporeId: [
    _monsterBaseMagicalBeastVoidBolt,
    _monsterVenomCloud,
  ],
  _monsterSkeletonArcherId: [_monsterBaseFlyingSwoop, _monsterManaSiphon],
  _monsterImpId: [_monsterBaseMagicalBeastVoidBolt, _monsterUnwillingPull],
  _monsterCaveBeetleId: [_monsterBaseBrawlerStrike, _monsterUnwillingPull],
  _monsterFeralWolfId: [_monsterBaseBrawlerStrike, _monsterRendingClaw],
  _monsterBogWitchId: [_monsterBaseShamanHexStrike, _monsterDarkMend],
  _monsterFireSpriteId: [_monsterBaseFlyingSwoop, _monsterManaSiphon],
  _monsterMossGolemId: [_monsterBaseBrawlerStrike, _monsterManaSiphon],

  // New regular monsters - Tier 2 (minLevel 6-12)
  _monsterHarpyId: [_monsterBaseFlyingSwoop, _monsterBlindingFlash],
  _monsterOrcWarriorId: [_monsterBaseBrawlerStrike, _monsterUnwillingPull],
  _monsterShadowWraithId: [
    _monsterBaseMagicalBeastVoidBolt,
    _monsterUnwillingPull,
  ],
  _monsterDireBatId: [_monsterBaseFlyingSwoop, _monsterShadowDive],
  _monsterTunnelCrawlerId: [_monsterBaseBrawlerStrike, _monsterUnwillingPull],
  _monsterCursedShamanId: [_monsterBaseShamanHexStrike, _monsterManaSiphon],
  _monsterWyvernId: [_monsterBaseFlyingSwoop, _monsterCorrosiveVenom],
  _monsterBoneRevenantId: [_monsterBaseBrawlerStrike, _monsterCrushingBlow],
  _monsterNagaSorcererId: [
    _monsterBaseMagicalBeastVoidBolt,
    _monsterFrostNova,
  ],
  _monsterPlagueBearerId: [_monsterBaseShamanHexStrike, _monsterManaSiphon],

  // New regular monsters - Tier 3 (minLevel 13-20)
  _monsterOgreBruteId: [_monsterBaseBrawlerStrike, _monsterUnwillingPull],
  _monsterGargoyleId: [_monsterBaseFlyingSwoop, _monsterManaSiphon],
  _monsterNecromancerId: [_monsterBaseMagicalBeastVoidBolt, _monsterManaSiphon],
  _monsterWarShamanId: [_monsterBaseShamanHexStrike, _monsterManaSiphon],
  _monsterBasiliskId: [_monsterBaseMagicalBeastVoidBolt, _monsterUnwillingPull],
  _monsterIronGolemId: [_monsterBaseBrawlerStrike, _monsterUnwillingPull],
  _monsterPhoenixHatchlingId: [_monsterBaseFlyingSwoop, _monsterDarkBurst],
  _monsterTrollBerserkerId: [_monsterBaseBrawlerStrike, _monsterManaSiphon],

  // New regular monsters - Tier 4 (minLevel 21-30)
  _monsterSpecterId: [_monsterBaseMagicalBeastVoidBolt, _monsterUnwillingPull],
  _monsterCyclopsId: [_monsterBaseBrawlerStrike, _monsterUnwillingPull],
  _monsterElderWyrmId: [_monsterBaseFlyingSwoop, _monsterCorrosiveVenom],
  _monsterLichAcolyteId: [
    _monsterBaseMagicalBeastVoidBolt,
    _monsterSoulSiphon,
  ],
};
