import 'package:injectable/injectable.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope_core/layers/domain/repository/notification/notification_repository.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class CancelQuestNotificationUseCase {
  CancelQuestNotificationUseCase(this._notificationRepository);

  final NotificationRepository _notificationRepository;

  Future<void> call(AdventureQuest quest) async {
    LoggerService.logDebug(
      'CancelQuestNotificationUseCase: cancelling notification '
      'questId=${quest.id}',
    );
    try {
      await _notificationRepository.cancelNotification(quest.id.hashCode);
    } on Exception catch (e, stackTrace) {
      // non critical, just log
      LoggerService.logError(
        'Failed to cancel quest notification',
        e,
        stackTrace,
      );
    }
  }
}
