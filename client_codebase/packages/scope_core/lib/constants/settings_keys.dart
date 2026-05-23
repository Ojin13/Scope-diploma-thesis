class SettingKeys {
  static const String themeMode = 'themeMode';
  static const String darkTheme = 'dark';
  static const String lightTheme = 'light';
  static const String systemTheme = 'system';
  static const String lastSyncTimeUtc = 'lastSyncTime';
  static const String encryptionKey = 'encryptionKey';
  static const String databasePassphrase = 'database_passphrase';
  static const String hmacKey = 'hmacKey';
  static const String analyticsConsent = 'analyticsConsent';
  static const String hasCompletedOnboarding = 'hasCompletedOnboarding';
  static const String onboardingProfile = 'onboardingProfile';
  static const String habitReminderEnabled = 'habitReminderEnabled';
  static const String habitReminderMinuteOfDay = 'habitReminderMinuteOfDay';
  static const String questNotificationsEnabled = 'questNotificationsEnabled';
  static const String retrospectionRemindersEnabled =
      'retrospectionRemindersEnabled';
  static const String showPriorityIndicator = 'showPriorityIndicator';
  static const String showDifficultyIndicator = 'showDifficultyIndicator';
  static const String showDeadlineIndicator = 'showDeadlineIndicator';
  static const String showTimePeriodIndicator = 'showTimePeriodIndicator';
  static const String lastSeenWhatsNewAt = 'lastSeenWhatsNewAt';

  // SharedPreferences stores booleans as strings. Use these constants
  // so we are not sprinkling literal 'true' and 'false' around the code.
  static const String trueValue = 'true';
  static const String falseValue = 'false';
}
