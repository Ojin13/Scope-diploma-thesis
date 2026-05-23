import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';

// Pre-computed display stats for a single battle unit. Contains all effective values (with
// buff/debuff modifiers applied), damage reduction percentages, and modifier indicators
// needed by the stats panel UI. Computed upstream so widgets remain pure renderers.
class UnitDisplayStats {
  const UnitDisplayStats({
    required this.name,
    required this.currentHp,
    required this.maxHp,
    required this.effectiveAttack,
    required this.effectiveMagic,
    required this.effectiveArmor,
    required this.effectiveMagicDef,
    required this.effectiveSpeed,
    required this.effectiveMaxHp,
    required this.critPercent,
    required this.dodgePercent,
    required this.physicalDrPercent,
    required this.magicDrPercent,
    required this.strengthMod,
    required this.intelligenceMod,
    required this.speedMod,
    required this.vitalityMod,
    required this.physicalDrMod,
    required this.magicDrMod,
    required this.critMod,
    required this.dodgeMod,
    this.activeEffects = const [],
    this.className,
    this.level,
  });

  // Compute all display stats for unit using effectSystem. Bundles all effective-stat, DR, and
  // modifier lookups into a single call so that widgets receive pre-computed values and never
  // touch domain logic.
  factory UnitDisplayStats.fromUnit(
    BattleUnit unit, {
    required EffectSystem effectSystem,
  }) {
    final effectiveAttack = effectSystem.getEffectiveStat(
      StatType.strength,
      unit,
    );
    final effectiveMagic = effectSystem.getEffectiveStat(
      StatType.intelligence,
      unit,
    );
    final effectiveArmor = effectSystem.getEffectiveStat(
      StatType.armor,
      unit,
    );
    final effectiveMagicDef = effectSystem
        .getEffectiveMagicDefense(unit)
        .round();
    final effectiveSpeed = effectSystem.getEffectiveStat(StatType.speed, unit);
    final effectiveCrit = effectSystem.getEffectiveCritChance(unit);
    final effectiveDodge = effectSystem.getEffectiveDodgeChance(unit);
    final effectiveMaxHp = effectSystem.getEffectiveMaxHp(unit);

    final armorDr =
        effectiveArmor / (effectiveArmor + BattleConstants.defenseK);
    final magicArmorDr =
        effectiveMagicDef / (effectiveMagicDef + BattleConstants.defenseK);

    // Flat damage reduction (e.g. Shield Wall, Hire Bodyguard) stacks multiplicatively with
    // armor-based DR against both damage types.
    final flatDr = effectSystem.getDamageReductionPercent(unit);
    final physicalDr = 1 - (1 - armorDr) * (1 - flatDr);
    final magicDr = 1 - (1 - magicArmorDr) * (1 - flatDr);

    final baseArmor = unit.combatSheet.armorRating.toDouble();
    final baseMagicDef = unit.combatSheet.magicDefenseRating.toDouble();
    final baselinePhysicalDr =
        baseArmor / (baseArmor + BattleConstants.defenseK);
    final baselineMagicDr =
        baseMagicDef / (baseMagicDef + BattleConstants.defenseK);
    final baseCrit = unit.combatSheet.critChance;
    final baseDodge = unit.combatSheet.dodgeChance;

    final className = unit.soldierClassType?.name;

    return UnitDisplayStats(
      name: unit.name,
      className: className != null
          ? '${className[0].toUpperCase()}${className.substring(1)}'
          : null,
      level: unit.level,
      currentHp: unit.currentHp,
      maxHp: unit.maxHp,
      effectiveAttack: effectiveAttack,
      effectiveMagic: effectiveMagic,
      effectiveArmor: effectiveArmor,
      effectiveMagicDef: effectiveMagicDef,
      effectiveSpeed: effectiveSpeed,
      effectiveMaxHp: effectiveMaxHp,
      critPercent: (effectiveCrit * 100).round(),
      dodgePercent: (effectiveDodge * 100).round(),
      physicalDrPercent: physicalDr,
      magicDrPercent: magicDr,
      strengthMod: _modifierSum(unit, StatType.strength),
      intelligenceMod: _modifierSum(unit, StatType.intelligence),
      speedMod: _modifierSum(unit, StatType.speed),
      vitalityMod: _modifierSum(unit, StatType.vitality),
      // Use rounded displayed percents so the indicator reflects an actual visible change and
      // isn't triggered by float-precision noise from the multiplicative DR math.
      physicalDrMod:
          ((physicalDr * 100).round() - (baselinePhysicalDr * 100).round())
              .toDouble(),
      magicDrMod: ((magicDr * 100).round() - (baselineMagicDr * 100).round())
          .toDouble(),
      critMod: ((effectiveCrit * 100).round() - (baseCrit * 100).round())
          .toDouble(),
      dodgeMod: ((effectiveDodge * 100).round() - (baseDodge * 100).round())
          .toDouble(),
      activeEffects: List.unmodifiable(unit.activeEffects),
    );
  }

  final String name;
  final String? className;
  final int? level;

  final int currentHp;
  final int maxHp;

  final int effectiveAttack;
  final int effectiveMagic;
  final int effectiveArmor;
  final int effectiveMagicDef;
  final int effectiveSpeed;
  final int effectiveMaxHp;

  final int critPercent;
  final int dodgePercent;

  final double physicalDrPercent;
  final double magicDrPercent;

  // Net percent modifier sums per stat, used as the row indicator for pure base * (1 + mod)
  // stats (attack, magic, speed, max HP). Positive = buffed, negative = debuffed, zero =
  // unmodified.
  final double strengthMod;
  final double intelligenceMod;
  final double speedMod;
  final double vitalityMod;

  final double physicalDrMod;
  final double magicDrMod;
  final double critMod;
  final double dodgeMod;

  final List<ActiveEffect> activeEffects;

  static double _modifierSum(BattleUnit unit, StatType stat) {
    var sum = 0.0;
    for (final effect in unit.activeEffects) {
      if (effect.statTarget == stat && effect.modType == ModifierType.percent) {
        sum += effect.magnitude;
      }
    }
    return sum;
  }
}
