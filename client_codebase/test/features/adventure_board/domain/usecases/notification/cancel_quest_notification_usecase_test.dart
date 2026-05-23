import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/adventure_board/domain/usecases/notification/cancel_quest_notification_usecase.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late CancelQuestNotificationUseCase useCase;
  late MockNotificationRepository notificationRepository;

  setUpAll(initTestEnvironment);

  setUp(() {
    notificationRepository = MockNotificationRepository();
    useCase = CancelQuestNotificationUseCase(notificationRepository);
  });

  group('CancelQuestNotificationUseCase', () {
    test('does not throw when cancellation fails', () async {
      final quest = AdventureQuestBuilder().build();

      when(
        () => notificationRepository.cancelNotification(any()),
      ).thenThrow(Exception('cancel error'));

      await useCase(quest);
    });
  });
}
