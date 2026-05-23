import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/models/version_check/version_check_result.dart';
import 'package:scope_core/layers/domain/repository/remote_config/remote_config_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';
import 'package:scope_core/utils/version_comparator.dart';

// buildNumber matches PackageInfo.buildNumber (Android versionCode /
// iOS CFBundleVersion). Always an integer string in this project.
class AppVersionCheckParams {
  const AppVersionCheckParams({
    required this.version,
    required this.buildNumber,
  });

  final String version;
  final String buildNumber;
}

@injectable
class CheckAppVersionUseCase
    implements UseCase<VersionCheckResult, AppVersionCheckParams> {
  CheckAppVersionUseCase(this._repository);
  final RemoteConfigRepository _repository;

  // Joins version and buildNumber into a 4-segment string, then compares
  // against Remote Config thresholds. VersionComparator pads the shorter
  // side with zeros, so a 3-segment threshold ignores the build number
  // and a 4-segment threshold gates on build without a semver bump.
  @override
  Future<Result<VersionCheckResult>> call(AppVersionCheckParams params) async {
    try {
      final config = await _repository.fetchVersionConfig();
      if (config == null) {
        return const Success(
          VersionCheckResult(requirement: UpdateRequirement.none),
        );
      }

      final fullVersion = '${params.version}.${params.buildNumber}';

      if (VersionComparator.isVersionBelow(fullVersion, config.minVersion)) {
        LoggerService.logDebug(
          'App version $fullVersion below minVersion ${config.minVersion} '
          '- force update required',
        );
        return Success(
          VersionCheckResult(
            requirement: UpdateRequirement.forceUpdate,
            storeUrl: config.storeUrl,
          ),
        );
      }

      if (VersionComparator.isVersionBelow(
        fullVersion,
        config.recommendedVersion,
      )) {
        return Success(
          VersionCheckResult(
            requirement: UpdateRequirement.softUpdate,
            storeUrl: config.storeUrl,
          ),
        );
      }

      return const Success(
        VersionCheckResult(requirement: UpdateRequirement.none),
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to check app version';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
