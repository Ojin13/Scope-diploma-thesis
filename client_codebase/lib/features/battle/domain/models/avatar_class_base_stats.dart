import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/unit_baseline.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';

class AvatarClassBaseStats {
  const AvatarClassBaseStats({
    required this.attackPower,
    required this.magicPower,
    required this.armorPoints,
    required this.magicDefensePoints,
    required this.maxHp,
    required this.speedPoints,
    required this.luckPoints,
    this.baseDodgeChance = 0.0,
    this.basePhysicalDr = 0.0,
    this.baseParryChance = 0.0,
    this.baseMagicDr = 0.0,
    this.armorPenetration = 0.0,
    this.critDamageMultiplier = BattleConstants.critDamageMultiplier,
    this.magicDamageMultiplier = 1.0,
    this.strengthToMagicRatio = 0.0,
  });

  final int attackPower;
  final int magicPower;
  final int armorPoints;
  final int magicDefensePoints;
  final int maxHp;
  final int speedPoints;
  final int luckPoints;

  // Flat base dodge chance before speed scaling. Defaults to 0.0. Rogue overrides to 0.20
  // (20%) so the dodge perk is noticeable from level 1 without needing high speed.
  final double baseDodgeChance;

  // Flat base physical DR before armor scaling. Defaults to 0.0. Knight overrides to 0.20
  // (20%) so the physical defense perk is noticeable from level 1.
  final double basePhysicalDr;

  // Minimum parry chance (floor) for classes with the parry perk. Defaults to 0.0 (no parry).
  // Knight overrides to 0.15 (15%). Actual parry chance at runtime = max(baseParryChance,
  // physicalDR / 2). Only triggers against physical attacks, checked after dodge.
  final double baseParryChance;

  // Flat base magic DR before magic defense scaling. Defaults to 0.0. Wizard overrides to 0.20
  // (20%) so the magic defense perk is noticeable from level 1.
  final double baseMagicDr;

  // Fraction of defender's physical armor ignored by this class's physical attacks. Defaults
  // to 0.0 (no penetration). Archer overrides this to 0.30 (30%) as a class perk.
  final double armorPenetration;

  // Damage multiplier applied on critical hits. Defaults to
  // BattleConstants.critDamageMultiplier (1.5×). Archer overrides this to 2.5× as a class
  // perk.
  final double critDamageMultiplier;

  final double magicDamageMultiplier;

  // Fraction of Magic Power derived from Strength instead of Intelligence. 0.0 = pure
  // Intelligence (default). 0.2 = 80% INT + 20% STR. Wizard uses 0.2 so Strength is a
  // meaningful secondary stat.
  final double strengthToMagicRatio;

  // Converts this class base stats to a UnitBaseline for combat derivation. Used for stat
  // allocation preview (without equipment). For the full avatar baseline including equipment,
  // use EquipmentStatsAggregator.
  UnitBaseline toBaseline() => UnitBaseline(
    attackPower: attackPower,
    magicPower: magicPower,
    armorPoints: armorPoints,
    magicDefensePoints: magicDefensePoints,
    maxHp: maxHp,
    speedPoints: speedPoints,
    luckPoints: luckPoints,
    baseDodgeChance: baseDodgeChance,
    basePhysicalDr: basePhysicalDr,
    baseMagicDr: baseMagicDr,
    armorPenetration: armorPenetration,
    critDamageMultiplier: critDamageMultiplier,
    magicDamageMultiplier: magicDamageMultiplier,
    baseParryChance: baseParryChance,
    strengthToMagicRatio: strengthToMagicRatio,
  );

  static const Map<AvatarClass, AvatarClassBaseStats> baseStatsByClass = {
    AvatarClass.knight: AvatarClassBaseStats(
      attackPower: 9,
      magicPower: 3,
      armorPoints: 4,
      magicDefensePoints: 1,
      maxHp: 150,
      speedPoints: 0,
      luckPoints: 0,
      basePhysicalDr: BattleConstants.knightBasePhysicalDr,
      baseMagicDr: BattleConstants.knightBaseMagicDr,
      baseParryChance: BattleConstants.knightMinParryChance,
    ),
    AvatarClass.wizard: AvatarClassBaseStats(
      attackPower: 3,
      magicPower: 10,
      armorPoints: 1,
      magicDefensePoints: 4,
      maxHp: 100,
      speedPoints: 0,
      luckPoints: 0,
      baseMagicDr: BattleConstants.wizardBaseMagicDr,
      magicDamageMultiplier: BattleConstants.wizardMagicDamageMultiplier,
      strengthToMagicRatio: 0.2,
    ),

    AvatarClass.archer: AvatarClassBaseStats(
      attackPower: 10,
      magicPower: 3,
      armorPoints: 2,
      magicDefensePoints: 1,
      maxHp: 130,
      speedPoints: 1,
      luckPoints: 0,
      baseDodgeChance: BattleConstants.archerBaseDodgeChance,
      armorPenetration: BattleConstants.archerArmorPenetration,
      critDamageMultiplier: BattleConstants.archerCritDamageMultiplier,
    ),
    AvatarClass.rogue: AvatarClassBaseStats(
      attackPower: 8,
      magicPower: 3,
      armorPoints: 1,
      magicDefensePoints: 1,
      maxHp: 120,
      speedPoints: 1,
      luckPoints: 2,
      baseDodgeChance: BattleConstants.rogueBaseDodgeChance,
      critDamageMultiplier: BattleConstants.rogueCritDamageMultiplier,
    ),
  };

  static AvatarClassBaseStats forClass(AvatarClass avatarClass) {
    return baseStatsByClass[avatarClass]!;
  }
}
