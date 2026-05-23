import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/goals/domain/usecases/notification/retrospection_context.dart';
import 'package:scope/features/goals/domain/usecases/notification/retrospection_reminder_constants.dart';
import 'package:scope/features/goals/domain/usecases/notification/schedule_retrospection_reminder_usecase.dart';
import 'package:scope_core/layers/domain/models/settings/settings.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late ScheduleRetrospectionReminderUseCase usecase;
  late MockNotificationRepository mockNotificationRepository;
  late MockSettingsService mockSettingsService;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockNotificationRepository = MockNotificationRepository();
    mockSettingsService = MockSettingsService();
    when(() => mockSettingsService.currentSettings).thenReturn(
      Settings.defaultSettings().copyWith(retrospectionRemindersEnabled: true),
    );
    when(
      () => mockNotificationRepository.scheduleNotification(
        id: any(named: 'id'),
        title: any(named: 'title'),
        body: any(named: 'body'),
        scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
        channelId: any(named: 'channelId'),
        channelName: any(named: 'channelName'),
        payload: any(named: 'payload'),
      ),
    ).thenAnswer((_) async => const Success(null));
    usecase = ScheduleRetrospectionReminderUseCase(
      mockNotificationRepository,
      mockSettingsService,
    );
  });

  tearDown(MockableDate.resetTestNow);

  group('ScheduleRetrospectionReminderUseCase', () {
    test(
      'schedules monthly notification with correct title and body',
      () async {
        MockableDate.setTestNow(DateTime(2026, 3));

        await usecase(
          subGoalId: 'sub-goal-1',
          rootGoalId: 'root-goal-1',
          goalName: 'Learn Flutter',
          reminderMinuteOfDay: 1200,
          periodEnd: DateTime(2026, 3, 31),
          context: RetrospectionContext.month,
        );

        verify(
          () => mockNotificationRepository.scheduleNotification(
            id: retrospectionNotificationId('sub-goal-1'),
            title: 'Monthly Reflection',
            body: 'Reflect on this month of progress on "Learn Flutter".',
            scheduledTimeUtc: DateTime(2026, 3, 31, 20).toUtc(),
            channelId: retrospectionReminderChannelId,
            channelName: retrospectionReminderChannelName,
            payload: '${retrospectionReminderPayloadPrefix}sub-goal-1',
          ),
        ).called(1);
      },
    );

    test('uses week wording for week context', () async {
      MockableDate.setTestNow(DateTime(2026, 3));

      await usecase(
        subGoalId: 'week-1',
        rootGoalId: 'root-1',
        goalName: 'Build a habit',
        reminderMinuteOfDay: 1200,
        periodEnd: DateTime(2026, 3, 8),
        context: RetrospectionContext.week,
      );

      verify(
        () => mockNotificationRepository.scheduleNotification(
          id: any(named: 'id'),
          title: 'Weekly Reflection',
          body: 'Take a moment to reflect on this week toward "Build a habit".',
          scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
          channelId: any(named: 'channelId'),
          channelName: any(named: 'channelName'),
          payload: any(named: 'payload'),
        ),
      ).called(1);
    });

    test('uses goal-summary wording for rootSummary context', () async {
      MockableDate.setTestNow(DateTime(2026));

      await usecase(
        subGoalId: 'root-1',
        rootGoalId: 'root-1',
        goalName: 'Year of writing',
        reminderMinuteOfDay: 1200,
        periodEnd: DateTime(2026, 12, 31),
        context: RetrospectionContext.rootSummary,
      );

      verify(
        () => mockNotificationRepository.scheduleNotification(
          id: any(named: 'id'),
          title: 'Goal Reflection',
          body: 'Reflect on your overall progress toward "Year of writing".',
          scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
          channelId: any(named: 'channelId'),
          channelName: any(named: 'channelName'),
          payload: any(named: 'payload'),
        ),
      ).called(1);
    });

    test('skips scheduling when period end is in the past', () async {
      MockableDate.setTestNow(DateTime(2026, 4));

      await usecase(
        subGoalId: 'sub-goal-1',
        rootGoalId: 'root-goal-1',
        goalName: 'Learn Flutter',
        reminderMinuteOfDay: 1200,
        periodEnd: DateTime(2026, 3, 31),
        context: RetrospectionContext.month,
      );

      verifyNever(
        () => mockNotificationRepository.scheduleNotification(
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

    test('skips scheduling when global retrospection setting is off', () async {
      MockableDate.setTestNow(DateTime(2026, 3));
      when(() => mockSettingsService.currentSettings).thenReturn(
        Settings.defaultSettings().copyWith(
          retrospectionRemindersEnabled: false,
        ),
      );

      await usecase(
        subGoalId: 'sub-goal-1',
        rootGoalId: 'root-1',
        goalName: 'Test',
        reminderMinuteOfDay: 1200,
        periodEnd: DateTime(2026, 3, 31),
        context: RetrospectionContext.month,
      );

      verifyNever(
        () => mockNotificationRepository.scheduleNotification(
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
      MockableDate.setTestNow(DateTime(2026, 3));
      when(
        () => mockNotificationRepository.scheduleNotification(
          id: any(named: 'id'),
          title: any(named: 'title'),
          body: any(named: 'body'),
          scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
          channelId: any(named: 'channelId'),
          channelName: any(named: 'channelName'),
          payload: any(named: 'payload'),
        ),
      ).thenThrow(Exception('Notification failed'));

      await usecase(
        subGoalId: 'sub-goal-1',
        rootGoalId: 'root-goal-1',
        goalName: 'Test',
        reminderMinuteOfDay: 1200,
        periodEnd: DateTime(2026, 3, 31),
        context: RetrospectionContext.month,
      );
    });
  });
}
