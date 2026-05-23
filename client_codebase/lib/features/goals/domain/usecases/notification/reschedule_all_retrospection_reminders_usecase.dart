import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/usecases/notification/reconcile_retrospection_notifications_usecase.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class RescheduleAllRetrospectionRemindersUseCase {
  RescheduleAllRetrospectionRemindersUseCase(
    this._reconcileRetrospectionNotifications,
  );

  final ReconcileRetrospectionNotificationsUseCase
  _reconcileRetrospectionNotifications;

  Future<void> call() async {
    try {
      LoggerService.logDebug(
        'Rescheduling all retrospection reminders across goal trees',
      );
      await _reconcileRetrospectionNotifications();
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to reschedule all retrospection reminders',
        e,
        stackTrace,
      );
    }
  }
}
