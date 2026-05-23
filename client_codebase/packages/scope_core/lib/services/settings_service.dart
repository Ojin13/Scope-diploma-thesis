import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope_core/layers/domain/models/settings/settings.dart';

// Reactive stream of current settings. Used by the UI bloc and by
// business logic that needs settings without a BuildContext.
@LazySingleton()
class SettingsService {
  final _settingsController = BehaviorSubject<Settings>.seeded(
    Settings.defaultSettings(),
  );

  Stream<Settings> get settingsStream => _settingsController.stream;
  Settings get currentSettings => _settingsController.value;

  void updateSettingsStream({
    ThemeMode? themeMode,
    DateTime? lastSyncTime,
    bool? analyticsConsent,
    bool? hasCompletedOnboarding,
    bool? habitReminderEnabled,
    int? habitReminderMinuteOfDay,
    bool? questNotificationsEnabled,
    bool? retrospectionRemindersEnabled,
    bool? showPriorityIndicator,
    bool? showDifficultyIndicator,
    bool? showDeadlineIndicator,
    bool? showTimePeriodIndicator,
  }) {
    final currentSettings = _settingsController.value;
    final updatedSettings = currentSettings.copyWith(
      themeMode: themeMode ?? currentSettings.themeMode,
      lastSyncUtc: lastSyncTime ?? currentSettings.lastSyncUtc,
      analyticsConsent: analyticsConsent ?? currentSettings.analyticsConsent,
      hasCompletedOnboarding:
          hasCompletedOnboarding ?? currentSettings.hasCompletedOnboarding,
      habitReminderEnabled:
          habitReminderEnabled ?? currentSettings.habitReminderEnabled,
      habitReminderMinuteOfDay:
          habitReminderMinuteOfDay ?? currentSettings.habitReminderMinuteOfDay,
      questNotificationsEnabled:
          questNotificationsEnabled ??
          currentSettings.questNotificationsEnabled,
      retrospectionRemindersEnabled:
          retrospectionRemindersEnabled ??
          currentSettings.retrospectionRemindersEnabled,
      showPriorityIndicator:
          showPriorityIndicator ?? currentSettings.showPriorityIndicator,
      showDifficultyIndicator:
          showDifficultyIndicator ?? currentSettings.showDifficultyIndicator,
      showDeadlineIndicator:
          showDeadlineIndicator ?? currentSettings.showDeadlineIndicator,
      showTimePeriodIndicator:
          showTimePeriodIndicator ?? currentSettings.showTimePeriodIndicator,
    );

    _settingsController.add(updatedSettings);
  }

  // Resets last sync to epoch so the next user gets a full sync.
  void resetLastSyncTime() {
    updateSettingsStream(lastSyncTime: DateTime.fromMillisecondsSinceEpoch(0));
  }
}
