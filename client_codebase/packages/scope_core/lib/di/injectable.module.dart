//@GeneratedMicroModule;ScopeCorePackageModule;package:scope_core/di/injectable.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:firebase_app_check/firebase_app_check.dart' as _i56;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:firebase_remote_config/firebase_remote_config.dart' as _i627;
import 'package:flutter_cache_manager/flutter_cache_manager.dart' as _i447;
import 'package:injectable/injectable.dart' as _i526;
import 'package:scope_core/di/modules/analytics_module.dart' as _i978;
import 'package:scope_core/di/modules/cache_manager_module.dart' as _i1026;
import 'package:scope_core/di/modules/crashlytics_module.dart' as _i981;
import 'package:scope_core/di/modules/database_module.dart' as _i671;
import 'package:scope_core/di/modules/performance_module.dart' as _i930;
import 'package:scope_core/layers/data/local/daos/achievements/user_achievement_dao.dart'
    as _i577;
import 'package:scope_core/layers/data/local/daos/adventure_board/adventure_quest_dao.dart'
    as _i537;
import 'package:scope_core/layers/data/local/daos/adventure_board/adventure_quest_monster_dao.dart'
    as _i612;
import 'package:scope_core/layers/data/local/daos/arena/arena_fight_dao.dart'
    as _i10;
import 'package:scope_core/layers/data/local/daos/battle/dungeon_fight_dao.dart'
    as _i512;
import 'package:scope_core/layers/data/local/daos/checklist/checklist_item_dao.dart'
    as _i764;
import 'package:scope_core/layers/data/local/daos/events/user_event_dao.dart'
    as _i228;
import 'package:scope_core/layers/data/local/daos/goals/goal_dao.dart' as _i660;
import 'package:scope_core/layers/data/local/daos/goals/goal_habit_connector_dao.dart'
    as _i680;
import 'package:scope_core/layers/data/local/daos/goals/infocard_dao.dart'
    as _i310;
import 'package:scope_core/layers/data/local/daos/goals/premade_goal_dao.dart'
    as _i264;
import 'package:scope_core/layers/data/local/daos/goals/premade_goal_guided_journal_dao.dart'
    as _i977;
import 'package:scope_core/layers/data/local/daos/goals/premade_goal_habit_connector_dao.dart'
    as _i3;
import 'package:scope_core/layers/data/local/daos/goals/premade_infocard_dao.dart'
    as _i479;
import 'package:scope_core/layers/data/local/daos/goals/premade_task_dao.dart'
    as _i248;
import 'package:scope_core/layers/data/local/daos/goals/task_goal_connector_dao.dart'
    as _i647;
import 'package:scope_core/layers/data/local/daos/habits/habit_completion_logs_dao.dart'
    as _i88;
import 'package:scope_core/layers/data/local/daos/habits/habit_completion_projection_dao.dart'
    as _i981;
import 'package:scope_core/layers/data/local/daos/habits/habit_dao.dart'
    as _i545;
import 'package:scope_core/layers/data/local/daos/habits/habit_intervals_dao.dart'
    as _i429;
import 'package:scope_core/layers/data/local/daos/habits/habit_units_dao.dart'
    as _i878;
import 'package:scope_core/layers/data/local/daos/habits/premade_habits_dao.dart'
    as _i938;
import 'package:scope_core/layers/data/local/daos/inventory/daily_shop_items_dao.dart'
    as _i110;
import 'package:scope_core/layers/data/local/daos/inventory/equipped_item_dao.dart'
    as _i1051;
import 'package:scope_core/layers/data/local/daos/inventory/inventory_dao.dart'
    as _i102;
import 'package:scope_core/layers/data/local/daos/inventory/item_instances_dao.dart'
    as _i634;
import 'package:scope_core/layers/data/local/daos/inventory/wishlist_items_dao.dart'
    as _i417;
import 'package:scope_core/layers/data/local/daos/journal/guided_journal_question_set_dao.dart'
    as _i908;
import 'package:scope_core/layers/data/local/daos/journal/journal_entry_dao.dart'
    as _i113;
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_dao.dart'
    as _i777;
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_encounter_dao.dart'
    as _i693;
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_monster_dao.dart'
    as _i714;
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_required_habit_dao.dart'
    as _i991;
import 'package:scope_core/layers/data/local/daos/monsters/premade_monster_dao.dart'
    as _i504;
import 'package:scope_core/layers/data/local/daos/projects/project_dao.dart'
    as _i613;
import 'package:scope_core/layers/data/local/daos/soldiers/soldier_dao.dart'
    as _i1070;
import 'package:scope_core/layers/data/local/daos/tasks/task_dao.dart' as _i759;
import 'package:scope_core/layers/data/local/daos/tasks/time_period_dao.dart'
    as _i898;
import 'package:scope_core/layers/data/local/daos/users/user_dao.dart' as _i146;
import 'package:scope_core/layers/data/local/drift_database.dart' as _i384;
import 'package:scope_core/layers/data/local/drift_unit_of_work.dart' as _i472;
import 'package:scope_core/layers/data/remote/api/api_call_handler.dart'
    as _i32;
import 'package:scope_core/layers/data/remote/interceptors/anonymous_guard_interceptor.dart'
    as _i905;
import 'package:scope_core/layers/data/remote/interceptors/app_check_interceptor.dart'
    as _i1056;
import 'package:scope_core/layers/data/remote/interceptors/auth_interceptor.dart'
    as _i536;
import 'package:scope_core/layers/data/remote/interceptors/hmac_signing_interceptor.dart'
    as _i977;
import 'package:scope_core/layers/data/remote/interceptors/sync_interceptor.dart'
    as _i206;
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart'
    as _i38;
import 'package:scope_core/layers/data/repository/auth/auth_repository_impl.dart'
    as _i405;
import 'package:scope_core/layers/data/repository/image_cache/image_cache_repository_impl.dart'
    as _i227;
import 'package:scope_core/layers/data/repository/image_storage/image_storage_repository_impl.dart'
    as _i66;
import 'package:scope_core/layers/data/repository/notification/notification_repository_impl.dart'
    as _i961;
import 'package:scope_core/layers/data/repository/remote_config/remote_config_repository_impl.dart'
    as _i493;
import 'package:scope_core/layers/data/repository/secure_storage/secure_storage_repository_impl.dart'
    as _i815;
import 'package:scope_core/layers/data/repository/settings/settings_repository_impl.dart'
    as _i270;
import 'package:scope_core/layers/data/repository/time_period/time_period_repository_impl.dart'
    as _i844;
import 'package:scope_core/layers/data/repository/user/user_repository_impl.dart'
    as _i152;
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart'
    as _i282;
import 'package:scope_core/layers/domain/repository/image_cache/image_cache_repository.dart'
    as _i26;
import 'package:scope_core/layers/domain/repository/image_storage/image_storage_repository.dart'
    as _i1022;
import 'package:scope_core/layers/domain/repository/notification/notification_repository.dart'
    as _i875;
import 'package:scope_core/layers/domain/repository/remote_config/remote_config_repository.dart'
    as _i260;
import 'package:scope_core/layers/domain/repository/secure_storage/secure_storage_repository.dart'
    as _i821;
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart'
    as _i79;
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart'
    as _i160;
import 'package:scope_core/layers/domain/repository/user/user_repository.dart'
    as _i271;
import 'package:scope_core/layers/domain/services/auth_facade.dart' as _i940;
import 'package:scope_core/layers/domain/services/key_transfer_facade.dart'
    as _i166;
import 'package:scope_core/layers/domain/services/post_auth_setup_service.dart'
    as _i259;
import 'package:scope_core/layers/domain/services/settings_facade.dart'
    as _i769;
import 'package:scope_core/layers/domain/unit_of_work.dart' as _i667;
import 'package:scope_core/layers/domain/usecases/bug_report/submit_bug_report_usecase.dart'
    as _i456;
import 'package:scope_core/layers/domain/usecases/encryption/regenerate_recovery_code_usecase.dart'
    as _i90;
import 'package:scope_core/layers/domain/usecases/encryption/restore_key_from_recovery_code_usecase.dart'
    as _i873;
import 'package:scope_core/layers/domain/usecases/image_storage/upload_profile_image_usecase.dart'
    as _i783;
import 'package:scope_core/layers/domain/usecases/key_transfer/check_encryption_key_exists_usecase.dart'
    as _i899;
import 'package:scope_core/layers/domain/usecases/key_transfer/complete_key_transfer_usecase.dart'
    as _i566;
import 'package:scope_core/layers/domain/usecases/key_transfer/generate_key_transfer_qr_usecase.dart'
    as _i632;
import 'package:scope_core/layers/domain/usecases/key_transfer/validate_transfer_token_usecase.dart'
    as _i813;
import 'package:scope_core/layers/domain/usecases/settings/change_theme_usecase.dart'
    as _i383;
import 'package:scope_core/layers/domain/usecases/settings/initialize_app_settings_usecase.dart'
    as _i737;
import 'package:scope_core/layers/domain/usecases/settings/reset_last_sync_time_usecase.dart'
    as _i58;
import 'package:scope_core/layers/domain/usecases/settings/set_analytics_consent_usecase.dart'
    as _i140;
import 'package:scope_core/layers/domain/usecases/settings/set_habit_reminder_enabled_usecase.dart'
    as _i207;
import 'package:scope_core/layers/domain/usecases/settings/set_habit_reminder_time_usecase.dart'
    as _i166;
import 'package:scope_core/layers/domain/usecases/settings/set_quest_notifications_enabled_usecase.dart'
    as _i357;
import 'package:scope_core/layers/domain/usecases/settings/set_retrospection_reminders_enabled_usecase.dart'
    as _i178;
import 'package:scope_core/layers/domain/usecases/settings/set_task_indicator_setting_usecase.dart'
    as _i640;
import 'package:scope_core/layers/domain/usecases/time_period/crud/create_time_period_usecase.dart'
    as _i362;
import 'package:scope_core/layers/domain/usecases/users/anon_register_usecase.dart'
    as _i167;
import 'package:scope_core/layers/domain/usecases/users/apply_remote_account_deletion_usecase.dart'
    as _i770;
import 'package:scope_core/layers/domain/usecases/users/apply_remote_reset_usecase.dart'
    as _i806;
import 'package:scope_core/layers/domain/usecases/users/change_password_usecase.dart'
    as _i46;
import 'package:scope_core/layers/domain/usecases/users/delete_account_usecase.dart'
    as _i247;
import 'package:scope_core/layers/domain/usecases/users/delete_anonymous_account_usecase.dart'
    as _i296;
import 'package:scope_core/layers/domain/usecases/users/get_current_user_data_usecase.dart'
    as _i450;
import 'package:scope_core/layers/domain/usecases/users/link_anon_account_usecase.dart'
    as _i451;
import 'package:scope_core/layers/domain/usecases/users/login_with_email_usecase.dart'
    as _i918;
import 'package:scope_core/layers/domain/usecases/users/register_with_email_usecase.dart'
    as _i766;
import 'package:scope_core/layers/domain/usecases/users/reset_account_usecase.dart'
    as _i381;
import 'package:scope_core/layers/domain/usecases/users/send_password_reset_email_usecase.dart'
    as _i544;
import 'package:scope_core/layers/domain/usecases/users/sign_in_with_apple_usecase.dart'
    as _i264;
import 'package:scope_core/layers/domain/usecases/users/sign_in_with_google_usecase.dart'
    as _i250;
import 'package:scope_core/layers/domain/usecases/users/sign_out_usecase.dart'
    as _i874;
import 'package:scope_core/layers/domain/usecases/users/update_current_user_usecase.dart'
    as _i573;
import 'package:scope_core/layers/domain/usecases/version_check/check_app_version_usecase.dart'
    as _i290;
import 'package:scope_core/scope_core.dart' as _i394;
import 'package:scope_core/services/analytics/analytics_provider.dart' as _i920;
import 'package:scope_core/services/analytics/analytics_service.dart' as _i635;
import 'package:scope_core/services/connectivity_service.dart' as _i467;
import 'package:scope_core/services/crashlytics/crashlytics_provider.dart'
    as _i721;
import 'package:scope_core/services/crashlytics/crashlytics_service.dart'
    as _i105;
import 'package:scope_core/services/day_change_service.dart' as _i432;
import 'package:scope_core/services/encryption_service.dart' as _i330;
import 'package:scope_core/services/pending_post_reset_sync_holder.dart'
    as _i90;
import 'package:scope_core/services/performance/performance_provider.dart'
    as _i357;
import 'package:scope_core/services/performance/performance_service.dart'
    as _i522;
import 'package:scope_core/services/session_cleanup_service.dart' as _i1070;
import 'package:scope_core/services/settings_service.dart' as _i746;
import 'package:scope_core/services/translation_service.dart' as _i77;

class ScopeCorePackageModule extends _i526.MicroPackageModule {
  // initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) async {
    final analyticsModule = _$AnalyticsModule();
    final crashlyticsModule = _$CrashlyticsModule();
    final performanceModule = _$PerformanceModule();
    final cacheManagerModule = _$CacheManagerModule();
    final databaseModule = _$DatabaseModule();
    gh.factory<_i32.ApiCallHandler>(() => _i32.ApiCallHandler());
    gh.lazySingleton<_i394.AnalyticsProvider>(
      () => analyticsModule.provideAnalyticsProvider(),
    );
    gh.lazySingleton<_i721.CrashlyticsProvider>(
      () => crashlyticsModule.provideCrashlyticsProvider(),
    );
    gh.lazySingleton<_i357.PerformanceProvider>(
      () => performanceModule.providePerformanceProvider(),
    );
    gh.lazySingleton<_i206.SyncInterceptor>(() => _i206.SyncInterceptor());
    gh.lazySingleton<_i432.DayChangeService>(() => _i432.DayChangeService());
    gh.lazySingleton<_i90.PendingPostResetSyncHolder>(
      () => _i90.PendingPostResetSyncHolder(),
    );
    gh.lazySingleton<_i746.SettingsService>(() => _i746.SettingsService());
    gh.lazySingleton<_i77.TranslationService>(() => _i77.TranslationService());
    gh.lazySingleton<_i79.SettingsRepository>(
      () => _i270.SettingsRepositoryImpl(),
    );
    gh.lazySingleton<_i875.NotificationRepository>(
      () => _i961.NotificationRepositoryImpl(),
    );
    gh.lazySingleton<_i1056.AppCheckInterceptor>(
      () => _i1056.AppCheckInterceptor(gh<_i56.FirebaseAppCheck>()),
    );
    gh.lazySingleton<_i260.RemoteConfigRepository>(
      () => _i493.RemoteConfigRepositoryImpl(gh<_i627.FirebaseRemoteConfig>()),
    );
    gh.lazySingleton<_i821.SecureStorageRepository>(
      () => _i815.SecureStorageRepositoryImpl(),
    );
    gh.factory<_i383.ChangeThemeUseCase>(
      () => _i383.ChangeThemeUseCase(
        gh<_i79.SettingsRepository>(),
        gh<_i394.TranslationService>(),
        gh<_i746.SettingsService>(),
      ),
    );
    gh.factory<_i737.InitializeAppSettingsUseCase>(
      () => _i737.InitializeAppSettingsUseCase(
        gh<_i79.SettingsRepository>(),
        gh<_i394.TranslationService>(),
        gh<_i746.SettingsService>(),
      ),
    );
    gh.lazySingleton<_i447.BaseCacheManager>(
      () => cacheManagerModule.imageCacheManager,
      instanceName: 'imageCacheManager',
    );
    gh.factory<_i899.CheckEncryptionKeyExistsUseCase>(
      () => _i899.CheckEncryptionKeyExistsUseCase(
        gh<_i821.SecureStorageRepository>(),
      ),
    );
    gh.factory<_i290.CheckAppVersionUseCase>(
      () => _i290.CheckAppVersionUseCase(gh<_i260.RemoteConfigRepository>()),
    );
    gh.lazySingleton<_i522.PerformanceService>(
      () => _i522.PerformanceService(gh<_i357.PerformanceProvider>()),
    );
    gh.factory<_i58.ResetLastSyncTimeUseCase>(
      () => _i58.ResetLastSyncTimeUseCase(
        gh<_i79.SettingsRepository>(),
        gh<_i746.SettingsService>(),
      ),
    );
    gh.factory<_i207.SetHabitReminderEnabledUseCase>(
      () => _i207.SetHabitReminderEnabledUseCase(
        gh<_i79.SettingsRepository>(),
        gh<_i746.SettingsService>(),
      ),
    );
    gh.factory<_i166.SetHabitReminderTimeUseCase>(
      () => _i166.SetHabitReminderTimeUseCase(
        gh<_i79.SettingsRepository>(),
        gh<_i746.SettingsService>(),
      ),
    );
    gh.factory<_i357.SetQuestNotificationsEnabledUseCase>(
      () => _i357.SetQuestNotificationsEnabledUseCase(
        gh<_i79.SettingsRepository>(),
        gh<_i746.SettingsService>(),
      ),
    );
    gh.factory<_i178.SetRetrospectionRemindersEnabledUseCase>(
      () => _i178.SetRetrospectionRemindersEnabledUseCase(
        gh<_i79.SettingsRepository>(),
        gh<_i746.SettingsService>(),
      ),
    );
    gh.factory<_i640.SetTaskIndicatorSettingUseCase>(
      () => _i640.SetTaskIndicatorSettingUseCase(
        gh<_i79.SettingsRepository>(),
        gh<_i746.SettingsService>(),
      ),
    );
    gh.lazySingleton<_i905.AnonymousGuardInterceptor>(
      () => _i905.AnonymousGuardInterceptor(gh<_i59.FirebaseAuth>()),
    );
    gh.lazySingleton<_i536.AuthInterceptor>(
      () => _i536.AuthInterceptor(gh<_i59.FirebaseAuth>()),
    );
    gh.lazySingleton<_i282.AuthRepository>(
      () => _i405.AuthRepositoryImpl(gh<_i59.FirebaseAuth>()),
    );
    gh.lazySingleton<_i977.HmacSigningInterceptor>(
      () => _i977.HmacSigningInterceptor(gh<_i821.SecureStorageRepository>()),
    );
    gh.lazySingleton<_i330.EncryptionService>(
      () => _i330.EncryptionService(gh<_i821.SecureStorageRepository>()),
    );
    gh.lazySingleton<_i105.CrashlyticsService>(
      () => _i105.CrashlyticsService(
        gh<_i721.CrashlyticsProvider>(),
        gh<_i282.AuthRepository>(),
      ),
    );
    gh.lazySingleton<_i38.RemoteDbDataSource>(
      () => _i38.RemoteDbDataSource(
        gh<_i32.ApiCallHandler>(),
        gh<_i905.AnonymousGuardInterceptor>(),
        gh<_i1056.AppCheckInterceptor>(),
        gh<_i536.AuthInterceptor>(),
        gh<_i206.SyncInterceptor>(),
        gh<_i977.HmacSigningInterceptor>(),
      ),
    );
    gh.factory<_i90.RegenerateRecoveryCodeUseCase>(
      () => _i90.RegenerateRecoveryCodeUseCase(
        gh<_i821.SecureStorageRepository>(),
        gh<_i330.EncryptionService>(),
        gh<_i38.RemoteDbDataSource>(),
      ),
    );
    gh.lazySingleton<_i467.ConnectivityService>(
      () => _i467.ConnectivityService(gh<_i38.RemoteDbDataSource>()),
    );
    await gh.singletonAsync<_i384.AppDatabase>(
      () => databaseModule.provideDatabase(
        gh<_i821.SecureStorageRepository>(),
        gh<_i330.EncryptionService>(),
        gh<_i105.CrashlyticsService>(),
      ),
      preResolve: true,
    );
    gh.lazySingleton<_i577.UserAchievementDao>(
      () => _i577.UserAchievementDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i537.AdventureQuestDao>(
      () => _i537.AdventureQuestDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i612.AdventureQuestMonsterDao>(
      () => _i612.AdventureQuestMonsterDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i10.ArenaFightDao>(
      () => _i10.ArenaFightDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i512.DungeonFightDao>(
      () => _i512.DungeonFightDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i764.ChecklistItemDao>(
      () => _i764.ChecklistItemDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i228.UserEventsDao>(
      () => _i228.UserEventsDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i660.GoalDao>(
      () => _i660.GoalDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i680.GoalHabitConnectorDao>(
      () => _i680.GoalHabitConnectorDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i310.InfocardDao>(
      () => _i310.InfocardDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i264.PremadeGoalDao>(
      () => _i264.PremadeGoalDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i977.PremadeGoalGuidedJournalDao>(
      () => _i977.PremadeGoalGuidedJournalDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i3.PremadeGoalHabitConnectorDao>(
      () => _i3.PremadeGoalHabitConnectorDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i479.PremadeInfocardDao>(
      () => _i479.PremadeInfocardDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i248.PremadeTaskDao>(
      () => _i248.PremadeTaskDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i647.TaskGoalConnectorDao>(
      () => _i647.TaskGoalConnectorDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i88.HabitCompletionLogsDao>(
      () => _i88.HabitCompletionLogsDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i981.HabitCompletionProjectionDao>(
      () => _i981.HabitCompletionProjectionDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i545.HabitDao>(
      () => _i545.HabitDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i429.HabitIntervalsDao>(
      () => _i429.HabitIntervalsDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i878.HabitUnitsDao>(
      () => _i878.HabitUnitsDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i938.PremadeHabitsDao>(
      () => _i938.PremadeHabitsDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i110.DailyShopItemsDao>(
      () => _i110.DailyShopItemsDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i1051.EquippedItemDao>(
      () => _i1051.EquippedItemDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i102.InventoryDao>(
      () => _i102.InventoryDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i634.ItemInstancesDao>(
      () => _i634.ItemInstancesDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i417.WishlistItemsDao>(
      () => _i417.WishlistItemsDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i908.GuidedJournalQuestionSetDao>(
      () => _i908.GuidedJournalQuestionSetDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i113.JournalEntryDao>(
      () => _i113.JournalEntryDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i777.PremadeDungeonDao>(
      () => _i777.PremadeDungeonDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i693.PremadeDungeonEncounterDao>(
      () => _i693.PremadeDungeonEncounterDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i714.PremadeDungeonMonsterDao>(
      () => _i714.PremadeDungeonMonsterDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i991.PremadeDungeonRequiredHabitDao>(
      () => _i991.PremadeDungeonRequiredHabitDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i504.PremadeMonsterDao>(
      () => _i504.PremadeMonsterDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i613.ProjectDao>(
      () => _i613.ProjectDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i1070.SoldierDao>(
      () => _i1070.SoldierDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i759.TaskDao>(
      () => _i759.TaskDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i898.TimePeriodDao>(
      () => _i898.TimePeriodDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i146.UserDao>(
      () => _i146.UserDao(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i271.UserRepository>(
      () => _i152.UserRepositoryImpl(
        gh<_i146.UserDao>(),
        gh<_i38.RemoteDbDataSource>(),
        gh<_i282.AuthRepository>(),
        gh<_i330.EncryptionService>(),
      ),
    );
    gh.factory<_i873.RestoreKeyFromRecoveryCodeUseCase>(
      () => _i873.RestoreKeyFromRecoveryCodeUseCase(
        gh<_i38.RemoteDbDataSource>(),
        gh<_i330.EncryptionService>(),
        gh<_i821.SecureStorageRepository>(),
      ),
    );
    gh.factory<_i573.UpdateCurrentUserUsecase>(
      () => _i573.UpdateCurrentUserUsecase(gh<_i271.UserRepository>()),
    );
    gh.factory<_i813.ValidateTransferTokenUseCase>(
      () => _i813.ValidateTransferTokenUseCase(
        gh<_i38.RemoteDbDataSource>(),
        gh<_i330.EncryptionService>(),
      ),
    );
    gh.lazySingleton<_i635.AnalyticsService>(
      () => _i635.AnalyticsService(
        gh<_i920.AnalyticsProvider>(),
        gh<_i746.SettingsService>(),
        gh<_i282.AuthRepository>(),
      ),
    );
    gh.lazySingleton<_i1022.ImageStorageRepository>(
      () => _i66.ImageStorageRepositoryImpl(gh<_i38.RemoteDbDataSource>()),
    );
    gh.factory<_i632.GenerateKeyTransferQrUseCase>(
      () => _i632.GenerateKeyTransferQrUseCase(
        gh<_i330.EncryptionService>(),
        gh<_i38.RemoteDbDataSource>(),
      ),
    );
    gh.lazySingleton<_i667.UnitOfWork>(
      () => _i472.DriftUnitOfWork(gh<_i384.AppDatabase>()),
    );
    gh.lazySingleton<_i26.ImageCacheRepository>(
      () => _i227.ImageCacheRepositoryImpl(
        gh<_i1022.ImageStorageRepository>(),
        gh<_i447.BaseCacheManager>(instanceName: 'imageCacheManager'),
      ),
    );
    gh.factory<_i450.GetCurrentUserDataUseCase>(
      () => _i450.GetCurrentUserDataUseCase(
        gh<_i271.UserRepository>(),
        gh<_i282.AuthRepository>(),
      ),
    );
    gh.factory<_i566.CompleteKeyTransferUseCase>(
      () => _i566.CompleteKeyTransferUseCase(
        gh<_i330.EncryptionService>(),
        gh<_i38.RemoteDbDataSource>(),
        gh<_i821.SecureStorageRepository>(),
        gh<_i635.AnalyticsService>(),
      ),
    );
    gh.factory<_i140.SetAnalyticsConsentUseCase>(
      () => _i140.SetAnalyticsConsentUseCase(
        gh<_i79.SettingsRepository>(),
        gh<_i746.SettingsService>(),
        gh<_i394.AnalyticsService>(),
      ),
    );
    gh.factory<_i46.ChangePasswordUseCase>(
      () => _i46.ChangePasswordUseCase(
        gh<_i282.AuthRepository>(),
        gh<_i394.AnalyticsService>(),
      ),
    );
    gh.factory<_i544.SendPasswordResetEmailUseCase>(
      () => _i544.SendPasswordResetEmailUseCase(
        gh<_i282.AuthRepository>(),
        gh<_i394.AnalyticsService>(),
      ),
    );
    gh.lazySingleton<_i160.TimePeriodRepository>(
      () => _i844.TimePeriodRepositoryImpl(
        gh<_i898.TimePeriodDao>(),
        gh<_i330.EncryptionService>(),
      ),
    );
    gh.factory<_i769.SettingsFacade>(
      () => _i769.SettingsFacade(
        gh<_i383.ChangeThemeUseCase>(),
        gh<_i737.InitializeAppSettingsUseCase>(),
        gh<_i58.ResetLastSyncTimeUseCase>(),
        gh<_i140.SetAnalyticsConsentUseCase>(),
        gh<_i207.SetHabitReminderEnabledUseCase>(),
        gh<_i166.SetHabitReminderTimeUseCase>(),
        gh<_i357.SetQuestNotificationsEnabledUseCase>(),
        gh<_i178.SetRetrospectionRemindersEnabledUseCase>(),
        gh<_i640.SetTaskIndicatorSettingUseCase>(),
        gh<_i746.SettingsService>(),
      ),
    );
    gh.factory<_i456.SubmitBugReportUseCase>(
      () => _i456.SubmitBugReportUseCase(
        gh<_i38.RemoteDbDataSource>(),
        gh<_i1022.ImageStorageRepository>(),
      ),
    );
    gh.factory<_i783.UploadProfileImageUseCase>(
      () => _i783.UploadProfileImageUseCase(
        gh<_i1022.ImageStorageRepository>(),
        gh<_i38.RemoteDbDataSource>(),
        gh<_i282.AuthRepository>(),
      ),
    );
    gh.factory<_i167.AnonRegisterUseCase>(
      () => _i167.AnonRegisterUseCase(
        gh<_i282.AuthRepository>(),
        gh<_i271.UserRepository>(),
        gh<_i330.EncryptionService>(),
        gh<_i821.SecureStorageRepository>(),
        gh<_i394.AnalyticsService>(),
      ),
    );
    gh.factory<_i166.KeyTransferFacade>(
      () => _i166.KeyTransferFacade(
        gh<_i632.GenerateKeyTransferQrUseCase>(),
        gh<_i813.ValidateTransferTokenUseCase>(),
        gh<_i566.CompleteKeyTransferUseCase>(),
        gh<_i899.CheckEncryptionKeyExistsUseCase>(),
      ),
    );
    gh.factory<_i259.PostAuthSetupService>(
      () => _i259.PostAuthSetupService(
        gh<_i282.AuthRepository>(),
        gh<_i271.UserRepository>(),
        gh<_i330.EncryptionService>(),
        gh<_i821.SecureStorageRepository>(),
        gh<_i635.AnalyticsService>(),
        gh<_i79.SettingsRepository>(),
      ),
    );
    gh.lazySingleton<_i1070.SessionCleanupService>(
      () => _i1070.SessionCleanupService(
        gh<_i384.AppDatabase>(),
        gh<_i875.NotificationRepository>(),
        gh<_i821.SecureStorageRepository>(),
        gh<_i79.SettingsRepository>(),
        gh<_i746.SettingsService>(),
        gh<_i635.AnalyticsService>(),
        gh<_i90.PendingPostResetSyncHolder>(),
        gh<_i26.ImageCacheRepository>(),
      ),
    );
    gh.factory<_i770.ApplyRemoteAccountDeletionUseCase>(
      () => _i770.ApplyRemoteAccountDeletionUseCase(
        gh<_i282.AuthRepository>(),
        gh<_i635.AnalyticsService>(),
        gh<_i1070.SessionCleanupService>(),
      ),
    );
    gh.factory<_i296.DeleteAnonymousAccountUseCase>(
      () => _i296.DeleteAnonymousAccountUseCase(
        gh<_i282.AuthRepository>(),
        gh<_i635.AnalyticsService>(),
        gh<_i1070.SessionCleanupService>(),
      ),
    );
    gh.factory<_i874.SignOutUseCase>(
      () => _i874.SignOutUseCase(
        gh<_i282.AuthRepository>(),
        gh<_i394.AnalyticsService>(),
        gh<_i1070.SessionCleanupService>(),
      ),
    );
    gh.factory<_i451.LinkAnonAccountUseCase>(
      () => _i451.LinkAnonAccountUseCase(
        gh<_i282.AuthRepository>(),
        gh<_i271.UserRepository>(),
        gh<_i259.PostAuthSetupService>(),
      ),
    );
    gh.factory<_i362.CreateTimePeriodUsecase>(
      () => _i362.CreateTimePeriodUsecase(gh<_i160.TimePeriodRepository>()),
    );
    gh.factory<_i806.ApplyRemoteResetUseCase>(
      () => _i806.ApplyRemoteResetUseCase(
        gh<_i1070.SessionCleanupService>(),
        gh<_i635.AnalyticsService>(),
        gh<_i271.UserRepository>(),
      ),
    );
    gh.factory<_i918.LoginWithEmailUseCase>(
      () => _i918.LoginWithEmailUseCase(
        gh<_i282.AuthRepository>(),
        gh<_i259.PostAuthSetupService>(),
      ),
    );
    gh.factory<_i766.RegisterWithEmailUseCase>(
      () => _i766.RegisterWithEmailUseCase(
        gh<_i282.AuthRepository>(),
        gh<_i259.PostAuthSetupService>(),
      ),
    );
    gh.factory<_i264.SignInWithAppleUseCase>(
      () => _i264.SignInWithAppleUseCase(
        gh<_i282.AuthRepository>(),
        gh<_i259.PostAuthSetupService>(),
      ),
    );
    gh.factory<_i250.SignInWithGoogleUseCase>(
      () => _i250.SignInWithGoogleUseCase(
        gh<_i282.AuthRepository>(),
        gh<_i259.PostAuthSetupService>(),
      ),
    );
    gh.factory<_i247.DeleteAccountUseCase>(
      () => _i247.DeleteAccountUseCase(
        gh<_i38.RemoteDbDataSource>(),
        gh<_i282.AuthRepository>(),
        gh<_i635.AnalyticsService>(),
        gh<_i1070.SessionCleanupService>(),
      ),
    );
    gh.factory<_i381.ResetAccountUseCase>(
      () => _i381.ResetAccountUseCase(
        gh<_i38.RemoteDbDataSource>(),
        gh<_i282.AuthRepository>(),
        gh<_i1070.SessionCleanupService>(),
        gh<_i635.AnalyticsService>(),
        gh<_i271.UserRepository>(),
      ),
    );
    gh.factory<_i940.AuthFacade>(
      () => _i940.AuthFacade(
        gh<_i282.AuthRepository>(),
        gh<_i167.AnonRegisterUseCase>(),
        gh<_i451.LinkAnonAccountUseCase>(),
        gh<_i874.SignOutUseCase>(),
        gh<_i766.RegisterWithEmailUseCase>(),
        gh<_i450.GetCurrentUserDataUseCase>(),
        gh<_i918.LoginWithEmailUseCase>(),
        gh<_i250.SignInWithGoogleUseCase>(),
        gh<_i264.SignInWithAppleUseCase>(),
        gh<_i899.CheckEncryptionKeyExistsUseCase>(),
        gh<_i873.RestoreKeyFromRecoveryCodeUseCase>(),
        gh<_i90.RegenerateRecoveryCodeUseCase>(),
        gh<_i544.SendPasswordResetEmailUseCase>(),
        gh<_i46.ChangePasswordUseCase>(),
        gh<_i247.DeleteAccountUseCase>(),
        gh<_i296.DeleteAnonymousAccountUseCase>(),
        gh<_i381.ResetAccountUseCase>(),
        gh<_i806.ApplyRemoteResetUseCase>(),
        gh<_i770.ApplyRemoteAccountDeletionUseCase>(),
      ),
    );
  }
}

class _$AnalyticsModule extends _i978.AnalyticsModule {}

class _$CrashlyticsModule extends _i981.CrashlyticsModule {}

class _$PerformanceModule extends _i930.PerformanceModule {}

class _$CacheManagerModule extends _i1026.CacheManagerModule {}

class _$DatabaseModule extends _i671.DatabaseModule {}
