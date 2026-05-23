import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/settings_service.dart';
import 'package:scope_core/utils/result.dart';

@injectable
class SetHabitReminderTimeUseCase {
  SetHabitReminderTimeUseCase(this._settingsRepository, this._settingsService);

  final SettingsRepository _settingsRepository;
  final SettingsService _settingsService;

  Future<Result<void>> call({required int minuteOfDay}) async {
    LoggerService.logDebug(
      'SetHabitReminderTimeUseCase: setting habit reminder minuteOfDay=$minuteOfDay',
    );
    try {
      final result = await _settingsRepository.setHabitReminderMinuteOfDay(
        minuteOfDay: minuteOfDay,
      );

      if (result is Failure) {
        const msg = 'Failed to set habit reminder time';
        LoggerService.logError(msg);
        return const Failure(msg);
      }

      _settingsService.updateSettingsStream(
        habitReminderMinuteOfDay: minuteOfDay,
      );
      final hour = minuteOfDay ~/ 60;
      final minute = minuteOfDay % 60;
      LoggerService.logDebug(
        'Habit reminder time set to '
        '${hour.toString().padLeft(2, '0')}:'
        '${minute.toString().padLeft(2, '0')}',
      );
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to set habit reminder time';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
