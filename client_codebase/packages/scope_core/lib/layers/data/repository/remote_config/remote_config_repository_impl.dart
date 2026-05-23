import 'dart:io';

import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/repository/remote_config/remote_config_initializer.dart';
import 'package:scope_core/layers/domain/models/app_config/app_config.dart';
import 'package:scope_core/layers/domain/models/version_check/version_config.dart';
import 'package:scope_core/layers/domain/repository/remote_config/remote_config_repository.dart';
import 'package:scope_core/services/logger_service.dart';

@LazySingleton(as: RemoteConfigRepository)
class RemoteConfigRepositoryImpl implements RemoteConfigRepository {
  RemoteConfigRepositoryImpl(this._remoteConfig);

  final FirebaseRemoteConfig _remoteConfig;

  @override
  Future<VersionConfig?> fetchVersionConfig() async {
    try {
      await RemoteConfigInitializer.ensureInitialized(_remoteConfig);
      await _remoteConfig.fetchAndActivate();
      return _readVersionConfig();
      // firebase_remote_config surfaces platform failures (network,
      // throttling, unavailable) as FlutterError via pigeon, which is
      // an Error subclass. Catch it so transient fetches return null
      // instead of escaping to the zone handler.
      // ignore: avoid_catching_errors
    } on FlutterError catch (e, stackTrace) {
      LoggerService.logErrorToCrashlytics(
        message: 'Remote Config fetch failed (platform error)',
        error: e,
        stackTrace: stackTrace,
      );
      return null;
    } on Exception catch (e, stackTrace) {
      LoggerService.logErrorToCrashlytics(
        message: 'Failed to fetch version config from Remote Config',
        error: e,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  @override
  Stream<VersionConfig?> get onConfigUpdated {
    return _remoteConfig.onConfigUpdated.asyncMap((event) async {
      LoggerService.logDebug('Remote Config updated, activating new config');

      try {
        await _remoteConfig.activate();
        return _readVersionConfig();
        // Pigeon surfaces platform-side failures as FlutterError.
        // ignore: avoid_catching_errors
      } on FlutterError catch (e, stackTrace) {
        LoggerService.logErrorToCrashlytics(
          message: 'Real-time config activate failed (platform error)',
          error: e,
          stackTrace: stackTrace,
        );
        return null;
      } on Exception catch (e, stackTrace) {
        LoggerService.logErrorToCrashlytics(
          message: 'Failed to process real-time config update',
          error: e,
          stackTrace: stackTrace,
        );
        return null;
      }
    });
  }

  @override
  Stream<AppConfig?> get onAppConfigUpdated {
    return _remoteConfig.onConfigUpdated.asyncMap((event) async {
      try {
        await _remoteConfig.activate();
        return _readAppConfig();
        // Pigeon surfaces platform-side failures as FlutterError.
        // ignore: avoid_catching_errors
      } on FlutterError catch (e, stackTrace) {
        LoggerService.logErrorToCrashlytics(
          message: 'Real-time app config activate failed (platform error)',
          error: e,
          stackTrace: stackTrace,
        );
        return null;
      } on Exception catch (e, stackTrace) {
        LoggerService.logErrorToCrashlytics(
          message: 'Failed to process real-time app config update',
          error: e,
          stackTrace: stackTrace,
        );
        return null;
      }
    });
  }

  @override
  AppConfig getAppConfig() => _readAppConfig();

  AppConfig _readAppConfig() {
    return AppConfig(
      discordUrl: _remoteConfig.getString(RemoteConfigKeys.discordUrl),
      contactEmail: _remoteConfig.getString(RemoteConfigKeys.contactEmail),
      websiteUrl: _remoteConfig.getString(RemoteConfigKeys.websiteUrl),
      instagramUrl: _remoteConfig.getString(RemoteConfigKeys.instagramUrl),
      usageGuideUrl: _remoteConfig.getString(RemoteConfigKeys.usageGuideUrl),
    );
  }

  VersionConfig _readVersionConfig() {
    final minVersionKey = Platform.isIOS
        ? RemoteConfigKeys.iosMinVersion
        : RemoteConfigKeys.androidMinVersion;

    final recommendedVersionKey = Platform.isIOS
        ? RemoteConfigKeys.iosRecommendedVersion
        : RemoteConfigKeys.androidRecommendedVersion;

    final storeUrlKey = Platform.isIOS
        ? RemoteConfigKeys.iosStoreUrl
        : RemoteConfigKeys.androidStoreUrl;

    return VersionConfig(
      minVersion: _remoteConfig.getString(minVersionKey),
      recommendedVersion: _remoteConfig.getString(recommendedVersionKey),
      storeUrl: _remoteConfig.getString(storeUrlKey),
    );
  }
}
