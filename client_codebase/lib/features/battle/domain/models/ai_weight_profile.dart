// Typed weight profile for AI action scoring. Replaces the old Map<String, double> approach
// with compile-time-safe fields. Each weight controls how the AI values a particular aspect
// of an action (damage potential, kill chance, heal urgency, etc.).
class AIWeightProfile {
  const AIWeightProfile({
    this.damageWeight = 0.8,
    this.killBonus = 100.0,
    this.aoeWeight = 0.9,
    this.healWeight = 1.0,
    this.rescueBonus = 25.0,
    this.statusWeight = 8.0,
    this.repeatPenalty = 5.0,
  });

  final double damageWeight;

  final double killBonus;

  final double aoeWeight;

  final double healWeight;

  final double rescueBonus;

  final double statusWeight;

  final double repeatPenalty;
}
