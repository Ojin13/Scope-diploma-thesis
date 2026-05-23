import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/notification/notification_repository.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class OpenNotificationSettingsUseCase {
  OpenNotificationSettingsUseCase(this._notificationRepository);

  final NotificationRepository _notificationRepository;

  Future<void> call() async {
    LoggerService.logDebug(
      'OpenNotificationSettingsUseCase: opening notification settings',
    );
    try {
      await _notificationRepository.openSettings();
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to open notification settings',
        e,
        stackTrace,
      );
    }
  }
}
