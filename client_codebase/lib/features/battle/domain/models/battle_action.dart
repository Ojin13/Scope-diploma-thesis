class BattleAction {
  const BattleAction({
    required this.sourceId,
    required this.type,
    this.targetId,
    this.targetIds,
    this.skillId,
  });

  final String sourceId;

  final ActionType type;

  final String? targetId;

  final List<String>? targetIds;

  // Which skill is being used. Required for ActionType.useSkill. Every combat attack -
  // including the class basic attack - is a useSkill action referencing the skill's id.
  final String? skillId;

  // Whether this action targets a single unit.
  bool get isSingleTarget => targetId != null;
}

enum ActionType {
  // Cast a skill (identified by BattleAction.skillId). Basic attacks are also useSkill actions
  // that reference the class's 0-cost basic skill (tagged with SkillDefinition.isBasicAttack).
  useSkill,

  // Swap position with an adjacent ally (costs the full turn).
  swap,

  // Take a defensive stance.
  defend,

  // Voluntarily skip the turn without taking any action.
  skipTurn,
}
