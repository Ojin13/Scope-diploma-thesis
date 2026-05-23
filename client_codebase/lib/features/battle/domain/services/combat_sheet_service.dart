import 'dart:math';

import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope/features/battle/domain/models/unit_baseline.dart';

@injectable
class CombatSheetService {
  CombatSheet derive({
    required UnitBaseline baseline,
    required BattleCombatStats identityAttributes,
    double powerScalar = 1.0,
  }) {
    final strengthStat = _clampIdentityAttribute(identityAttributes.strength);
    final intelligenceStat = _clampIdentityAttribute(
      identityAttributes.intelligence,
    );
    final vitalityStat = _clampIdentityAttribute(identityAttributes.vitality);

    // Speed and luck: add class/equipment points to identity attributes. Raw values are NOT
    // clamped - equipment can push beyond 99.
    final effectiveSpeedStat = identityAttributes.speed + baseline.speedPoints;
    final effectiveLuckStat = identityAttributes.luck + baseline.luckPoints;

    final rawAttackPower =
        baseline.attackPower + strengthStat * BattleConstants.attackPerStrength;

    final effectiveMagicStat = _applyStrengthToMagicBlend(
      intelligenceStat,
      strengthStat,
      baseline.strengthToMagicRatio,
    );
    final rawMagicPower =
        baseline.magicPower +
        (effectiveMagicStat * BattleConstants.magicPerIntelligence).round();

    final rawMaxHp =
        baseline.maxHp + vitalityStat * BattleConstants.hpPerVitality;

    // Apply powerScalar to attack, magic, and HP. This multiplies the TOTAL derived value,
    // making scalar equally effective at all levels regardless of how much comes from base vs
    // stats.
    final attackPower = (rawAttackPower * powerScalar).round();
    final magicPower = (rawMagicPower * powerScalar).round();
    final maxHp = (rawMaxHp * powerScalar).round();

    // Physical defense: add class/equipment armor points to identity attribute (unclamped -
    // equipment can push beyond 99, like speed/luck). NOT affected by powerScalar - DR is
    // percentage-based and capped.
    final effectiveArmorStat = identityAttributes.armor + baseline.armorPoints;

    // Magic defense: intelligence contributes at half rate (0.5×) plus gear. Kept as double to
    // avoid rounding away single-point increments.
    final effectiveMagicDefStat =
        identityAttributes.intelligence * BattleConstants.magicDefIntRatio +
        baseline.magicDefensePoints;

    // Compute DR via linear formula, then back-compute synthetic rating for CombatSheet
    // (DamageCalculator uses rating / (rating + K)).
    final physicalDr = min(
      BattleConstants.maxPhysicalDr,
      baseline.basePhysicalDr +
          BattleConstants.physicalDrPerPoint * effectiveArmorStat,
    );
    final armorRating = _backComputeRating(physicalDr);

    final magicDr = min(
      BattleConstants.maxMagicDr,
      baseline.baseMagicDr +
          BattleConstants.magicDrPerPoint * effectiveMagicDefStat,
    );
    final magicDefenseRating = _backComputeRating(magicDr);

    final speedRating =
        BattleConstants.flatBaseSpeed +
        effectiveSpeedStat * BattleConstants.speedPerPoint;

    final critChance = min(
      BattleConstants.maxCritChance,
      BattleConstants.baseCritChance +
          BattleConstants.critPerLuckPoint * effectiveLuckStat,
    );

    // Dodge uses a flat base (Rogue: 20%) plus unclamped effective speed scaled by
    // dodgePerSpeedPoint (0.002 for all classes). The 40% hard cap prevents RNG dominance
    // regardless of class.
    final dodgeChance = min(
      BattleConstants.maxDodgeChance,
      baseline.baseDodgeChance +
          BattleConstants.dodgePerSpeedPoint * effectiveSpeedStat,
    );

    return CombatSheet(
      attackPower: attackPower,
      magicPower: magicPower,
      armorRating: armorRating,
      magicDefenseRating: magicDefenseRating,
      maxHp: maxHp,
      speedRating: speedRating,
      critChance: critChance,
      dodgeChance: dodgeChance,
      armorPenetration: baseline.armorPenetration,
      critDamageMultiplier: baseline.critDamageMultiplier,
      magicDamageMultiplier: baseline.magicDamageMultiplier,
      baseParryChance: baseline.baseParryChance,
    );
  }

  int _clampIdentityAttribute(int value) {
    return value.clamp(
      BattleConstants.minIdentityAttribute,
      BattleConstants.maxIdentityAttribute,
    );
  }

  // Blends intelligence with strength for magic-primary classes. ratio is the strength
  // contribution (0.2 = 80% INT + 20% STR). Returns a double to avoid rounding away fractional
  // contributions (e.g. Wizard ratio 0.2 means each STR point adds 0.2 to the blend).
  double _applyStrengthToMagicBlend(
    int intelligenceStat,
    int strengthStat,
    double ratio,
  ) {
    if (ratio <= 0) {
      return intelligenceStat.toDouble();
    }
    return (1 - ratio) * intelligenceStat + ratio * strengthStat;
  }

  // Back-computes a synthetic rating from a DR percentage. DamageCalculator uses DR = rating /
  // (rating + K). Given the target DR, we solve for rating: rating = K × DR / (1 - DR).
  int _backComputeRating(double dr) {
    if (dr >= 1.0) {
      return (BattleConstants.defenseK * 100).round();
    }
    if (dr <= 0) {
      return 0;
    }
    return (BattleConstants.defenseK * dr / (1 - dr)).round();
  }
}
