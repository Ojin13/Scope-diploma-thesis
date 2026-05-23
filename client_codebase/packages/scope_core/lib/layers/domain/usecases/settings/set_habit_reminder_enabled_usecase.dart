import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/settings_service.dart';

@injectable
class SetHabitReminderEnabledUseCase implements UseCase<void, bool> {
  SetHabitReminderEnabledUseCase(
    this._settingsRepository,
    this._settingsService,
  );

  final SettingsRepository _settingsRepository;
  final SettingsService _settingsService;

  @override
  Future<Result<void>> call(bool isEnabled) async {
    LoggerService.logDebug(
      'SetHabitReminderEnabledUseCase: setting habit reminder enabled=$isEnabled',
    );
    try {
      final result = await _settingsRepository.setHabitReminderEnabled(
        isEnabled: isEnabled,
      );

      switch (result) {
        case Success():
          _settingsService.updateSettingsStream(
            habitReminderEnabled: isEnabled,
          );
          LoggerService.logDebug('Habit reminder enabled set to $isEnabled');
          return const Success(null);
        case Failure(:final message):
          LoggerService.logError(
            'Failed to set habit reminder enabled',
            message,
          );
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to set habit reminder enabled';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
