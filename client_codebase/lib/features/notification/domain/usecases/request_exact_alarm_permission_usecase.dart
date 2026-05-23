import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/notification/notification_repository.dart';
import 'package:scope_core/services/logger_service.dart';

// Android only, iOS no-op. Just opens settings, does not wait for a grant.
// Re-check permission on app resume
@injectable
class RequestExactAlarmPermissionUseCase {
  RequestExactAlarmPermissionUseCase(this._notificationRepository);

  final NotificationRepository _notificationRepository;

  Future<void> call() async {
    try {
      await _notificationRepository.requestExactAlarmsPermission();
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to open exact alarm permission settings',
        e,
        stackTrace,
      );
    }
  }
}
