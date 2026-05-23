// Groups achievements. Keep values AND order in sync with the backend
// AchievementCategory enum in
// ScopeBackend/Scope.Domain/Entities/Achievements/AchievementCategory.cs.
// Achievement definitions ship with the app binary rather than through
// sync, so any drift here silently mis-assigns categories.
enum AchievementCategory {
  stats,
  tasks,
  habits,
  goals,
  battle,
  arena,
  dungeons,
  quests,
  journal,
  soldiers,
  misc,
}
