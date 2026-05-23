import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';

abstract class RemoteConfigKeys {
  static const iosMinVersion = 'ios_min_version';
  static const androidMinVersion = 'android_min_version';
  static const iosRecommendedVersion = 'ios_recommended_version';
  static const androidRecommendedVersion = 'android_recommended_version';
  static const iosStoreUrl = 'ios_store_url';
  static const androidStoreUrl = 'android_store_url';

  static const discordUrl = 'discord_url';
  static const contactEmail = 'contact_email';
  static const websiteUrl = 'website_url';
  static const instagramUrl = 'instagram_url';
  static const usageGuideUrl = 'usage_guide_url';
}

const _defaultValues = <String, String>{
  RemoteConfigKeys.iosMinVersion: '1.0.0',
  RemoteConfigKeys.androidMinVersion: '1.0.0',
  RemoteConfigKeys.iosRecommendedVersion: '1.0.0',
  RemoteConfigKeys.androidRecommendedVersion: '1.0.0',
  RemoteConfigKeys.iosStoreUrl: 'https://apps.apple.com/app/idYOUR_APP_ID',
  RemoteConfigKeys.androidStoreUrl:
      'https://play.google.com/store/apps/details?id=com.ojin.scope',

  RemoteConfigKeys.discordUrl: 'https://discord.gg/amrkctBCEQ',
  RemoteConfigKeys.contactEmail: 'scopeit.dev@gmail.com',
  RemoteConfigKeys.websiteUrl: 'https://www.scopeRPG.com',
  RemoteConfigKeys.instagramUrl: 'https://www.instagram.com/scope_rpg/',
  RemoteConfigKeys.usageGuideUrl: 'https://scoperpg.com/guide',
};

class RemoteConfigInitializer {
  RemoteConfigInitializer._();

  static bool _isInitialized = false;

  // Safe to call more than once, only the first call does work.
  static Future<void> ensureInitialized(
    FirebaseRemoteConfig remoteConfig,
  ) async {
    if (_isInitialized) {
      return;
    }

    await remoteConfig.setConfigSettings(
      RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 10),
        minimumFetchInterval: kDebugMode
            ? Duration.zero
            : const Duration(hours: 1),
      ),
    );

    await remoteConfig.setDefaults(_defaultValues);
    _isInitialized = true;
  }
}
