import 'package:injectable/injectable.dart';
import 'package:scope_core/constants/settings_keys.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/settings_service.dart';

class TaskIndicatorSettingParam {
  const TaskIndicatorSettingParam({required this.key, required this.value});

  final String key;
  final bool value;
}

@injectable
class SetTaskIndicatorSettingUseCase
    implements UseCase<void, TaskIndicatorSettingParam> {
  SetTaskIndicatorSettingUseCase(
    this._settingsRepository,
    this._settingsService,
  );

  final SettingsRepository _settingsRepository;
  final SettingsService _settingsService;

  @override
  Future<Result<void>> call(TaskIndicatorSettingParam param) async {
    LoggerService.logDebug(
      'SetTaskIndicatorSettingUseCase: setting ${param.key} to ${param.value}',
    );
    try {
      final result = await _settingsRepository.setTaskIndicatorSetting(
        key: param.key,
        value: param.value,
      );

      switch (result) {
        case Success():
          _updateStream(param.key, param.value);
          LoggerService.logDebug(
            'Task indicator setting ${param.key} set to ${param.value}',
          );
          return const Success(null);
        case Failure(:final message):
          LoggerService.logError(
            'Failed to set task indicator setting ${param.key}',
            message,
          );
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to set task indicator setting';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  void _updateStream(String key, bool value) {
    switch (key) {
      case SettingKeys.showPriorityIndicator:
        _settingsService.updateSettingsStream(showPriorityIndicator: value);
      case SettingKeys.showDifficultyIndicator:
        _settingsService.updateSettingsStream(showDifficultyIndicator: value);
      case SettingKeys.showDeadlineIndicator:
        _settingsService.updateSettingsStream(showDeadlineIndicator: value);
      case SettingKeys.showTimePeriodIndicator:
        _settingsService.updateSettingsStream(showTimePeriodIndicator: value);
    }
  }
}
