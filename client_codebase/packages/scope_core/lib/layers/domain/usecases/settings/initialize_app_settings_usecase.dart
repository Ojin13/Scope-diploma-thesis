import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/constants/settings_keys.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/settings_service.dart';

@injectable
class InitializeAppSettingsUseCase implements UseCase<void, NoParams> {
  InitializeAppSettingsUseCase(
    this.settingsRepository,
    this.translationService,
    this.settingsService,
  );
  final SettingsRepository settingsRepository;
  final TranslationService translationService;
  final SettingsService settingsService;

  @override
  Future<Result<void>> call(_) async {
    LoggerService.logDebug(
      'InitializeAppSettingsUseCase: initializing app settings',
    );
    try {
      final themeModeResult = await _initThemeModeSettings();
      final lastSyncTimeResult = await _initLastSyncTimeSettings();
      final analyticsConsentResult = await _initAnalyticsConsentSettings();
      final onboardingCompletedResult =
          await _initOnboardingCompletedSettings();
      final habitReminderEnabledResult =
          await _initHabitReminderEnabledSettings();
      final habitReminderMinuteOfDayResult =
          await _initHabitReminderMinuteOfDaySettings();
      final questNotificationsEnabledResult =
          await _initQuestNotificationsEnabledSettings();
      final retrospectionRemindersEnabledResult =
          await _initRetrospectionRemindersEnabledSettings();
      final showPriorityIndicatorResult = await _initTaskIndicatorSetting(
        SettingKeys.showPriorityIndicator,
      );
      final showDifficultyIndicatorResult = await _initTaskIndicatorSetting(
        SettingKeys.showDifficultyIndicator,
      );
      final showDeadlineIndicatorResult = await _initTaskIndicatorSetting(
        SettingKeys.showDeadlineIndicator,
      );
      final showTimePeriodIndicatorResult = await _initTaskIndicatorSetting(
        SettingKeys.showTimePeriodIndicator,
      );

      // Push initial values into SettingsService so the global Settings
      // stream has something to emit.
      settingsService.updateSettingsStream(
        themeMode: themeModeResult,
        lastSyncTime: lastSyncTimeResult,
        analyticsConsent: analyticsConsentResult,
        hasCompletedOnboarding: onboardingCompletedResult,
        habitReminderEnabled: habitReminderEnabledResult,
        habitReminderMinuteOfDay: habitReminderMinuteOfDayResult,
        questNotificationsEnabled: questNotificationsEnabledResult,
        retrospectionRemindersEnabled: retrospectionRemindersEnabledResult,
        showPriorityIndicator: showPriorityIndicatorResult,
        showDifficultyIndicator: showDifficultyIndicatorResult,
        showDeadlineIndicator: showDeadlineIndicatorResult,
        showTimePeriodIndicator: showTimePeriodIndicatorResult,
      );

      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to initialize app settings';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  Future<ThemeMode> _initThemeModeSettings() async {
    final result = await settingsRepository.getThemeSettings();

    switch (result) {
      case Failure():
        // Key not set yet. Default to dark.
        const defaultValue = ThemeMode.dark;
        await settingsRepository.setThemeSettings(themeMode: defaultValue);
        return defaultValue;
      case Success(:final value):
        return value;
    }
  }

  Future<DateTime> _initLastSyncTimeSettings() async {
    final result = await settingsRepository.getLastSyncTime();

    switch (result) {
      case Failure():
        // Key not set yet. Default to epoch.
        final defaultValue = DateTime.fromMillisecondsSinceEpoch(0);
        await settingsRepository.setLastSyncTime(time: defaultValue);
        return defaultValue;
      case Success(:final value):
        return value;
    }
  }

  Future<bool?> _initAnalyticsConsentSettings() async {
    final result = await settingsRepository.getAnalyticsConsent();

    switch (result) {
      case Failure():
        // Null means the user has not answered yet.
        return null;
      case Success(:final value):
        return value;
    }
  }

  Future<bool> _initOnboardingCompletedSettings() async {
    final result = await settingsRepository.getOnboardingCompleted();

    switch (result) {
      case Failure():
        return false;
      case Success(:final value):
        return value;
    }
  }

  Future<bool> _initHabitReminderEnabledSettings() async {
    final result = await settingsRepository.getHabitReminderEnabled();

    switch (result) {
      case Failure():
        // Default: enabled.
        return true;
      case Success(:final value):
        return value;
    }
  }

  Future<int> _initHabitReminderMinuteOfDaySettings() async {
    final result = await settingsRepository.getHabitReminderMinuteOfDay();

    switch (result) {
      case Failure():
        // Default: 20:00.
        return 1200;
      case Success(:final value):
        return value;
    }
  }

  Future<bool> _initQuestNotificationsEnabledSettings() async {
    final result = await settingsRepository.getQuestNotificationsEnabled();

    switch (result) {
      case Failure():
        return true;
      case Success(:final value):
        return value;
    }
  }

  Future<bool> _initRetrospectionRemindersEnabledSettings() async {
    final result = await settingsRepository.getRetrospectionRemindersEnabled();

    switch (result) {
      case Failure():
        return true;
      case Success(:final value):
        return value;
    }
  }

  Future<bool?> _initTaskIndicatorSetting(String key) async {
    final result = await settingsRepository.getTaskIndicatorSetting(key: key);

    switch (result) {
      case Failure():
        return null;
      case Success(:final value):
        return value;
    }
  }
}
