// Events stored locally and synced to the backend in batches.
enum UserEventType {
  // Payload: { habitId, isAdded } - premade habit user count delta.
  premadeHabitChange,

  // Payload: { goldAmount, expAmount, reason } - gold and/or XP grant.
  grantReward,

  // No payload, the event itself means the checklist is done.
  checklistCompleted,

  // Payload: { username }
  usernameChanged,

  // Payload: { armor, strength, intelligence, speed, luck, vitality }
  identityAttributesUpdated,

  // Payload: real-life stats computed client-side from habits and
  // journal data: strength, intelligence, social, vitality, clarity.
  realLifeStatsUpdated,

  // Payload: { goalId, isAdded } - premade goal user count delta.
  premadeGoalChange,
}
