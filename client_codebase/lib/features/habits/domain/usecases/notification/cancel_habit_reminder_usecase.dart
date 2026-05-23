import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/usecases/notification/habit_completion_checker.dart';
import 'package:scope/features/habits/domain/usecases/notification/habit_reminder_constants.dart';
import 'package:scope_core/layers/domain/repository/notification/notification_repository.dart';
import 'package:scope_core/services/logger_service.dart';

// runs after a completion log is saved, cancels the reminder when all daily habits are done
@injectable
class CancelHabitReminderUseCase {
  CancelHabitReminderUseCase(
    this._notificationRepository,
    this._habitCompletionChecker,
  );

  final NotificationRepository _notificationRepository;
  final HabitCompletionChecker _habitCompletionChecker;

  Future<void> call() async {
    try {
      final allCompleted = await _habitCompletionChecker
          .areAllDailyHabitsCompleted(
            emptyMeansCompleted: false,
          );

      if (allCompleted) {
        await _notificationRepository.cancelNotification(
          habitReminderNotificationId,
        );
        LoggerService.logDebug(
          'All daily habits completed - cancelled reminder notification',
        );
      }
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to check/cancel habit reminder',
        e,
        stackTrace,
      );
    }
  }
}
