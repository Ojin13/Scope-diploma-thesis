enum TargetScope {
  // Melee: can only target the front enemy.
  singleFrontOnly,

  // Ranged: can target any enemy position.
  singleAny,

  // AoE: hits all enemies.
  allEnemies,

  // Target one ally (heals/buffs).
  singleAlly,

  // Target all allies (AoE buffs).
  allAllies,

  // Self-only (self-buffs, taunt).
  selfOnly,
}
