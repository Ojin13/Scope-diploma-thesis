import 'package:flutter/material.dart';

import 'package:scope_core/utils/result.dart';

abstract class SettingsRepository {
  Future<Result<bool>> setThemeSettings({required ThemeMode themeMode});
  Future<Result<ThemeMode>> getThemeSettings();

  Future<Result<bool>> setLastSyncTime({required DateTime time});
  Future<Result<DateTime>> getLastSyncTime();
  Future<Result<bool?>> getAnalyticsConsent();
  Future<Result<bool>> setAnalyticsConsent({required bool isEnabled});

  Future<Result<bool>> getOnboardingCompleted();
  Future<Result<bool>> setOnboardingCompleted();

  Future<Result<bool>> saveOnboardingProfile({required String profileJson});
  Future<Result<String>> getOnboardingProfile();
  Future<Result<bool>> clearOnboardingProfile();

  Future<Result<bool>> getHabitReminderEnabled();
  Future<Result<bool>> setHabitReminderEnabled({required bool isEnabled});
  Future<Result<int>> getHabitReminderMinuteOfDay();
  Future<Result<bool>> setHabitReminderMinuteOfDay({
    required int minuteOfDay,
  });

  Future<Result<bool>> getQuestNotificationsEnabled();
  Future<Result<bool>> setQuestNotificationsEnabled({required bool isEnabled});

  Future<Result<bool>> getRetrospectionRemindersEnabled();
  Future<Result<bool>> setRetrospectionRemindersEnabled({
    required bool isEnabled,
  });

  Future<Result<bool?>> getTaskIndicatorSetting({required String key});
  Future<Result<bool>> setTaskIndicatorSetting({
    required String key,
    required bool value,
  });

  // Null if the user has never opened the What's New page.
  Future<Result<DateTime?>> getLastSeenWhatsNewAt();
  Future<Result<bool>> setLastSeenWhatsNewAt({required DateTime time});

  // Resets sync timestamps, notification settings, and the stored
  // onboarding profile. Keeps theme, analytics consent, and the
  // hasCompletedOnboarding flag. Clearing onboarding is separate so only
  // account-deletion flows push the user back through onboarding.
  Future<Result<void>> resetSyncAndNotificationSettings();

  // Clears hasCompletedOnboarding so the next session runs the initial
  // onboarding flow. Only account-deletion flows call this; sign-out and
  // stale-state cleanup keep the flag.
  Future<Result<void>> resetOnboardingCompletion();
}
