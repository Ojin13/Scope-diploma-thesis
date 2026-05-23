import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class ClearOnboardingPrefsUseCase implements UseCase<bool, NoParams> {
  ClearOnboardingPrefsUseCase(this._settingsRepository);
  final SettingsRepository _settingsRepository;

  @override
  Future<Result<bool>> call(NoParams _) async {
    LoggerService.logDebug(
      'ClearOnboardingPrefsUseCase: clearing onboarding prefs',
    );
    try {
      return _settingsRepository.clearOnboardingProfile();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to clear onboarding prefs';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
