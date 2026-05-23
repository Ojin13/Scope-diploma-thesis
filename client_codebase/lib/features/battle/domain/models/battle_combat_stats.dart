// Immutable identity-stat snapshot for a single combat unit. Created at battle start by
// BattleSetupService and never mutated. These are identity-layer stats (1–99). Derived
// combat magnitudes live on CombatSheet, which is computed by CombatSheetService.
class BattleCombatStats {
  const BattleCombatStats({
    required this.armor,
    required this.strength,
    required this.intelligence,
    required this.speed,
    required this.luck,
    required this.vitality,
  });

  final int armor;
  final int strength;
  final int intelligence;
  final int speed;
  final int luck;
  final int vitality;
}
