// Distinguishes the context a fight runs in, so the engine can apply mode-specific tuning
// (e.g. PvP arena damage scaling) without affecting other modes.
enum BattleMode {
  // Standard PvE fights: soldier phase + boss phase in dungeons.
  dungeon,

  // 1v1 player-vs-player auto-battle in the arena. Final damage is scaled by
  // BattleConstants.arenaDamageMultiplier to compensate for the lack of team-synergy
  // mitigation present in dungeons.
  arena,
}
