import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/settings_service.dart';

@injectable
class MarkOnboardingCompleteUseCase implements UseCase<bool, NoParams> {
  MarkOnboardingCompleteUseCase(
    this._settingsRepository,
    this._settingsService,
  );
  final SettingsRepository _settingsRepository;
  final SettingsService _settingsService;

  @override
  Future<Result<bool>> call(NoParams _) async {
    LoggerService.logDebug(
      'MarkOnboardingCompleteUseCase: marking onboarding complete',
    );
    try {
      final result = await _settingsRepository.setOnboardingCompleted();

      switch (result) {
        case Success():
          _settingsService.updateSettingsStream(hasCompletedOnboarding: true);
          return const Success(true);
        case Failure(:final message):
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to mark onboarding as complete';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
