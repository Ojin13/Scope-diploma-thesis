import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/usecases/notification/habit_reminder_constants.dart';
import 'package:scope/features/habits/domain/usecases/notification/reconcile_habit_notifications_usecase.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/domain/models/settings/settings.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late ReconcileHabitNotificationsUseCase usecase;
  late MockHabitCompletionChecker mockChecker;
  late MockNotificationRepository mockNotificationRepository;
  late MockSettingsService mockSettingsService;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockChecker = MockHabitCompletionChecker();
    mockNotificationRepository = MockNotificationRepository();
    mockSettingsService = MockSettingsService();

    when(
      () => mockNotificationRepository.cancelNotification(any()),
    ).thenAnswer((_) async {});
    when(
      () => mockNotificationRepository.cancelNotificationsByPayloadPrefix(
        any(),
      ),
    ).thenAnswer((_) async {});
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
    when(() => mockSettingsService.currentSettings).thenReturn(
      Settings.defaultSettings().copyWith(habitReminderEnabled: false),
    );

    usecase = ReconcileHabitNotificationsUseCase(
      mockChecker,
      mockNotificationRepository,
      mockSettingsService,
    );
  });

  tearDown(MockableDate.resetTestNow);

  Habit buildHabit({
    required String id,
    required String name,
    required int reminderMinuteOfDay,
  }) {
    return HabitBuilder()
        .withId(id)
        .withName(name)
        .withReminderMinuteOfDay(reminderMinuteOfDay)
        .withIntervals([
          HabitIntervalBuilder()
              .withGoalIntervalType(GoalIntervalType.perDay)
              .build(),
        ])
        .build();
  }

  group('ReconcileHabitNotificationsUseCase', () {
    test('does nothing when no habits exist', () async {
      MockableDate.setTestNow(DateTime(2026, 4, 10, 7));
      when(
        () => mockChecker.getHydratedHabitsSnapshot(),
      ).thenAnswer((_) async => []);

      await usecase();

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

    test(
      'schedules individual notification for single habit at a time slot',
      () async {
        MockableDate.setTestNow(DateTime(2026, 4, 10, 7));

        when(() => mockChecker.getHydratedHabitsSnapshot()).thenAnswer(
          (_) async => [
            buildHabit(
              id: 'habit-1',
              name: 'Morning Exercise',
              reminderMinuteOfDay: 480, // 8:00 AM
            ),
          ],
        );

        await usecase();

        verify(
          () => mockNotificationRepository.scheduleNotification(
            id: perHabitNotificationId('habit-1'),
            title: 'Habit Reminder',
            body: "Don't forget: Morning Exercise",
            scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
            channelId: perHabitReminderChannelId,
            channelName: perHabitReminderChannelName,
            payload: '${perHabitReminderPayloadPrefix}habit-1',
          ),
        ).called(1);
      },
    );

    test('consolidates when two habits share the same time', () async {
      MockableDate.setTestNow(DateTime(2026, 4, 10, 7));

      when(() => mockChecker.getHydratedHabitsSnapshot()).thenAnswer(
        (_) async => [
          buildHabit(
            id: 'habit-a',
            name: 'Exercise',
            reminderMinuteOfDay: 480,
          ),
          buildHabit(
            id: 'habit-b',
            name: 'Meditate',
            reminderMinuteOfDay: 480,
          ),
        ],
      );

      await usecase();

      verify(
        () => mockNotificationRepository.cancelNotification(
          perHabitNotificationId('habit-a'),
        ),
      ).called(1);
      verify(
        () => mockNotificationRepository.cancelNotification(
          perHabitNotificationId('habit-b'),
        ),
      ).called(1);

      verify(
        () => mockNotificationRepository.scheduleNotification(
          id: consolidatedHabitNotificationId(480),
          title: 'Habit Reminders',
          body: 'You have 2 habits to complete.',
          scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
          channelId: perHabitReminderChannelId,
          channelName: perHabitReminderChannelName,
          payload: perHabitConsolidatedPayload,
        ),
      ).called(1);
    });

    test('keeps individual when habits have different times', () async {
      MockableDate.setTestNow(DateTime(2026, 4, 10, 7));

      when(() => mockChecker.getHydratedHabitsSnapshot()).thenAnswer(
        (_) async => [
          buildHabit(
            id: 'habit-a',
            name: 'Exercise',
            reminderMinuteOfDay: 480, // 8:00 AM
          ),
          buildHabit(
            id: 'habit-b',
            name: 'Meditate',
            reminderMinuteOfDay: 540, // 9:00 AM
          ),
        ],
      );

      await usecase();

      verify(
        () => mockNotificationRepository.scheduleNotification(
          id: perHabitNotificationId('habit-a'),
          title: 'Habit Reminder',
          body: "Don't forget: Exercise",
          scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
          channelId: perHabitReminderChannelId,
          channelName: perHabitReminderChannelName,
          payload: '${perHabitReminderPayloadPrefix}habit-a',
        ),
      ).called(1);
      verify(
        () => mockNotificationRepository.scheduleNotification(
          id: perHabitNotificationId('habit-b'),
          title: 'Habit Reminder',
          body: "Don't forget: Meditate",
          scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
          channelId: perHabitReminderChannelId,
          channelName: perHabitReminderChannelName,
          payload: '${perHabitReminderPayloadPrefix}habit-b',
        ),
      ).called(1);

      verifyNever(
        () => mockNotificationRepository.scheduleNotification(
          id: any(named: 'id'),
          title: any(named: 'title'),
          body: any(named: 'body'),
          scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
          channelId: any(named: 'channelId'),
          channelName: any(named: 'channelName'),
          payload: perHabitConsolidatedPayload,
        ),
      );
    });

    test('daily reminder suppresses per-habit group at same time', () async {
      MockableDate.setTestNow(DateTime(2026, 4, 10, 7));

      when(() => mockSettingsService.currentSettings).thenReturn(
        Settings.defaultSettings().copyWith(
          habitReminderEnabled: true,
          habitReminderMinuteOfDay: 480,
        ),
      );

      when(() => mockChecker.getHydratedHabitsSnapshot()).thenAnswer(
        (_) async => [
          buildHabit(
            id: 'habit-a',
            name: 'Exercise',
            reminderMinuteOfDay: 480,
          ),
          buildHabit(
            id: 'habit-b',
            name: 'Meditate',
            reminderMinuteOfDay: 480,
          ),
        ],
      );

      await usecase();

      verify(
        () => mockNotificationRepository.cancelNotification(
          perHabitNotificationId('habit-a'),
        ),
      ).called(1);
      verify(
        () => mockNotificationRepository.cancelNotification(
          perHabitNotificationId('habit-b'),
        ),
      ).called(1);

      verify(
        () => mockNotificationRepository.cancelNotification(
          consolidatedHabitNotificationId(480),
        ),
      ).called(1);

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

    test(
      'daily reminder suppresses only matching time slot, not others',
      () async {
        MockableDate.setTestNow(DateTime(2026, 4, 10, 7));

        when(() => mockSettingsService.currentSettings).thenReturn(
          Settings.defaultSettings().copyWith(
            habitReminderEnabled: true,
            habitReminderMinuteOfDay: 1200,
          ),
        );

        when(() => mockChecker.getHydratedHabitsSnapshot()).thenAnswer(
          (_) async => [
            buildHabit(
              id: 'habit-morning',
              name: 'Exercise',
              reminderMinuteOfDay: 480,
            ),
            // suppressed by daily reminder at the same minute
            buildHabit(
              id: 'habit-evening',
              name: 'Journal',
              reminderMinuteOfDay: 1200,
            ),
          ],
        );

        await usecase();

        verify(
          () => mockNotificationRepository.scheduleNotification(
            id: perHabitNotificationId('habit-morning'),
            title: 'Habit Reminder',
            body: "Don't forget: Exercise",
            scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
            channelId: perHabitReminderChannelId,
            channelName: perHabitReminderChannelName,
            payload: '${perHabitReminderPayloadPrefix}habit-morning',
          ),
        ).called(1);

        verify(
          () => mockNotificationRepository.cancelNotification(
            perHabitNotificationId('habit-evening'),
          ),
        ).called(1);
      },
    );

    test('skips habits with reminder time already passed today', () async {
      MockableDate.setTestNow(DateTime(2026, 4, 10, 12)); // noon

      when(() => mockChecker.getHydratedHabitsSnapshot()).thenAnswer(
        (_) async => [
          buildHabit(
            id: 'habit-past',
            name: 'Morning Run',
            reminderMinuteOfDay: 480, // 8:00 AM - already passed
          ),
        ],
      );

      await usecase();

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
  });
}
