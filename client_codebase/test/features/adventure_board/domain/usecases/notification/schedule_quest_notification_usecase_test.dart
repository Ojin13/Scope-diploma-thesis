import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/adventure_board/domain/usecases/notification/schedule_quest_notification_usecase.dart';
import 'package:scope_core/layers/domain/models/settings/settings.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late ScheduleQuestNotificationUseCase useCase;
  late MockNotificationRepository notificationRepository;
  late MockSettingsService settingsService;

  final testDate = DateTime.utc(2026, 2, 28);

  setUpAll(initTestEnvironment);

  setUp(() {
    MockableDate.setTestNow(testDate);
    notificationRepository = MockNotificationRepository();
    settingsService = MockSettingsService();
    when(() => settingsService.currentSettings).thenReturn(
      Settings.defaultSettings(),
    );
    useCase = ScheduleQuestNotificationUseCase(
      notificationRepository,
      settingsService,
    );
  });

  tearDown(MockableDate.resetTestNow);

  group('ScheduleQuestNotificationUseCase', () {
    test('schedules notification with correct params', () async {
      final timerEnd = testDate.add(const Duration(minutes: 15));
      final quest = AdventureQuestBuilder()
          .withId('quest-123')
          .withName('Dragon Cave')
          .withTimerEndTime(timerEnd)
          .build();

      when(
        () => notificationRepository.requestPermissions(),
      ).thenAnswer((_) async => true);

      when(
        () => notificationRepository.scheduleNotification(
          id: any(named: 'id'),
          title: any(named: 'title'),
          body: any(named: 'body'),
          scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
          channelId: any(named: 'channelId'),
          channelName: any(named: 'channelName'),
          payload: any(named: 'payload'),
          isTimeSensitive: any(named: 'isTimeSensitive'),
        ),
      ).thenAnswer((_) async => const Success(null));

      await useCase(quest);

      verify(
        () => notificationRepository.scheduleNotification(
          id: 'quest-123'.hashCode,
          title: 'Quest Ready!',
          body: 'Dragon Cave - ready to fight!',
          scheduledTimeUtc: timerEnd,
          channelId: questTimerChannelId,
          channelName: questTimerChannelName,
          payload: questReadyNotificationPayload,
          isTimeSensitive: true,
        ),
      ).called(1);
    });

    test('calls scheduleNotification with correct channel', () async {
      final timerEnd = testDate.add(const Duration(minutes: 15));
      final quest = AdventureQuestBuilder()
          .withName('Forest Quest')
          .withTimerEndTime(timerEnd)
          .build();

      when(
        () => notificationRepository.scheduleNotification(
          id: any(named: 'id'),
          title: any(named: 'title'),
          body: any(named: 'body'),
          scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
          channelId: any(named: 'channelId'),
          channelName: any(named: 'channelName'),
          payload: any(named: 'payload'),
          isTimeSensitive: any(named: 'isTimeSensitive'),
        ),
      ).thenAnswer((_) async => const Success(null));

      await useCase(quest);

      verify(
        () => notificationRepository.scheduleNotification(
          id: any(named: 'id'),
          title: 'Quest Ready!',
          body: 'Forest Quest - ready to fight!',
          scheduledTimeUtc: timerEnd,
          channelId: questTimerChannelId,
          channelName: questTimerChannelName,
          payload: questReadyNotificationPayload,
          isTimeSensitive: true,
        ),
      ).called(1);
    });

    test('skips scheduling when timerEndTime is null', () async {
      final quest = AdventureQuestBuilder().build();

      await useCase(quest);

      verifyNever(() => notificationRepository.requestPermissions());
      verifyNever(
        () => notificationRepository.scheduleNotification(
          id: any(named: 'id'),
          title: any(named: 'title'),
          body: any(named: 'body'),
          scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
          channelId: any(named: 'channelId'),
          channelName: any(named: 'channelName'),
          payload: any(named: 'payload'),
        ),
      );
    });

    test('skips scheduling when timerEndTime is in the past', () async {
      final pastTime = testDate.subtract(const Duration(minutes: 5));
      final quest = AdventureQuestBuilder().withTimerEndTime(pastTime).build();

      await useCase(quest);

      verifyNever(() => notificationRepository.requestPermissions());
      verifyNever(
        () => notificationRepository.scheduleNotification(
          id: any(named: 'id'),
          title: any(named: 'title'),
          body: any(named: 'body'),
          scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
          channelId: any(named: 'channelId'),
          channelName: any(named: 'channelName'),
          payload: any(named: 'payload'),
        ),
      );
    });

    test('does not throw when scheduling fails', () async {
      final timerEnd = testDate.add(const Duration(minutes: 15));
      final quest = AdventureQuestBuilder().withTimerEndTime(timerEnd).build();

      when(
        () => notificationRepository.scheduleNotification(
          id: any(named: 'id'),
          title: any(named: 'title'),
          body: any(named: 'body'),
          scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
          channelId: any(named: 'channelId'),
          channelName: any(named: 'channelName'),
          payload: any(named: 'payload'),
          isTimeSensitive: any(named: 'isTimeSensitive'),
        ),
      ).thenThrow(Exception('scheduling error'));

      await useCase(quest);
    });
  });
}
