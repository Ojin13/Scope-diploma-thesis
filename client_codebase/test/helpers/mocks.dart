import 'package:mocktail/mocktail.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/app/services/user_event_service.dart';
import 'package:scope/features/achievements/domain/repository/achievement_definition_repository.dart';
import 'package:scope/features/achievements/domain/repository/user_achievement_repository.dart';
import 'package:scope/features/achievements/domain/services/achievement_check_service.dart';
import 'package:scope/features/adventure_board/domain/repository/adventure_quest_monster_repository.dart';
import 'package:scope/features/adventure_board/domain/repository/adventure_quest_repository.dart';
import 'package:scope/features/adventure_board/domain/services/daily_quest_service.dart';
import 'package:scope/features/adventure_board/domain/services/squad_generation_service.dart';
import 'package:scope/features/adventure_board/domain/usecases/crud/complete_adventure_quest_usecase.dart';
import 'package:scope/features/adventure_board/domain/usecases/crud/start_adventure_battle_usecase.dart';
import 'package:scope/features/adventure_board/domain/usecases/notification/cancel_quest_notification_usecase.dart';
import 'package:scope/features/adventure_board/domain/usecases/notification/schedule_quest_notification_usecase.dart';
import 'package:scope/features/arena/domain/repository/arena_fight_repository.dart';
import 'package:scope/features/arena/domain/repository/arena_repository.dart';
import 'package:scope/features/battle/domain/repository/dungeon_fight_repository.dart';
import 'package:scope/features/battle/domain/services/battle_loading_service.dart';
import 'package:scope/features/battle/domain/services/battle_real_life_stats_service.dart';
import 'package:scope/features/battle/domain/services/battle_setup_service.dart';
import 'package:scope/features/battle/domain/services/equipment_stats_aggregator.dart';
import 'package:scope/features/battle/domain/usecases/crud/apply_battle_rewards_usecase.dart';
import 'package:scope/features/battle/domain/usecases/crud/check_dungeon_won_usecase.dart';
import 'package:scope/features/battle/domain/usecases/crud/get_dungeon_recommended_level_usecase.dart';
import 'package:scope/features/battle/domain/usecases/crud/record_dungeon_fight_usecase.dart';
import 'package:scope/features/battle/domain/usecases/crud/start_battle_usecase.dart';
import 'package:scope/features/battle/domain/usecases/crud/start_boss_phase_usecase.dart';
import 'package:scope/features/checklist/domain/repository/checklist_item_repository.dart';
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart';
import 'package:scope/features/goals/domain/repository/goal_habit_connector_repository.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope/features/goals/domain/repository/infocard_repository.dart';
import 'package:scope/features/goals/domain/repository/premade_goal_repository.dart';
import 'package:scope/features/goals/domain/repository/task_goal_connector_repository.dart';
import 'package:scope/features/goals/domain/services/auto_sub_goal_creator_service.dart';
import 'package:scope/features/goals/domain/services/early_sub_goal_unlock_service.dart';
import 'package:scope/features/goals/domain/services/goal_period_validation_service.dart';
import 'package:scope/features/goals/domain/services/premade_task_creator_service.dart';
import 'package:scope/features/goals/domain/usecases/activate_goal_linked_habit_usecase.dart';
import 'package:scope/features/goals/domain/usecases/auto_complete_leaf_goal_usecase.dart';
import 'package:scope/features/goals/domain/usecases/crud/create_next_sub_goal_usecase.dart';
import 'package:scope/features/goals/domain/usecases/handle_goal_post_completion_usecase.dart';
import 'package:scope/features/goals/domain/usecases/notification/reconcile_retrospection_notifications_usecase.dart';
import 'package:scope/features/goals/domain/usecases/notification/schedule_retrospection_reminder_usecase.dart';
import 'package:scope/features/goals/domain/usecases/trigger_goal_completion_usecase.dart';
import 'package:scope/features/habits/domain/repository/habit_completion_log_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_completion_projection_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_interval_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_unit_repository.dart';
import 'package:scope/features/habits/domain/repository/in_memory_custom_habit_repository.dart';
import 'package:scope/features/habits/domain/repository/premade_habit_repository.dart';
import 'package:scope/features/habits/domain/repository/queue_event_repository.dart';
import 'package:scope/features/habits/domain/services/streak_service.dart';
import 'package:scope/features/habits/domain/usecases/crud/check_habit_slot_limit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/create_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/update_local_habits_from_premade_habits_usecase.dart';
import 'package:scope/features/habits/domain/usecases/notification/cancel_habit_reminder_usecase.dart';
import 'package:scope/features/habits/domain/usecases/notification/habit_completion_checker.dart';
import 'package:scope/features/habits/domain/usecases/notification/reconcile_habit_notifications_usecase.dart';
import 'package:scope/features/habits/domain/usecases/notification/schedule_habit_reminder_usecase.dart';
import 'package:scope/features/habits/domain/usecases/refresh_user_real_life_stats_usecase.dart';
import 'package:scope/features/inventory/domain/repository/equipment_repository.dart';
import 'package:scope/features/inventory/domain/repository/inventory_repository.dart';
import 'package:scope/features/inventory/domain/repository/item_instance_repository.dart';
import 'package:scope/features/inventory/domain/services/item_generation_service.dart';
import 'package:scope/features/journal/domain/repository/journal_entry_repository.dart';
import 'package:scope/features/leaderboard/domain/repository/leaderboard_repository.dart';
import 'package:scope/features/monsters/domain/repository/premade_dungeon_encounter_repository.dart';
import 'package:scope/features/monsters/domain/repository/premade_dungeon_monster_repository.dart';
import 'package:scope/features/monsters/domain/repository/premade_dungeon_repository.dart';
import 'package:scope/features/monsters/domain/repository/premade_monster_repository.dart';
import 'package:scope/features/onboarding/domain/usecases/get_onboarding_from_prefs_usecase.dart';
import 'package:scope/features/projects/domain/repository/project_repository.dart';
import 'package:scope/features/shop/domain/repository/daily_shop_item_repository.dart';
import 'package:scope/features/shop/domain/services/daily_shop_service.dart';
import 'package:scope/features/soldiers/domain/repository/soldier_repository.dart';
import 'package:scope/features/tasks/domain/repository/task_repository.dart';
import 'package:scope_core/layers/data/local/daos/goals/goal_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/task_goal_connector_dao.dart';
import 'package:scope_core/layers/data/local/daos/users/user_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/api/api_client.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/image_storage/image_storage_repository.dart';
import 'package:scope_core/layers/domain/repository/notification/notification_repository.dart';
import 'package:scope_core/layers/domain/repository/secure_storage/secure_storage_repository.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/services/analytics/analytics_service.dart';
import 'package:scope_core/services/day_change_service.dart';
import 'package:scope_core/services/encryption_service.dart';
import 'package:scope_core/services/performance/performance_service.dart';
import 'package:scope_core/services/session_cleanup_service.dart';
import 'package:scope_core/services/settings_service.dart';
import 'package:scope_core/services/translation_service.dart';

class MockTaskRepository extends Mock implements TaskRepository {}

class MockGoalRepository extends Mock implements GoalRepository {}

class MockGoalPeriodValidationService extends Mock
    implements GoalPeriodValidationService {}

class MockTaskGoalConnectorRepository extends Mock
    implements TaskGoalConnectorRepository {}

class MockGoalHabitConnectorRepository extends Mock
    implements GoalHabitConnectorRepository {}

class MockInfocardRepository extends Mock implements InfocardRepository {}

class MockHabitRepository extends Mock implements HabitRepository {}

class MockHabitUnitRepository extends Mock implements HabitUnitRepository {}

class MockHabitIntervalRepository extends Mock
    implements HabitIntervalRepository {}

class MockHabitCompletionLogRepository extends Mock
    implements HabitCompletionLogRepository {}

class MockHabitCompletionProjectionRepository extends Mock
    implements HabitCompletionProjectionRepository {}

class MockPremadeHabitRepository extends Mock
    implements PremadeHabitRepository {}

class MockUserEventRepository extends Mock implements UserEventRepository {}

class MockInMemoryCustomHabitRepository extends Mock
    implements InMemoryCustomHabitRepository {}

class MockTimePeriodRepository extends Mock implements TimePeriodRepository {}

class MockUserRepository extends Mock implements UserRepository {}

class MockUserEventQueuer extends Mock implements UserEventQueuer {}

class MockAuthRepository extends Mock implements AuthRepository {}

class MockSettingsRepository extends Mock implements SettingsRepository {}

class MockSecureStorageRepository extends Mock
    implements SecureStorageRepository {}

class MockImageStorageRepository extends Mock
    implements ImageStorageRepository {}

class MockJournalEntryRepository extends Mock
    implements JournalEntryRepository {}

class MockArenaFightRepository extends Mock implements ArenaFightRepository {}

class MockArenaRepository extends Mock implements ArenaRepository {}

class MockDungeonFightRepository extends Mock
    implements DungeonFightRepository {}

class MockRecordDungeonFightUseCase extends Mock
    implements RecordDungeonFightUseCase {}

class MockProjectRepository extends Mock implements ProjectRepository {}

class MockSoldierRepository extends Mock implements SoldierRepository {}

class MockChecklistItemRepository extends Mock
    implements ChecklistItemRepository {}

class MockPremadeDungeonEncounterRepository extends Mock
    implements PremadeDungeonEncounterRepository {}

class MockPremadeDungeonMonsterRepository extends Mock
    implements PremadeDungeonMonsterRepository {}

class MockAdventureQuestMonsterRepository extends Mock
    implements AdventureQuestMonsterRepository {}

class MockPremadeMonsterRepository extends Mock
    implements PremadeMonsterRepository {}

class MockBattleSetupService extends Mock implements BattleSetupService {}

class MockBattleRealLifeStatsService extends Mock
    implements BattleRealLifeStatsService {}

class MockBattleLoadingService extends Mock implements BattleLoadingService {}

class MockEquipmentRepository extends Mock implements EquipmentRepository {}

class MockDailyShopItemRepository extends Mock
    implements DailyShopItemRepository {}

class MockAdventureQuestRepository extends Mock
    implements AdventureQuestRepository {}

class MockLeaderboardRepository extends Mock implements LeaderboardRepository {}

class MockItemInstanceRepository extends Mock
    implements ItemInstanceRepository {}

class MockInventoryRepository extends Mock implements InventoryRepository {}

class MockDailyShopService extends Mock implements DailyShopService {}

class MockDailyQuestService extends Mock implements DailyQuestService {}

class MockItemGenerationService extends Mock implements ItemGenerationService {}

class MockEquipmentStatsAggregator extends Mock
    implements EquipmentStatsAggregator {}

class MockUserAchievementRepository extends Mock
    implements UserAchievementRepository {}

class MockAchievementDefinitionRepository extends Mock
    implements AchievementDefinitionRepository {}

class MockTriggerGoalCompletionUsecase extends Mock
    implements TriggerGoalCompletionUsecase {}

class MockCheckLeafGoalAutoCompletionUsecase extends Mock
    implements CheckLeafGoalAutoCompletionUsecase {}

class MockEncryptionService extends Mock implements EncryptionService {}

class MockCompletionEventService extends Mock implements UserEventQueuer {}

class MockStreakService extends Mock implements StreakService {}

class MockSettingsService extends Mock implements SettingsService {}

class MockTranslationService extends Mock implements TranslationService {}

class MockDayChangeService extends Mock implements DayChangeService {}

class MockAnalyticsService extends Mock implements AnalyticsService {}

class MockPerformanceService extends Mock implements PerformanceService {}

class MockSessionCleanupService extends Mock implements SessionCleanupService {}

// Runs transaction callbacks inline without a real DB.
class MockUnitOfWork extends Mock implements UnitOfWork {
  @override
  Future<T> transaction<T>(Future<T> Function() action) {
    return action();
  }
}

class MockAppDatabase extends Mock implements AppDatabase {
  @override
  Future<T> transaction<T>(
    Future<T> Function() action, {
    bool requireNew = false,
  }) {
    return action();
  }
}

class MockTaskGoalConnectorDao extends Mock implements TaskGoalConnectorDao {}

class MockUserDao extends Mock implements UserDao {}

class MockGoalDao extends Mock implements GoalDao {}

class MockRemoteDbDataSource extends Mock implements RemoteDbDataSource {}

class MockApiClient extends Mock implements ApiClient {}

class MockLocalDbDataSource extends Mock
    implements LocalDbDataSource<BaseModel, dynamic> {}

class MockUserEventService extends Mock implements UserEventService {}

class MockUpdateLocalHabitsFromPremadeHabitsUseCase extends Mock
    implements UpdateLocalHabitsFromPremadeHabitsUseCase {}

class MockPremadeGoalRepository extends Mock implements PremadeGoalRepository {}

class MockCheckHabitSlotLimitUseCase extends Mock
    implements CheckHabitSlotLimitUseCase {}

class MockCreateHabitUseCase extends Mock implements CreateHabitUseCase {}

class MockPremadeTaskCreatorService extends Mock
    implements PremadeTaskCreatorService {}

class MockCreateNextSubGoalUseCase extends Mock
    implements CreateNextSubGoalUseCase {}

class MockHandleGoalPostCompletionUseCase extends Mock
    implements HandleGoalPostCompletionUseCase {}

class MockCompleteChecklistItemUseCase extends Mock
    implements CompleteChecklistItemUseCase {}

class MockGetOnboardingFromPrefsUseCase extends Mock
    implements GetOnboardingFromPrefsUseCase {}

class MockStartBattleUseCase extends Mock implements StartBattleUseCase {}

class MockApplyBattleRewardsUseCase extends Mock
    implements ApplyBattleRewardsUseCase {}

class MockStartAdventureBattleUseCase extends Mock
    implements StartAdventureBattleUseCase {}

class MockCompleteAdventureQuestUseCase extends Mock
    implements CompleteAdventureQuestUseCase {}

class MockStartBossPhaseUseCase extends Mock implements StartBossPhaseUseCase {}

class MockSnackBarService extends Mock implements SnackBarService {}

class MockAchievementCheckService extends Mock
    implements AchievementCheckService {}

class MockNotificationRepository extends Mock
    implements NotificationRepository {}

class MockScheduleQuestNotificationUseCase extends Mock
    implements ScheduleQuestNotificationUseCase {}

class MockCancelQuestNotificationUseCase extends Mock
    implements CancelQuestNotificationUseCase {}

class MockSquadGenerationService extends Mock
    implements SquadGenerationService {}

class MockScheduleHabitReminderUseCase extends Mock
    implements ScheduleHabitReminderUseCase {}

class MockScheduleRetrospectionReminderUseCase extends Mock
    implements ScheduleRetrospectionReminderUseCase {}

class MockReconcileRetrospectionNotificationsUseCase extends Mock
    implements ReconcileRetrospectionNotificationsUseCase {}

class MockCancelHabitReminderUseCase extends Mock
    implements CancelHabitReminderUseCase {}

class MockReconcileHabitNotificationsUseCase extends Mock
    implements ReconcileHabitNotificationsUseCase {}

class MockHabitCompletionChecker extends Mock
    implements HabitCompletionChecker {}

class MockRefreshUserRealLifeStatsUseCase extends Mock
    implements RefreshUserRealLifeStatsUseCase {}

class MockEarlySubGoalUnlockService extends Mock
    implements EarlySubGoalUnlockService {}

class MockAutoSubGoalCreatorService extends Mock
    implements AutoSubGoalCreatorService {}

class MockCheckDungeonWonUseCase extends Mock
    implements CheckDungeonWonUseCase {}

class MockGetDungeonRecommendedLevelUseCase extends Mock
    implements GetDungeonRecommendedLevelUseCase {}

class MockPremadeDungeonRepository extends Mock
    implements PremadeDungeonRepository {}

class MockActivateGoalLinkedHabitUsecase extends Mock
    implements ActivateGoalLinkedHabitUsecase {}
