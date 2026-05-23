import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/notification/notification_repository.dart';
import 'package:scope_core/services/logger_service.dart';

// iOS always true. Android combines SCHEDULE_EXACT_ALARM and USE_EXACT_ALARM,
// false means inexact delivery with up to 15 min jitter
@injectable
class CheckExactAlarmPermissionUseCase {
  CheckExactAlarmPermissionUseCase(this._notificationRepository);

  final NotificationRepository _notificationRepository;

  Future<bool> call() async {
    try {
      return await _notificationRepository.canScheduleExactAlarms();
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to check exact alarm permission',
        e,
        stackTrace,
      );
      return true;
    }
  }
}
