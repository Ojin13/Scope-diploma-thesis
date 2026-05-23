import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/settings_service.dart';

@injectable
class SetQuestNotificationsEnabledUseCase implements UseCase<void, bool> {
  SetQuestNotificationsEnabledUseCase(
    this._settingsRepository,
    this._settingsService,
  );

  final SettingsRepository _settingsRepository;
  final SettingsService _settingsService;

  @override
  Future<Result<void>> call(bool isEnabled) async {
    LoggerService.logDebug(
      'SetQuestNotificationsEnabledUseCase: setting quest notifications enabled=$isEnabled',
    );
    try {
      final result = await _settingsRepository.setQuestNotificationsEnabled(
        isEnabled: isEnabled,
      );

      switch (result) {
        case Success():
          _settingsService.updateSettingsStream(
            questNotificationsEnabled: isEnabled,
          );
          LoggerService.logDebug(
            'Quest notifications enabled set to $isEnabled',
          );
          return const Success(null);
        case Failure(:final message):
          LoggerService.logError(
            'Failed to set quest notifications enabled',
            message,
          );
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to set quest notifications enabled';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
