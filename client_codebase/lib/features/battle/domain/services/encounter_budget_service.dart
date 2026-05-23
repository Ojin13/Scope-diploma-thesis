import 'dart:math';

import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/domain/models/avatar_class_base_stats.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/class_combat_profile.dart';
import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope/features/battle/domain/models/unit_baseline.dart';
import 'package:scope/features/battle/domain/services/combat_sheet_service.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/domain/item_catalog/item_budget_calculator.dart';
import 'package:scope_core/layers/domain/services/avatar_stats_service.dart';
import 'package:scope_core/layers/domain/services/identity_attributes_allocation_service.dart';

@injectable
class EncounterBudgetService {
  EncounterBudgetService(this._combatSheetService);

  final CombatSheetService _combatSheetService;

  // Archetype weight → stat conversion constants

  // Weight share at which a monster reaches 100% of the reference DR. 0.25 → an archetype with
  // 25%+ armor weight gets the full reference physical DR budget. Same constant applied to INT
  // weight → magic DR.
  static const double _archetypeDrSaturationShare = 0.25;

  // Max speed-rating bonus above flatBaseSpeed, awarded to a hypothetical 100%-speed-weight
  // archetype. Real archetypes cap around 25% → ~+50.
  static const int _archetypeMaxSpeedBonus = 200;

  static const double _archetypeMaxCritBonus = 0.30;

  // Max dodge-chance bonus above the monster profile's base, awarded to a 100%-speed
  // archetype. Real archetypes cap around 23% → ~+3.5%.
  static const double _archetypeMaxDodgeBonus = 0.15;

  static const double _referencePrimaryOffenseShare = 0.40;
  static const double _referenceSecondaryOffenseShare = 0.10;

  static const _difficultyBreakpoints = [
    (1, 0.55),
    (5, 0.58),
    (10, 0.62),
    (15, 0.70),
    (25, 0.75),
    (40, 0.86),
    (60, 0.93),
    (80, 1.00),
    (99, 1.06),
  ];

  static double bossBalanceRatioAt(int level) {
    return _lerpBreakpoints(_difficultyBreakpoints, level);
  }

  static const _soldierDifficultyBreakpoints = [
    (1, 0.60), // L1: first battle - easy win (Day 1)
    (3, 0.72), // L3: some challenge (Day 3)
    (5, 0.80), // L5: noticeable (Week 1)
    (10, 0.92), // L10: real fights (Week 3)
    (20, 0.95), // L20: committed (Month 3) - peak challenge
    (50, 0.92), // L50: steady challenge for veterans (~1 year)
    (99, 0.86), // L99: endgame eases slightly so dedicated players can push
  ];

  static double soldierBalanceRatioAt(int level) {
    return _lerpBreakpoints(_soldierDifficultyBreakpoints, level);
  }

  static const _gearFillBreakpoints = [
    (1, 0.00),
    (2, 0.00),
    (3, 0.25),
    (4, 0.45),
    (5, 0.63),
    (6, 0.85),
    (7, 1.00),
  ];

  static double gearFillFractionAt(int level) {
    return _lerpBreakpoints(_gearFillBreakpoints, level);
  }

  static const double _equipApFraction = 0.43;
  static const double _equipHpFraction = 0.218;
  static const double _equipArmorFraction = 0.227;
  static const double _equipSpeedFraction = 0.055;
  // Luck and MagicDef are 0 in real Knight templates - removed from reference. Necklace's
  // MagicPower (7%) is excluded since Knight doesn't benefit from it.

  CombatSheet deriveBossMonsterSheet({
    required int level,
    required Map<String, int> archetypeWeights,
    required MonsterClassType monsterClass,
    double powerScalar = 1.0,
  }) {
    final physical = _isPhysicalArchetype(archetypeWeights);
    final referenceSheet = _deriveReferenceAvatarSheet(
      level: level,
      physical: physical,
    );
    final monsterProfile = ClassCombatProfile.monsterProfiles[monsterClass]!;
    return _scaleSheet(
      reference: referenceSheet,
      ratio: bossBalanceRatioAt(level),
      powerScalar: powerScalar,
      weights: archetypeWeights,
      profile: monsterProfile,
    );
  }

  CombatSheet deriveSoldierMonsterSheet({
    required int level,
    required Map<String, int> archetypeWeights,
    required MonsterClassType monsterClass,
    double powerScalar = 1.0,
  }) {
    final physical = _isPhysicalArchetype(archetypeWeights);
    final referenceSheet = _deriveReferenceSoldierSheet(
      level: level,
      physical: physical,
    );
    final monsterProfile = ClassCombatProfile.monsterProfiles[monsterClass]!;
    return _scaleSheet(
      reference: referenceSheet,
      ratio: soldierBalanceRatioAt(level),
      powerScalar: powerScalar,
      weights: archetypeWeights,
      profile: monsterProfile,
    );
  }

  bool _isPhysicalArchetype(Map<String, int> weights) {
    final strWeight = weights['strengthWeight'] ?? 0;
    final intWeight = weights['intelligenceWeight'] ?? 0;
    return strWeight >= intWeight;
  }

  CombatSheet _scaleSheet({
    required CombatSheet reference,
    required double ratio,
    required double powerScalar,
    required Map<String, int> weights,
    required ClassCombatProfile profile,
  }) {
    final totalWeight = weights.values.fold<int>(0, (s, w) => s + w);
    if (totalWeight == 0) {
      return const CombatSheet(
        attackPower: 1,
        magicPower: 1,
        armorRating: 0,
        magicDefenseRating: 0,
        maxHp: 1,
        speedRating: BattleConstants.flatBaseSpeed,
        critChance: BattleConstants.baseCritChance,
        dodgeChance: 0,
      );
    }

    final strFrac = (weights['strengthWeight'] ?? 0) / totalWeight;
    final armorFrac = (weights['armorWeight'] ?? 0) / totalWeight;
    final speedFrac = (weights['speedWeight'] ?? 0) / totalWeight;
    final luckFrac = (weights['luckWeight'] ?? 0) / totalWeight;
    final intFrac = (weights['intelligenceWeight'] ?? 0) / totalWeight;

    final isPhysical = strFrac >= intFrac;
    final attackPower =
        ((isPhysical ? reference.attackPower : reference.magicPower) *
                ratio *
                powerScalar)
            .round();
    final magicPower =
        ((isPhysical ? reference.magicPower : reference.attackPower) *
                ratio *
                powerScalar)
            .round();
    final maxHp = (reference.maxHp * ratio * powerScalar).round();

    // Defensive stats: archetype weights determine how tanky vs evasive. Scale the reference DR
    // by armor weight fraction (tankier = higher DR). Armor-heavy archetypes approach the
    // reference DR, light archetypes get less.
    final armorScale = (armorFrac / _archetypeDrSaturationShare).clamp(
      0.0,
      1.0,
    );
    final physicalDr =
        reference.physicalDamageReduction * armorScale + profile.basePhysicalDr;
    final clampedPhysicalDr = physicalDr.clamp(
      0.0,
      BattleConstants.maxPhysicalDr,
    );
    final armorRating = _backComputeRating(clampedPhysicalDr);

    final magicDefScale = (intFrac / _archetypeDrSaturationShare).clamp(
      0.0,
      1.0,
    );
    final magicDr =
        reference.magicDamageReduction * magicDefScale + profile.baseMagicDr;
    final clampedMagicDr = magicDr.clamp(0.0, BattleConstants.maxMagicDr);
    final magicDefenseRating = _backComputeRating(clampedMagicDr);

    final speedBonus = (speedFrac * _archetypeMaxSpeedBonus).round();
    final speedRating = BattleConstants.flatBaseSpeed + speedBonus;

    final critBonus = luckFrac * _archetypeMaxCritBonus;
    final critChance = min(
      BattleConstants.maxCritChance,
      BattleConstants.baseCritChance + critBonus,
    );

    final dodgeBonus = speedFrac * _archetypeMaxDodgeBonus;
    final dodgeChance = min(
      BattleConstants.maxDodgeChance,
      profile.baseDodgeChance + dodgeBonus,
    );

    return CombatSheet(
      attackPower: max(1, attackPower),
      magicPower: max(1, magicPower),
      armorRating: armorRating,
      magicDefenseRating: magicDefenseRating,
      maxHp: max(1, maxHp),
      speedRating: speedRating,
      critChance: critChance,
      dodgeChance: dodgeChance,
      armorPenetration: profile.armorPenetration,
      critDamageMultiplier: profile.critDamageMultiplier,
      magicDamageMultiplier: profile.magicDamageMultiplier,
      baseParryChance: profile.baseParryChance,
    );
  }

  CombatSheet _deriveReferenceAvatarSheet({
    required int level,
    required bool physical,
  }) {
    final safeLevel = level.clamp(1, 99);
    final avatarClass = physical ? AvatarClass.knight : AvatarClass.wizard;
    final classBase = AvatarClassBaseStats.forClass(avatarClass);
    final gearFill = gearFillFractionAt(safeLevel);

    final totalBu = ItemBudgetCalculator.totalBudgetAtLevel(safeLevel);
    final equipAp =
        (totalBu *
                _equipApFraction *
                gearFill /
                ItemBudgetCalculator.statBuCost['attackPower']!)
            .round();
    final equipHp =
        (totalBu *
                _equipHpFraction *
                gearFill /
                ItemBudgetCalculator.statBuCost['maxHp']!)
            .round();
    final equipArmor =
        (totalBu *
                _equipArmorFraction *
                gearFill /
                ItemBudgetCalculator.statBuCost['armorPoints']!)
            .round();
    final equipSpeed =
        (totalBu *
                _equipSpeedFraction *
                gearFill /
                ItemBudgetCalculator.statBuCost['speedPoints']!)
            .round();
    final baseline = UnitBaseline(
      attackPower: classBase.attackPower + equipAp,
      magicPower: classBase.magicPower,
      armorPoints: classBase.armorPoints + equipArmor,
      magicDefensePoints: classBase.magicDefensePoints,
      maxHp: classBase.maxHp + equipHp,
      speedPoints: classBase.speedPoints + equipSpeed,
      luckPoints: classBase.luckPoints,
      baseDodgeChance: classBase.baseDodgeChance,
      basePhysicalDr: classBase.basePhysicalDr,
      baseMagicDr: classBase.baseMagicDr,
      armorPenetration: classBase.armorPenetration,
      critDamageMultiplier: classBase.critDamageMultiplier,
      magicDamageMultiplier: classBase.magicDamageMultiplier,
      baseParryChance: classBase.baseParryChance,
      strengthToMagicRatio: classBase.strengthToMagicRatio,
    );

    // Skill points split 40/10/50 primary/secondary/VIT so the reference carries real offense on
    // its primary side and a small off-stat channel. Equipment MP is intentionally 0 (Knight
    // gear has no MP); for the magical reference, MP comes purely from INT skill points.
    final totalSkillPoints =
        IdentityAttributesAllocationService.calculateTotalSkillPoints(
          level: safeLevel,
          pointsPerLevel: AvatarStatsService.skillPointsPerLevel,
        );
    final initial = AvatarStatsService.getInitialStats(avatarClass);
    final primaryAlloc = (totalSkillPoints * _referencePrimaryOffenseShare)
        .floor();
    final secondaryAlloc = (totalSkillPoints * _referenceSecondaryOffenseShare)
        .floor();
    final vitAlloc = totalSkillPoints - primaryAlloc - secondaryAlloc;

    final strAlloc = physical ? primaryAlloc : secondaryAlloc;
    final intAlloc = physical ? secondaryAlloc : primaryAlloc;

    return _combatSheetService.derive(
      baseline: baseline,
      identityAttributes: BattleCombatStats(
        armor: initial.armor,
        strength: initial.strength + strAlloc,
        intelligence: initial.intelligence + intAlloc,
        speed: initial.speed,
        luck: initial.luck,
        vitality: initial.vitality + vitAlloc,
      ),
    );
  }

  CombatSheet _deriveReferenceSoldierSheet({
    required int level,
    required bool physical,
  }) {
    final safeLevel = level.clamp(1, 99);
    final profile = physical
        ? ClassCombatProfile.soldierProfiles[SoldierClassType.knight]!
        : ClassCombatProfile.soldierProfiles[SoldierClassType.mage]!;

    final totalSkillPoints =
        IdentityAttributesAllocationService.calculateTotalSkillPoints(
          level: safeLevel,
          pointsPerLevel: 3,
        );
    final primaryAlloc = (totalSkillPoints * _referencePrimaryOffenseShare)
        .floor();
    final secondaryAlloc = (totalSkillPoints * _referenceSecondaryOffenseShare)
        .floor();
    final vitAlloc = totalSkillPoints - primaryAlloc - secondaryAlloc;

    final strAlloc = physical ? primaryAlloc : secondaryAlloc;
    final intAlloc = physical ? secondaryAlloc : primaryAlloc;

    return _combatSheetService.derive(
      baseline: profile.toBaseline(),
      identityAttributes: BattleCombatStats(
        armor: 4,
        strength: 3 + strAlloc,
        intelligence: 1 + intAlloc,
        speed: 4,
        luck: 1,
        vitality: 4 + vitAlloc,
      ),
    );
  }

  // Helpers

  int _backComputeRating(double dr) {
    if (dr >= 1.0) return (BattleConstants.defenseK * 100).round();
    if (dr <= 0) return 0;
    return (BattleConstants.defenseK * dr / (1 - dr)).round();
  }

  static double _lerpBreakpoints(
    List<(int, double)> breakpoints,
    int level,
  ) {
    if (level <= breakpoints.first.$1) return breakpoints.first.$2;
    if (level >= breakpoints.last.$1) return breakpoints.last.$2;

    for (var i = 0; i < breakpoints.length - 1; i++) {
      final (startLevel, startValue) = breakpoints[i];
      final (endLevel, endValue) = breakpoints[i + 1];
      if (level >= startLevel && level <= endLevel) {
        final t = (level - startLevel) / (endLevel - startLevel);
        return startValue + t * (endValue - startValue);
      }
    }

    return breakpoints.last.$2;
  }
}
