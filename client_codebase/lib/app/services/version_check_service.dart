import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:scope_core/layers/domain/models/version_check/version_check_result.dart';
import 'package:scope_core/layers/domain/repository/remote_config/remote_config_repository.dart';
import 'package:scope_core/layers/domain/usecases/version_check/check_app_version_usecase.dart';
import 'package:scope_core/services/logger_service.dart';

// Extends ChangeNotifier so GoRouter's refreshListenable re-evaluates
// when the version check result changes.
@lazySingleton
class VersionCheckService extends ChangeNotifier {
  VersionCheckService(this._repository, this._checkAppVersionUseCase);

  final RemoteConfigRepository _repository;
  final CheckAppVersionUseCase _checkAppVersionUseCase;
  StreamSubscription<void>? _configSubscription;

  VersionCheckResult? versionCheckResult;

  Future<void> checkVersion({
    required String version,
    required String buildNumber,
  }) async {
    final result = await _checkAppVersionUseCase(
      AppVersionCheckParams(version: version, buildNumber: buildNumber),
    );
    versionCheckResult = result.getValue();
    notifyListeners();
    LoggerService.logDebug(
      'VersionCheckService: App version $version build $buildNumber '
      'checked against thresholds, required action: '
      '${versionCheckResult?.requirement.name}',
    );
  }

  // On new Remote Config publish, re-checks the version and notifies router.
  void startListening() {
    _configSubscription?.cancel();
    _configSubscription = _repository.onConfigUpdated.listen((_) async {
      await recheckForForceUpdate();
    });
  }

  Future<void> recheckForForceUpdate() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final result = await _checkAppVersionUseCase(
        AppVersionCheckParams(
          version: packageInfo.version,
          buildNumber: packageInfo.buildNumber,
        ),
      );
      versionCheckResult = result.getValue();
      notifyListeners();
    } on Exception catch (e, stackTrace) {
      LoggerService.logErrorToCrashlytics(
        message: 'VersionCheckService: Failed to re-check app version',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  @override
  void dispose() {
    _configSubscription?.cancel();
    _configSubscription = null;
    super.dispose();
  }
}
