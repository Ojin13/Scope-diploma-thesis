import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/unit_baseline.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';

class ClassCombatProfile {
  const ClassCombatProfile({
    this.attackPower = 9,
    this.magicPower = 3,
    this.armorPoints = 2,
    this.magicDefensePoints = 1,
    this.maxHp = 120,
    this.speedPoints = 0,
    this.luckPoints = 0,
    this.basePhysicalDr = 0.0,
    this.baseMagicDr = 0.0,
    this.baseDodgeChance = 0.0,
    this.armorPenetration = 0.0,
    this.critDamageMultiplier = BattleConstants.critDamageMultiplier,
    this.magicDamageMultiplier = 1.0,
    this.baseParryChance = 0.0,
    this.strengthToMagicRatio = 0.0,
  });

  final int attackPower;

  final int magicPower;

  final int armorPoints;

  final int magicDefensePoints;

  final int maxHp;

  final int speedPoints;

  final int luckPoints;

  final double basePhysicalDr;

  final double baseMagicDr;

  final double baseDodgeChance;

  final double armorPenetration;

  final double critDamageMultiplier;

  final double magicDamageMultiplier;

  final double baseParryChance;

  // Fraction of Magic Power derived from Strength instead of Intelligence. 0.0 = pure
  // Intelligence (default). 0.2 = 80% INT + 20% STR.
  final double strengthToMagicRatio;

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

  static const defaultProfile = ClassCombatProfile();

  // Per-class combat profiles for soldiers. Knight and Mage match their avatar counterparts
  // (Knight, Wizard) exactly. Healer and Bard have unique bases within the avatar stat range.
  static const Map<SoldierClassType, ClassCombatProfile> soldierProfiles = {
    SoldierClassType.knight: ClassCombatProfile(
      armorPoints: 4,
      maxHp: 150,
      basePhysicalDr: BattleConstants.soldierKnightBasePhysicalDr,
    ),
    SoldierClassType.mage: ClassCombatProfile(
      attackPower: 3,
      magicPower: 10,
      armorPoints: 1,
      magicDefensePoints: 4,
      maxHp: 100,
      baseMagicDr: BattleConstants.soldierMageBaseMagicDr,
      magicDamageMultiplier: BattleConstants.soldierMageMagicDamageMultiplier,
      strengthToMagicRatio: 0.2,
    ),
    SoldierClassType.healer: ClassCombatProfile(
      attackPower: 4,
      magicPower: 8,
      magicDefensePoints: 4,
      baseMagicDr: BattleConstants.soldierHealerBaseMagicDr,
      strengthToMagicRatio: 0.2,
    ),
    SoldierClassType.bard: ClassCombatProfile(
      attackPower: 7,
      magicPower: 7,
      magicDefensePoints: 2,
      maxHp: 115,
      baseDodgeChance: BattleConstants.soldierBardBaseDodgeChance,
    ),
  };

  // Per-class combat profiles for monsters. Brawler and MagicalBeast match their avatar
  // counterparts (Knight, Wizard). Shaman and Flying have unique bases within the avatar stat
  // range.
  static const Map<MonsterClassType, ClassCombatProfile> monsterProfiles = {
    MonsterClassType.brawler: ClassCombatProfile(
      armorPoints: 4,
      maxHp: 150,
      basePhysicalDr: BattleConstants.brawlerBasePhysicalDr,
    ),
    MonsterClassType.magicalBeast: ClassCombatProfile(
      attackPower: 3,
      magicPower: 10,
      armorPoints: 1,
      magicDefensePoints: 4,
      maxHp: 100,
      baseMagicDr: BattleConstants.magicalBeastBaseMagicDr,
      magicDamageMultiplier: BattleConstants.magicalBeastMagicDamageMultiplier,
      strengthToMagicRatio: 0.2,
    ),
    MonsterClassType.shaman: ClassCombatProfile(
      attackPower: 4,
      magicPower: 8,
      magicDefensePoints: 4,
      baseMagicDr: BattleConstants.shamanBaseMagicDr,
      strengthToMagicRatio: 0.2,
    ),
    MonsterClassType.flying: ClassCombatProfile(
      armorPoints: 1,
      maxHp: 85,
      baseDodgeChance: BattleConstants.flyingBaseDodgeChance,
    ),
  };
}
