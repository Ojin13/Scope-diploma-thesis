import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/services/analytics/analytics_config.dart';
import 'package:scope_core/services/analytics/analytics_constants.dart';
import 'package:scope_core/services/analytics/analytics_event.dart';
import 'package:scope_core/services/analytics/analytics_provider.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/settings_service.dart';

@LazySingleton()
class AnalyticsService {
  AnalyticsService(
    this._provider,
    this._settingsService,
    this._authRepository,
  );

  final AnalyticsProvider _provider;
  final SettingsService _settingsService;
  final AuthRepository _authRepository;
  StreamSubscription<String?>? _authSubscription;
  NavigatorObserver createObserver() => _provider.createObserver();

  Future<void> initialize(AnalyticsConfig config) async {
    try {
      await _provider.initialize(config);

      await updateCollectionEnabled(
        enabled: _settingsService.currentSettings.analyticsConsent ?? true,
      );

      _watchUserIdForEvents();
    } on Exception catch (e, stackTrace) {
      LoggerService.logErrorToCrashlytics(
        message: 'AnalyticsService: Failed to initialize',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  void _watchUserIdForEvents() {
    _authSubscription = _authRepository.authStateChanges.listen(
      (userId) async {
        try {
          await _provider.setUserId(userId);
        } on Exception catch (e, stackTrace) {
          LoggerService.logError(
            'AnalyticsService: Failed to set user ID',
            e,
            stackTrace,
          );
        }
      },
      onError: (Object error, StackTrace stackTrace) {
        LoggerService.logError(
          'AnalyticsService: Auth state stream error',
          error,
          stackTrace,
        );
      },
    );
  }

  Future<void> updateCollectionEnabled({required bool enabled}) async {
    try {
      await _provider.setCollectionEnabled(enabled: enabled);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'AnalyticsService: Failed to update collection enabled status',
        e,
        stackTrace,
      );
    }
  }

  Future<void> logEvent(AnalyticsEvent event) async {
    final allowEventLogging =
        _settingsService.currentSettings.analyticsConsent ?? true;

    if (!allowEventLogging) {
      return;
    }

    try {
      await _provider.logEvent(event);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'AnalyticsService: Failed to log event',
        e,
        stackTrace,
      );
    }
  }

  Future<void> setUserId(String? userId) async {
    try {
      await _provider.setUserId(userId);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'AnalyticsService: Failed to set user ID',
        e,
        stackTrace,
      );
    }
  }

  Future<void> setUserProperty({
    required String name,
    required String? value,
  }) async {
    try {
      await _provider.setUserProperty(name: name, value: value);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'AnalyticsService: Failed to set user property',
        e,
        stackTrace,
      );
    }
  }

  // Wipe user-scoped analytics properties so the previous user's data does
  // not leak into the next user on the same device. Called on sign-out and
  // account deletion.
  Future<void> clearOnboardingUserProperties() async {
    await setUserProperty(
      name: AnalyticsConstants.userPropGender,
      value: null,
    );
    await setUserProperty(
      name: AnalyticsConstants.userPropBirthYear,
      value: null,
    );
    await setUserProperty(
      name: AnalyticsConstants.userPropChecklistCompleted,
      value: null,
    );
    await setUserProperty(
      name: AnalyticsConstants.userPropAvatarClass,
      value: null,
    );
    await setUserProperty(
      name: AnalyticsConstants.userPropAvatarLevel,
      value: null,
    );
  }

  // Clears the local event buffer and app instance ID. Call on logout or
  // account deletion so data does not leak across users.
  Future<void> resetData() async {
    try {
      await _provider.resetData();
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'AnalyticsService: Failed to reset analytics data',
        e,
        stackTrace,
      );
    }
  }

  void dispose() {
    _authSubscription?.cancel();
  }
}
