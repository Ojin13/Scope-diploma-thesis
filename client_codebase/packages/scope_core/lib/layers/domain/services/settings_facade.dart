import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/usecases/settings/change_theme_usecase.dart';
import 'package:scope_core/layers/domain/usecases/settings/initialize_app_settings_usecase.dart';
import 'package:scope_core/layers/domain/usecases/settings/reset_last_sync_time_usecase.dart';
import 'package:scope_core/layers/domain/usecases/settings/set_analytics_consent_usecase.dart';
import 'package:scope_core/layers/domain/usecases/settings/set_habit_reminder_enabled_usecase.dart';
import 'package:scope_core/layers/domain/usecases/settings/set_habit_reminder_time_usecase.dart';
import 'package:scope_core/layers/domain/usecases/settings/set_quest_notifications_enabled_usecase.dart';
import 'package:scope_core/layers/domain/usecases/settings/set_retrospection_reminders_enabled_usecase.dart';
import 'package:scope_core/layers/domain/usecases/settings/set_task_indicator_setting_usecase.dart';
import 'package:scope_core/services/settings_service.dart';

@injectable
class SettingsFacade {
  SettingsFacade(
    this.changeThemeUseCase,
    this.initializeAppSettingsUseCase,
    this.resetLastSyncTimeUseCase,
    this.setAnalyticsConsentUseCase,
    this.setHabitReminderEnabledUseCase,
    this.setHabitReminderTimeUseCase,
    this.setQuestNotificationsEnabledUseCase,
    this.setRetrospectionRemindersEnabledUseCase,
    this.setTaskIndicatorSettingUseCase,
    this.settingsService,
  );
  final ChangeThemeUseCase changeThemeUseCase;
  final InitializeAppSettingsUseCase initializeAppSettingsUseCase;
  final ResetLastSyncTimeUseCase resetLastSyncTimeUseCase;
  final SetAnalyticsConsentUseCase setAnalyticsConsentUseCase;
  final SetHabitReminderEnabledUseCase setHabitReminderEnabledUseCase;
  final SetHabitReminderTimeUseCase setHabitReminderTimeUseCase;
  final SetQuestNotificationsEnabledUseCase setQuestNotificationsEnabledUseCase;
  final SetRetrospectionRemindersEnabledUseCase
  setRetrospectionRemindersEnabledUseCase;
  final SetTaskIndicatorSettingUseCase setTaskIndicatorSettingUseCase;
  final SettingsService settingsService;
}
