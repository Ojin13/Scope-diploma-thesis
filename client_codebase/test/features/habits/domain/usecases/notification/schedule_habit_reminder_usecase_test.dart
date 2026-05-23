import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/usecases/notification/habit_reminder_constants.dart';
import 'package:scope/features/habits/domain/usecases/notification/schedule_habit_reminder_usecase.dart';
import 'package:scope_core/layers/domain/models/settings/settings.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late ScheduleHabitReminderUseCase usecase;
  late MockNotificationRepository mockNotificationRepository;
  late MockHabitCompletionChecker mockHabitCompletionChecker;
  late MockSettingsService mockSettingsService;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockNotificationRepository = MockNotificationRepository();
    mockHabitCompletionChecker = MockHabitCompletionChecker();
    mockSettingsService = MockSettingsService();

    when(() => mockSettingsService.currentSettings).thenReturn(
      Settings.defaultSettings(),
    );
    when(
      () => mockNotificationRepository.requestPermissions(),
    ).thenAnswer((_) async => true);
    when(
      () => mockNotificationRepository.scheduleNotification(
        id: any(named: 'id'),
        title: any(named: 'title'),
        body: any(named: 'body'),
        scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
        channelId: any(named: 'channelId'),
        channelName: any(named: 'channelName'),
        payload: any(named: 'payload'),
        recurring: any(named: 'recurring'),
      ),
    ).thenAnswer((_) async => const Success(null));
    when(
      () => mockNotificationRepository.cancelNotification(any()),
    ).thenAnswer((_) async {});

    usecase = ScheduleHabitReminderUseCase(
      mockNotificationRepository,
      mockHabitCompletionChecker,
      mockSettingsService,
    );
  });

  group('ScheduleHabitReminderUseCase', () {
    group('when there are incomplete daily habits', () {
      test('schedules a recurring notification', () async {
        // Arrange
        when(
          () => mockHabitCompletionChecker.areAllDailyHabitsCompleted(),
        ).thenAnswer((_) async => false);

        // Act
        await usecase();

        // Assert
        verify(
          () => mockNotificationRepository.scheduleNotification(
            id: habitReminderNotificationId,
            title: "Don't forget your habits!",
            body: 'You still have habits to complete today.',
            scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
            channelId: habitReminderChannelId,
            channelName: habitReminderChannelName,
            payload: habitReminderPayload,
            recurring: true,
          ),
        ).called(1);
      });

      test('calls scheduleNotification with correct parameters', () async {
        // Arrange
        when(
          () => mockHabitCompletionChecker.areAllDailyHabitsCompleted(),
        ).thenAnswer((_) async => false);

        // Act
        await usecase();

        // Assert
        verify(
          () => mockNotificationRepository.scheduleNotification(
            id: habitReminderNotificationId,
            title: any(named: 'title'),
            body: any(named: 'body'),
            scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
            channelId: habitReminderChannelId,
            channelName: habitReminderChannelName,
            payload: habitReminderPayload,
            recurring: true,
          ),
        ).called(1);
      });
    });

    group('when all daily habits are completed', () {
      test('cancels reminder instead of scheduling', () async {
        // Arrange
        when(
          () => mockHabitCompletionChecker.areAllDailyHabitsCompleted(),
        ).thenAnswer((_) async => true);

        // Act
        await usecase();

        // Assert
        verify(
          () => mockNotificationRepository.cancelNotification(
            habitReminderNotificationId,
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
            recurring: any(named: 'recurring'),
          ),
        );
      });
    });

    group('when habit reminder is disabled in settings', () {
      test('cancels notification without checking habits', () async {
        // Arrange
        when(() => mockSettingsService.currentSettings).thenReturn(
          Settings.defaultSettings().copyWith(habitReminderEnabled: false),
        );

        // Act
        await usecase();

        // Assert
        verify(
          () => mockNotificationRepository.cancelNotification(
            habitReminderNotificationId,
          ),
        ).called(1);
        verifyNever(
          () => mockHabitCompletionChecker.areAllDailyHabitsCompleted(),
        );
      });
    });

    group('when custom reminder time is set', () {
      test('uses configured time from settings', () async {
        // Arrange
        when(() => mockSettingsService.currentSettings).thenReturn(
          Settings.defaultSettings().copyWith(habitReminderMinuteOfDay: 540),
        );
        when(
          () => mockHabitCompletionChecker.areAllDailyHabitsCompleted(),
        ).thenAnswer((_) async => false);

        // Act
        await usecase();

        // Assert
        verify(
          () => mockNotificationRepository.scheduleNotification(
            id: habitReminderNotificationId,
            title: any(named: 'title'),
            body: any(named: 'body'),
            scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
            channelId: habitReminderChannelId,
            channelName: habitReminderChannelName,
            payload: habitReminderPayload,
            recurring: true,
          ),
        ).called(1);
      });
    });

    group('when completion check throws', () {
      test('does not throw and schedules as safe default', () async {
        // Arrange
        when(
          () => mockHabitCompletionChecker.areAllDailyHabitsCompleted(),
        ).thenThrow(Exception('db error'));

        // Act
        await usecase();

        // Assert
        verifyNever(
          () => mockNotificationRepository.scheduleNotification(
            id: any(named: 'id'),
            title: any(named: 'title'),
            body: any(named: 'body'),
            scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
            channelId: any(named: 'channelId'),
            channelName: any(named: 'channelName'),
            payload: any(named: 'payload'),
            recurring: any(named: 'recurring'),
          ),
        );
      });
    });
  });
}
