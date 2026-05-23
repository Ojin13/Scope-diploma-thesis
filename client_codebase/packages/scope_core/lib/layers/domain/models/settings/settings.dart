import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings.freezed.dart';

@freezed
abstract class Settings with _$Settings {
  const factory Settings({
    required ThemeMode themeMode,
    required DateTime lastSyncUtc,
    // Nullable so we can tell apart "not asked yet" from a real answer.
    bool? analyticsConsent,
    @Default(false) bool hasCompletedOnboarding,
    @Default(true) bool habitReminderEnabled,
    @Default(1200) int habitReminderMinuteOfDay,
    @Default(true) bool questNotificationsEnabled,
    @Default(true) bool retrospectionRemindersEnabled,
    bool? showPriorityIndicator,
    bool? showDifficultyIndicator,
    bool? showDeadlineIndicator,
    bool? showTimePeriodIndicator,
  }) = _Settings;

  factory Settings.defaultSettings() {
    return Settings(
      themeMode: ThemeMode.dark,
      lastSyncUtc: DateTime.fromMillisecondsSinceEpoch(0),
    );
  }
}
