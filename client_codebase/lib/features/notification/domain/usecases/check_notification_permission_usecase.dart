import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/notification/notification_repository.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class CheckNotificationPermissionUseCase {
  CheckNotificationPermissionUseCase(this._notificationRepository);

  final NotificationRepository _notificationRepository;

  Future<bool> call() async {
    try {
      return await _notificationRepository.isPermissionGranted();
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to check notification permission',
        e,
        stackTrace,
      );
      return false;
    }
  }
}
