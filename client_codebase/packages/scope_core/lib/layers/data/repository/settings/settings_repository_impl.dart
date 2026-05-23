import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/constants/settings_keys.dart';
import 'package:scope_core/layers/data/local/data_sources/shared_preferences_data_source.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/services/logger_service.dart';

import 'package:scope_core/utils/result.dart';

@LazySingleton(as: SettingsRepository)
class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl()
    : sharedPreferencesDataSource = SharedPreferencesDataSource();

  final SharedPreferencesDataSource sharedPreferencesDataSource;

  @override
  Future<Result<bool>> setThemeSettings({required ThemeMode themeMode}) async {
    try {
      return sharedPreferencesDataSource.setValue(
        key: SettingKeys.themeMode,
        value: _getThemeIdentifier(themeMode),
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to set theme';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<ThemeMode>> getThemeSettings() async {
    try {
      final getResult = await sharedPreferencesDataSource.getValue(
        key: SettingKeys.themeMode,
      );

      switch (getResult) {
        case Failure(:final message):
          LoggerService.logWarning('Theme mode not set when requested');
          return Failure(message);
        case Success(:final value):
          return Success(_getThemeModeFromIdentifier(value));
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get theme';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<DateTime>> getLastSyncTime() async {
    try {
      final result = await sharedPreferencesDataSource.getOrInsertValue(
        key: SettingKeys.lastSyncTimeUtc,
        value: _formatSyncTime(DateTime.fromMillisecondsSinceEpoch(0)),
      );

      switch (result) {
        case Failure(:final message):
          LoggerService.logWarning('Last sync time not set when requested');
          return Failure(message);
        case Success(:final value):
          final time = DateTime.tryParse(value);

          if (time == null) {
            LoggerService.logWarning(
              'Invalid last sync time format in storage: $value',
            );
            return const Failure('Invalid last sync time format');
          }

          return Success(time);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get last sync time';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool>> setLastSyncTime({required DateTime time}) async {
    try {
      return await sharedPreferencesDataSource.setValue(
        key: SettingKeys.lastSyncTimeUtc,
        value: _formatSyncTime(time),
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to set last sync time';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool?>> getAnalyticsConsent() async {
    try {
      final result = await sharedPreferencesDataSource.getValue(
        key: SettingKeys.analyticsConsent,
      );

      switch (result) {
        case Failure():
          // Not set yet, no decision made.
          return const Success(null);
        case Success(:final value):
          return Success(value == SettingKeys.trueValue);
      }
    } on Exception catch (exception, stackTrace) {
      const msg = 'Failed to get analytics consent';
      LoggerService.logError(msg, exception, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool>> setAnalyticsConsent({required bool isEnabled}) async {
    try {
      return sharedPreferencesDataSource.setValue(
        key: SettingKeys.analyticsConsent,
        value: isEnabled.toString(),
      );
    } on Exception catch (exception, stackTrace) {
      const msg = 'Failed to set analytics consent';
      LoggerService.logError(msg, exception, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool>> getOnboardingCompleted() async {
    try {
      final result = await sharedPreferencesDataSource.getValue(
        key: SettingKeys.hasCompletedOnboarding,
      );

      switch (result) {
        case Failure():
          return const Success(false);
        case Success(:final value):
          return Success(value == SettingKeys.trueValue);
      }
    } on Exception catch (exception, stackTrace) {
      const msg = 'Failed to get onboarding completed status';
      LoggerService.logError(msg, exception, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool>> setOnboardingCompleted() async {
    try {
      return sharedPreferencesDataSource.setValue(
        key: SettingKeys.hasCompletedOnboarding,
        value: SettingKeys.trueValue,
      );
    } on Exception catch (exception, stackTrace) {
      const msg = 'Failed to set onboarding completed';
      LoggerService.logError(msg, exception, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool>> saveOnboardingProfile({
    required String profileJson,
  }) async {
    try {
      return sharedPreferencesDataSource.setValue(
        key: SettingKeys.onboardingProfile,
        value: profileJson,
      );
    } on Exception catch (exception, stackTrace) {
      const msg = 'Failed to save onboarding profile';
      LoggerService.logError(msg, exception, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<String>> getOnboardingProfile() async {
    try {
      return sharedPreferencesDataSource.getValue(
        key: SettingKeys.onboardingProfile,
      );
    } on Exception catch (exception, stackTrace) {
      const msg = 'Failed to get onboarding profile';
      LoggerService.logError(msg, exception, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool>> clearOnboardingProfile() async {
    try {
      return sharedPreferencesDataSource.deleteRecord(
        key: SettingKeys.onboardingProfile,
      );
    } on Exception catch (exception, stackTrace) {
      const msg = 'Failed to clear onboarding profile';
      LoggerService.logError(msg, exception, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool>> getHabitReminderEnabled() async {
    try {
      final result = await sharedPreferencesDataSource.getValue(
        key: SettingKeys.habitReminderEnabled,
      );

      switch (result) {
        case Failure():
          // Default to enabled when not set.
          return const Success(true);
        case Success(:final value):
          return Success(value == SettingKeys.trueValue);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get habit reminder enabled';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool>> setHabitReminderEnabled({
    required bool isEnabled,
  }) async {
    try {
      return sharedPreferencesDataSource.setValue(
        key: SettingKeys.habitReminderEnabled,
        value: isEnabled.toString(),
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to set habit reminder enabled';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<int>> getHabitReminderMinuteOfDay() async {
    try {
      final result = await sharedPreferencesDataSource.getValue(
        key: SettingKeys.habitReminderMinuteOfDay,
      );

      switch (result) {
        case Failure():
          // Default to 20:00 when not set.
          return const Success(1200);
        case Success(:final value):
          final minuteOfDay = int.tryParse(value);
          if (minuteOfDay == null || minuteOfDay < 0 || minuteOfDay > 1439) {
            return const Success(1200);
          }
          return Success(minuteOfDay);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get habit reminder minute of day';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool>> setHabitReminderMinuteOfDay({
    required int minuteOfDay,
  }) async {
    try {
      return sharedPreferencesDataSource.setValue(
        key: SettingKeys.habitReminderMinuteOfDay,
        value: minuteOfDay.toString(),
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to set habit reminder minute of day';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool>> getQuestNotificationsEnabled() async {
    try {
      final result = await sharedPreferencesDataSource.getValue(
        key: SettingKeys.questNotificationsEnabled,
      );

      switch (result) {
        case Failure():
          // Default to enabled when not set.
          return const Success(true);
        case Success(:final value):
          return Success(value == SettingKeys.trueValue);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get quest notifications enabled';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool>> setQuestNotificationsEnabled({
    required bool isEnabled,
  }) async {
    try {
      return sharedPreferencesDataSource.setValue(
        key: SettingKeys.questNotificationsEnabled,
        value: isEnabled.toString(),
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to set quest notifications enabled';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool>> getRetrospectionRemindersEnabled() async {
    try {
      final result = await sharedPreferencesDataSource.getValue(
        key: SettingKeys.retrospectionRemindersEnabled,
      );

      switch (result) {
        case Failure():
          // Default to enabled when not set.
          return const Success(true);
        case Success(:final value):
          return Success(value == SettingKeys.trueValue);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get retrospection reminders enabled';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool>> setRetrospectionRemindersEnabled({
    required bool isEnabled,
  }) async {
    try {
      return sharedPreferencesDataSource.setValue(
        key: SettingKeys.retrospectionRemindersEnabled,
        value: isEnabled.toString(),
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to set retrospection reminders enabled';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool?>> getTaskIndicatorSetting({required String key}) async {
    try {
      final result = await sharedPreferencesDataSource.getValue(key: key);

      switch (result) {
        case Failure():
          // Not set yet, no preference either way.
          return const Success(null);
        case Success(:final value):
          return Success(value == SettingKeys.trueValue);
      }
    } on Exception catch (e, stackTrace) {
      final msg = 'Failed to get task indicator setting: $key';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }

  @override
  Future<Result<bool>> setTaskIndicatorSetting({
    required String key,
    required bool value,
  }) async {
    try {
      return sharedPreferencesDataSource.setValue(
        key: key,
        value: value.toString(),
      );
    } on Exception catch (e, stackTrace) {
      final msg = 'Failed to set task indicator setting: $key';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }

  @override
  Future<Result<DateTime?>> getLastSeenWhatsNewAt() async {
    try {
      final result = await sharedPreferencesDataSource.getValue(
        key: SettingKeys.lastSeenWhatsNewAt,
      );
      switch (result) {
        case Failure():
          // User has never opened the What's New page.
          return const Success(null);
        case Success(:final value):
          final time = DateTime.tryParse(value);
          if (time == null) {
            LoggerService.logWarning(
              'Invalid last-seen-whats-new timestamp in storage',
            );
            return const Failure('Invalid last-seen-whats-new timestamp');
          }
          return Success(time.toUtc());
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get last-seen-whats-new timestamp';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool>> setLastSeenWhatsNewAt({required DateTime time}) async {
    try {
      return await sharedPreferencesDataSource.setValue(
        key: SettingKeys.lastSeenWhatsNewAt,
        value: time.toUtc().toIso8601String(),
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to set last-seen-whats-new timestamp';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> resetSyncAndNotificationSettings() async {
    try {
      await Future.wait([
        sharedPreferencesDataSource.deleteRecord(
          key: SettingKeys.lastSyncTimeUtc,
        ),
        sharedPreferencesDataSource.deleteRecord(
          key: SettingKeys.habitReminderEnabled,
        ),
        sharedPreferencesDataSource.deleteRecord(
          key: SettingKeys.habitReminderMinuteOfDay,
        ),
        sharedPreferencesDataSource.deleteRecord(
          key: SettingKeys.questNotificationsEnabled,
        ),
        sharedPreferencesDataSource.deleteRecord(
          key: SettingKeys.retrospectionRemindersEnabled,
        ),
        sharedPreferencesDataSource.deleteRecord(
          key: SettingKeys.onboardingProfile,
        ),
        sharedPreferencesDataSource.deleteRecord(
          key: SettingKeys.lastSeenWhatsNewAt,
        ),
      ]);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to reset sync and notification settings';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> resetOnboardingCompletion() async {
    try {
      await sharedPreferencesDataSource.deleteRecord(
        key: SettingKeys.hasCompletedOnboarding,
      );
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to reset onboarding completion flag';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  String _formatSyncTime(DateTime time) {
    return time.toUtc().toIso8601String();
  }

  // TODO(dev): Convert to ThemeMode extension methods
  String _getThemeIdentifier(ThemeMode themeMode) {
    switch (themeMode) {
      case ThemeMode.dark:
        return SettingKeys.darkTheme;
      case ThemeMode.light:
        return SettingKeys.lightTheme;
      case ThemeMode.system:
        return SettingKeys.systemTheme;
    }
  }

  ThemeMode _getThemeModeFromIdentifier(String identifier) {
    switch (identifier) {
      case SettingKeys.darkTheme:
        return ThemeMode.dark;
      case SettingKeys.lightTheme:
        return ThemeMode.light;
      case SettingKeys.systemTheme:
        return ThemeMode.system;
      default:
        return ThemeMode.system;
    }
  }
}
