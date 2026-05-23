import 'package:scope_core/layers/domain/models/app_config/app_config.dart';
import 'package:scope_core/layers/domain/models/version_check/version_config.dart';

abstract class RemoteConfigRepository {
  // Fail-open: returns null on fetch failure so the app still lets the
  // user through when config is unavailable.
  Future<VersionConfig?> fetchVersionConfig();

  // Emits null if activation fails.
  Stream<VersionConfig?> get onConfigUpdated;

  // Reads from the already-activated Remote Config instance.
  AppConfig getAppConfig();

  // Emits null if activation fails.
  Stream<AppConfig?> get onAppConfigUpdated;
}
