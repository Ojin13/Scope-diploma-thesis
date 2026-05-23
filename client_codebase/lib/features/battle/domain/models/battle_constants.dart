abstract class BattleConstants {
  static const int minIdentityAttribute = 1;

  static const int maxIdentityAttribute = 99;

  // Identity attributes add flat amounts to game stats: gameStat = equipmentBase +
  // (identityAttribute × flatPerPoint) This ensures every invested point produces a visible,
  // predictable change regardless of how small the equipment base is.

  static const int attackPerStrength = 10;

  // Flat magic power gained per point of Intelligence. For classes with strengthToMagicRatio >
  // 0, effective INT is blended with STR before applying this rate.
  static const int magicPerIntelligence = 10;

  static const int hpPerVitality = 30;

  static const int speedPerPoint = 2;

  static const double defenseK = 5000;

  // DESIGN RULE: Per-point rates are global and must never vary by class. Class perks use flat
  // base values (e.g. knightBasePhysicalDr) instead. See AvatarClassBaseStats for full
  // rationale.

  // Physical DR per point of effective armor stat (avatar path). effectiveArmorStat =
  // identityAttributes.armor + armorPoints.
  static const double physicalDrPerPoint = 0.005;

  static const double maxPhysicalDr = 0.50;

  // Magic DR per effective magic defense point (avatar path). effectiveMagicDefStat = (INT ×
  // magicDefIntRatio) + magicDefensePoints.
  static const double magicDrPerPoint = 0.004;

  // Fraction of Intelligence identity attribute that contributes to magic defense (avatar
  // path). 0.5 = half rate, so INT scales Magic Power at full rate but Magic DR at half the
  // per-point rate compared to Armor → Physical DR.
  static const double magicDefIntRatio = 0.5;

  static const double maxMagicDr = 0.35;

  static const double baseCritChance = 0.05;

  static const double critPerLuckPoint = 0.0045;

  static const double maxCritChance = 0.50;

  static const double critDamageMultiplier = 1.5;

  static const double dodgePerSpeedPoint = 0.002;

  static const double maxDodgeChance = 0.40;

  static const double rogueBaseDodgeChance = 0.20;

  static const double rogueCritDamageMultiplier = 1.75;

  // Minimum variance multiplier applied to raw damage (inclusive). Damage is multiplied by a
  // random value in [damageVarianceMin, 1.0].
  static const double damageVarianceMin = 0.8;

  static const int minimumDamage = 1;

  static const double arenaDamageMultiplier = 0.8;

  static const double healCapPercent = 0.50;

  static const double warCryDamageBonus = 0.50;

  static const int warCryDuration = 2;

  static const int tauntDuration = 3;

  static const double heavyBlowMultiplier = 2;

  static const double frostSpikeDamageMultiplier = 0.8;

  static const double frostSpikeSpeedDebuff = -0.50;

  static const int frostSpikeDebuffDuration = 2;

  static const double discordantNoteArmorDebuff = -0.3;

  static const double discordantNoteDodgeDebuff = -0.3;

  static const int discordantNoteDebuffDuration = 2;

  static const double shieldWallDamageReduction = 0.50;

  static const int shieldWallDuration = 3;

  static const double arcaneSurgeMultiplier = 3;

  // Rallying Anthem: speed buff magnitude (+100%). Doubles ally speed in CTB - each ally acts
  // ~twice as often for 2 turns. Costs 5 charges (requires saving), so the payoff must be
  // significant.
  static const double rallyingAnthemSpeedBuff = 1;

  static const int rallyingAnthemDuration = 2;

  // Knight's flat base physical DR (20%), applied before armor scaling. Ensures the physical
  // defense perk is noticeable from level 1.
  static const double knightBasePhysicalDr = 0.20;

  // Knight's flat base magic DR (5%). Heavy armor provides minor magic resistance, preventing
  // the Knight vs MagicalBeast matchup from being an unwinnable hard-counter (0% → ~15-25% win
  // rate).
  static const double knightBaseMagicDr = 0.05;

  // Knight's minimum parry chance (15%). Parry chance = max(this, physicalDR / 2). Applies to
  // physical attacks at full effectiveness and magical attacks at magicParryEffectiveness
  // (50%). Checked independently after dodge.
  static const double knightMinParryChance = 0.15;

  static const double maxParryChance = 0.30;

  static const double magicParryEffectiveness = 0.50;

  // Archer's flat base dodge chance (12%). Ranged fighter maintains distance, harder to pin
  // down. Gives survivability without overlapping Rogue's 20%.
  static const double archerBaseDodgeChance = 0.12;

  static const double archerArmorPenetration = 0.30;

  static const double archerCritDamageMultiplier = 2.5;

  // Wizard's flat base magic DR (20%), applied before magic defense scaling. Ensures the magic
  // defense perk is noticeable from level 1.
  static const double wizardBaseMagicDr = 0.20;

  static const double wizardMagicDamageMultiplier = 1.2;

  // Fully decoupled from avatar constants - soldier classes (Knight, Mage, Healer, Bard,
  // Merchant) are distinct from avatar classes (Knight, Wizard, Archer, Rogue). Even where
  // values currently match, separate constants allow independent tuning.

  static const double soldierKnightBasePhysicalDr = 0.20;

  static const double soldierMageBaseMagicDr = 0.20;

  static const double soldierMageMagicDamageMultiplier = 1.2;

  static const double soldierHealerBaseMagicDr = 0.20;

  static const double soldierBardBaseDodgeChance = 0.20;

  // Fully decoupled from avatar and soldier constants - monster classes (Brawler, Magical
  // Beast, Shaman, Flying) are distinct entities.

  static const double brawlerBasePhysicalDr = 0.10;

  static const double magicalBeastBaseMagicDr = 0.10;

  static const double magicalBeastMagicDamageMultiplier = 1.2;

  static const double shamanBaseMagicDr = 0.10;

  static const double flyingBaseDodgeChance = 0.20;

  static const double maxDamageReductionPercent = 0.75;

  // Flat base speed rating used by all units, level-independent. Speed rating = flatBaseSpeed
  // + effectiveSpeed × speedPerPoint.
  static const int flatBaseSpeed = 100;

  // Base tick cost before speed scaling: tick_cost = baseTicks / effectiveSpeed.
  static const int baseTicks = 10000;

  static const double speedModifierMin = 0.5;

  static const double speedModifierMax = 2;

  static const double rescueHpThreshold = 0.35;

  static const int timelinePreviewCount = 6;

  static const int maxCharges = 10;

  static const int startingCharges = 2;

  static const int turnStartChargeGain = 1;

  // Charges gained after a player unit performs any action that resolves into an attack or
  // skill cast (basic attack or any skill, regardless of whether the skill itself costs
  // charges). This is on top of the turnStartChargeGain granted unconditionally at turn start.
  static const int actionChargeGain = 1;
}
