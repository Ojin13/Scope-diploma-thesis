import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/settings_service.dart';

@injectable
class ResetLastSyncTimeUseCase implements UseCase<void, NoParams> {
  ResetLastSyncTimeUseCase(this._settingsRepository, this._settingsService);

  final SettingsRepository _settingsRepository;
  final SettingsService _settingsService;

  @override
  Future<Result<void>> call(NoParams params) async {
    LoggerService.logDebug(
      'ResetLastSyncTimeUseCase: resetting last sync time',
    );
    try {
      final epoch = DateTime.fromMillisecondsSinceEpoch(0).toUtc();

      final result = await _settingsRepository.setLastSyncTime(time: epoch);

      switch (result) {
        case Success():
          _settingsService.updateSettingsStream(lastSyncTime: epoch);
          LoggerService.logDebug('Last sync time reset to epoch');
          return const Success(null);
        case Failure(:final message):
          LoggerService.logError('Failed to reset last sync time', message);
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to reset last sync time';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
