part of 'settings_bloc.dart';

@freezed
sealed class SettingsBlocEvent with _$SettingsBlocEvent {
  const factory SettingsBlocEvent.setTheme(ThemeMode themeMode) =
      _SetThemeEvent;
  const factory SettingsBlocEvent.setAnalyticsConsent({
    required bool isEnabled,
  }) = _SetAnalyticsConsentEvent;
  const factory SettingsBlocEvent.setHabitReminderEnabled({
    required bool isEnabled,
  }) = _SetHabitReminderEnabledEvent;
  const factory SettingsBlocEvent.setHabitReminderTime({
    required int minuteOfDay,
  }) = _SetHabitReminderTimeEvent;
  const factory SettingsBlocEvent.initSettings() = _InitSettingsEvent;
  const factory SettingsBlocEvent.watchSettingsStream() =
      _WatchSettingsStreamEvent;

  const factory SettingsBlocEvent.setQuestNotificationsEnabled({
    required bool isEnabled,
  }) = _SetQuestNotificationsEnabledEvent;

  const factory SettingsBlocEvent.setRetrospectionRemindersEnabled({
    required bool isEnabled,
  }) = _SetRetrospectionRemindersEnabledEvent;

  // resets last sync time and triggers a full resync
  const factory SettingsBlocEvent.resetSyncTime() = _ResetSyncTimeEvent;

  const factory SettingsBlocEvent.watchAppConfig() = _WatchAppConfigEvent;

  const factory SettingsBlocEvent.setTaskIndicatorSetting({
    required String key,
    required bool value,
  }) = _SetTaskIndicatorSettingEvent;

  // debounced in the bloc
  const factory SettingsBlocEvent.updateUsername({
    required String username,
  }) = _UpdateUsernameEvent;
}
