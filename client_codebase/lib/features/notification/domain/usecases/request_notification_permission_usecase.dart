import 'package:injectable/injectable.dart';
import 'package:scope/features/notification/domain/usecases/notification_permission_result.dart';
import 'package:scope_core/layers/domain/repository/notification/notification_repository.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class RequestNotificationPermissionUseCase {
  RequestNotificationPermissionUseCase(this._notificationRepository);

  final NotificationRepository _notificationRepository;

  Future<NotificationPermissionResult> check() async {
    if (await _notificationRepository.isPermissionGranted()) {
      return NotificationPermissionResult.granted;
    }
    if (await _notificationRepository.isPermissionPermanentlyDenied()) {
      return NotificationPermissionResult.permanentlyDenied;
    }
    return NotificationPermissionResult.denied;
  }

  Future<NotificationPermissionResult> call() async {
    LoggerService.logDebug(
      'RequestNotificationPermissionUseCase: requesting permission',
    );
    try {
      final currentStatus = await check();
      if (currentStatus != NotificationPermissionResult.denied) {
        return currentStatus;
      }

      LoggerService.logDebug(
        'Requesting notification permission via system dialog',
      );

      final granted = await _notificationRepository.requestPermissions();
      if (granted) {
        return NotificationPermissionResult.granted;
      }

      if (await _notificationRepository.isPermissionPermanentlyDenied()) {
        return NotificationPermissionResult.permanentlyDenied;
      }

      return NotificationPermissionResult.denied;
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to request notification permission',
        e,
        stackTrace,
      );
      return NotificationPermissionResult.denied;
    }
  }
}
