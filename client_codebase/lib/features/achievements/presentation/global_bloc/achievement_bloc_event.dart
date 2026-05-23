part of 'achievement_bloc.dart';

@freezed
sealed class AchievementBlocEvent with _$AchievementBlocEvent {
  const factory AchievementBlocEvent.watchDefinitions() =
      _WatchDefinitionsEvent;

  const factory AchievementBlocEvent.watchRealLifeStats() =
      _WatchRealLifeStatsEvent;

  const factory AchievementBlocEvent.watchHabits() = _WatchHabitsEvent;

  const factory AchievementBlocEvent.watchGoals() = _WatchGoalsEvent;

  const factory AchievementBlocEvent.watchJournal() = _WatchJournalEvent;

  const factory AchievementBlocEvent.watchSoldiers() = _WatchSoldiersEvent;

  const factory AchievementBlocEvent.watchEquipment() = _WatchEquipmentEvent;

  const factory AchievementBlocEvent.watchTasks() = _WatchTasksEvent;

  const factory AchievementBlocEvent.watchProjects() = _WatchProjectsEvent;

  const factory AchievementBlocEvent.watchDungeonFights() =
      _WatchDungeonFightsEvent;

  const factory AchievementBlocEvent.watchArenaFights() =
      _WatchArenaFightsEvent;

  const factory AchievementBlocEvent.watchQuests() = _WatchQuestsEvent;

  const factory AchievementBlocEvent.fetchUnlockPercentages() =
      _FetchUnlockPercentagesEvent;
}
