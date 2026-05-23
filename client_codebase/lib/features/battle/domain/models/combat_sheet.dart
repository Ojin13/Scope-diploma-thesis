import 'package:scope/features/battle/domain/models/battle_constants.dart';

class CombatSheet {
  const CombatSheet({
    required this.attackPower,
    required this.magicPower,
    required this.armorRating,
    required this.magicDefenseRating,
    required this.maxHp,
    required this.speedRating,
    required this.critChance,
    required this.dodgeChance,
    this.armorPenetration = 0.0,
    this.critDamageMultiplier = 1.5,
    this.magicDamageMultiplier = 1.0,
    this.baseParryChance = 0.0,
  });

  final int attackPower;
  final int magicPower;
  final int armorRating;
  final int magicDefenseRating;
  final int maxHp;
  final int speedRating;
  final double critChance;
  final double dodgeChance;

  // Fraction of defender's physical armor ignored by this unit's physical attacks. Defaults to
  // 0.0 (Archer class perk: 0.30).
  final double armorPenetration;

  final double critDamageMultiplier;

  final double magicDamageMultiplier;

  // Minimum parry chance floor (Knight class perk: 0.15). At runtime, parry chance =
  // max(baseParryChance, effectivePhysicalDR / 2). Only triggers against physical attacks.
  final double baseParryChance;

  // Physical damage reduction as a fraction (0.0–1.0). Formula: armorRating / (armorRating +
  // K).
  double get physicalDamageReduction =>
      armorRating / (armorRating + BattleConstants.defenseK);

  // Magic damage reduction as a fraction (0.0–1.0). Formula: magicDefenseRating /
  // (magicDefenseRating + K).
  double get magicDamageReduction =>
      magicDefenseRating / (magicDefenseRating + BattleConstants.defenseK);

  CombatSheet copyWith({
    int? attackPower,
    int? magicPower,
    int? armorRating,
    int? magicDefenseRating,
    int? maxHp,
    int? speedRating,
    double? critChance,
    double? dodgeChance,
    double? armorPenetration,
    double? critDamageMultiplier,
    double? magicDamageMultiplier,
    double? baseParryChance,
  }) {
    return CombatSheet(
      attackPower: attackPower ?? this.attackPower,
      magicPower: magicPower ?? this.magicPower,
      armorRating: armorRating ?? this.armorRating,
      magicDefenseRating: magicDefenseRating ?? this.magicDefenseRating,
      maxHp: maxHp ?? this.maxHp,
      speedRating: speedRating ?? this.speedRating,
      critChance: critChance ?? this.critChance,
      dodgeChance: dodgeChance ?? this.dodgeChance,
      armorPenetration: armorPenetration ?? this.armorPenetration,
      critDamageMultiplier: critDamageMultiplier ?? this.critDamageMultiplier,
      magicDamageMultiplier:
          magicDamageMultiplier ?? this.magicDamageMultiplier,
      baseParryChance: baseParryChance ?? this.baseParryChance,
    );
  }
}
