class UnitBaseline {
  const UnitBaseline({
    required this.attackPower,
    required this.magicPower,
    required this.armorPoints,
    required this.magicDefensePoints,
    required this.maxHp,
    required this.speedPoints,
    required this.luckPoints,
    required this.baseDodgeChance,
    required this.basePhysicalDr,
    required this.baseMagicDr,
    required this.armorPenetration,
    required this.critDamageMultiplier,
    required this.magicDamageMultiplier,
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

  final double baseDodgeChance;

  final double basePhysicalDr;

  // Minimum parry chance floor (class perk). Knight uses 0.15 (15%); other classes use 0.0 (no
  // parry). Actual parry chance = max(baseParryChance, physicalDR / 2) at runtime.
  final double baseParryChance;

  final double baseMagicDr;

  // Fraction of defender's physical armor ignored by this unit's physical attacks (class
  // perk). Archer uses 0.30; others use 0.0.
  final double armorPenetration;

  final double critDamageMultiplier;

  final double magicDamageMultiplier;

  // Fraction of Magic Power derived from Strength instead of Intelligence. 0.0 = pure
  // Intelligence (default). 0.2 = 80% INT + 20% STR.
  final double strengthToMagicRatio;
}
