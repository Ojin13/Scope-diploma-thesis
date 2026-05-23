import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/goal_guided_journal_status.dart';
import 'package:scope/features/goals/domain/usecases/notification/reconcile_retrospection_notifications_usecase.dart';
import 'package:scope/features/goals/domain/usecases/notification/retrospection_context.dart';
import 'package:scope/features/goals/domain/usecases/notification/retrospection_reminder_constants.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/settings/settings.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late ReconcileRetrospectionNotificationsUseCase usecase;
  late MockGoalRepository mockGoalRepository;
  late MockNotificationRepository mockNotificationRepository;
  late MockScheduleRetrospectionReminderUseCase mockScheduleReminder;
  late MockSettingsService mockSettingsService;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockGoalRepository = MockGoalRepository();
    mockNotificationRepository = MockNotificationRepository();
    mockScheduleReminder = MockScheduleRetrospectionReminderUseCase();
    mockSettingsService = MockSettingsService();

    when(() => mockSettingsService.currentSettings).thenReturn(
      Settings.defaultSettings().copyWith(retrospectionRemindersEnabled: true),
    );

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
    when(
      () => mockScheduleReminder(
        subGoalId: any(named: 'subGoalId'),
        rootGoalId: any(named: 'rootGoalId'),
        goalName: any(named: 'goalName'),
        reminderMinuteOfDay: any(named: 'reminderMinuteOfDay'),
        periodEnd: any(named: 'periodEnd'),
        context: any(named: 'context'),
      ),
    ).thenAnswer((_) async {});

    usecase = ReconcileRetrospectionNotificationsUseCase(
      mockGoalRepository,
      mockNotificationRepository,
      mockScheduleReminder,
      mockSettingsService,
    );
  });

  tearDown(MockableDate.resetTestNow);

  void stubRoots(List<Goal> roots) {
    when(
      () => mockGoalRepository.getHydratedStream(),
    ).thenReturn(Success(Stream.value(roots)));
  }

  group('ReconcileRetrospectionNotificationsUseCase', () {
    test(
      'cancels all and skips scheduling when global toggle is off',
      () async {
        when(() => mockSettingsService.currentSettings).thenReturn(
          Settings.defaultSettings().copyWith(
            retrospectionRemindersEnabled: false,
          ),
        );
        await usecase();

        verify(
          () => mockNotificationRepository.cancelNotificationsByPayloadPrefix(
            any(),
          ),
        ).called(4);

        verifyNever(
          () => mockScheduleReminder(
            subGoalId: any(named: 'subGoalId'),
            rootGoalId: any(named: 'rootGoalId'),
            goalName: any(named: 'goalName'),
            reminderMinuteOfDay: any(named: 'reminderMinuteOfDay'),
            periodEnd: any(named: 'periodEnd'),
            context: any(named: 'context'),
          ),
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
      },
    );

    test('does nothing when no goals exist', () async {
      stubRoots([]);

      await usecase();

      verifyNever(
        () => mockScheduleReminder(
          subGoalId: any(named: 'subGoalId'),
          rootGoalId: any(named: 'rootGoalId'),
          goalName: any(named: 'goalName'),
          reminderMinuteOfDay: any(named: 'reminderMinuteOfDay'),
          periodEnd: any(named: 'periodEnd'),
          context: any(named: 'context'),
        ),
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

    test(
      'schedules individual notification for single goal in a slot',
      () async {
        MockableDate.setTestNow(DateTime(2026, 3));

        final weekSub = GoalBuilder()
            .withId('week-1')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.week)
                  .withTimeValue(DateTime(2026, 3, 9))
                  .build(),
            )
            .withDeadline(DateTime(2026, 3, 15))
            .build();

        final root = GoalBuilder()
            .withId('root-a')
            .withName('Goal A')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.month)
                  .withTimeValue(DateTime(2026, 3))
                  .build(),
            )
            .withDeadline(DateTime(2026, 3, 31))
            .withWeeklyRetrospectionEnabled(enabled: true)
            .withReflectionReminderMinuteOfDay(1200)
            .withSubGoals([weekSub])
            .build();

        stubRoots([root]);

        await usecase();

        verify(
          () => mockScheduleReminder(
            subGoalId: 'week-1',
            rootGoalId: 'root-a',
            goalName: 'Goal A',
            reminderMinuteOfDay: 1200,
            periodEnd: DateTime(2026, 3, 15),
            context: RetrospectionContext.week,
          ),
        ).called(1);
      },
    );

    test(
      'consolidates when two goals from different trees share same date and time',
      () async {
        MockableDate.setTestNow(DateTime(2026, 3));

        final weekSubA = GoalBuilder()
            .withId('week-a')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.week)
                  .withTimeValue(DateTime(2026, 3, 9))
                  .build(),
            )
            .withDeadline(DateTime(2026, 3, 15))
            .build();

        final rootA = GoalBuilder()
            .withId('root-a')
            .withName('Goal A')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.month)
                  .withTimeValue(DateTime(2026, 3))
                  .build(),
            )
            .withDeadline(DateTime(2026, 3, 31))
            .withWeeklyRetrospectionEnabled(enabled: true)
            .withReflectionReminderMinuteOfDay(1200)
            .withSubGoals([weekSubA])
            .build();

        final weekSubB = GoalBuilder()
            .withId('week-b')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.week)
                  .withTimeValue(DateTime(2026, 3, 9))
                  .build(),
            )
            .withDeadline(DateTime(2026, 3, 15))
            .build();

        final rootB = GoalBuilder()
            .withId('root-b')
            .withName('Goal B')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.month)
                  .withTimeValue(DateTime(2026, 3))
                  .build(),
            )
            .withDeadline(DateTime(2026, 3, 31))
            .withWeeklyRetrospectionEnabled(enabled: true)
            .withReflectionReminderMinuteOfDay(1200)
            .withSubGoals([weekSubB])
            .build();

        stubRoots([rootA, rootB]);

        await usecase();

        final consolidatedId = consolidatedRetrospectionNotificationId(
          DateTime(2026, 3, 15),
          1200,
        );
        verify(
          () => mockNotificationRepository.scheduleNotification(
            id: consolidatedId,
            title: 'Weekly Reflections',
            body:
                'Multiple weekly reflections are due. '
                'Take a moment to review your progress.',
            scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
            channelId: retrospectionReminderChannelId,
            channelName: retrospectionReminderChannelName,
            payload: retrospectionConsolidatedPayload,
          ),
        ).called(1);

        verifyNever(
          () => mockScheduleReminder(
            subGoalId: 'week-a',
            rootGoalId: any(named: 'rootGoalId'),
            goalName: any(named: 'goalName'),
            reminderMinuteOfDay: any(named: 'reminderMinuteOfDay'),
            periodEnd: any(named: 'periodEnd'),
            context: any(named: 'context'),
          ),
        );
      },
    );

    test(
      'keeps individual notifications when goals have different times',
      () async {
        MockableDate.setTestNow(DateTime(2026, 3));

        final weekSubA = GoalBuilder()
            .withId('week-a')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.week)
                  .withTimeValue(DateTime(2026, 3, 9))
                  .build(),
            )
            .withDeadline(DateTime(2026, 3, 15))
            .build();

        final rootA = GoalBuilder()
            .withId('root-a')
            .withName('Goal A')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.month)
                  .withTimeValue(DateTime(2026, 3))
                  .build(),
            )
            .withDeadline(DateTime(2026, 3, 31))
            .withWeeklyRetrospectionEnabled(enabled: true)
            .withReflectionReminderMinuteOfDay(1200)
            .withSubGoals([weekSubA])
            .build();

        final weekSubB = GoalBuilder()
            .withId('week-b')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.week)
                  .withTimeValue(DateTime(2026, 3, 9))
                  .build(),
            )
            .withDeadline(DateTime(2026, 3, 15))
            .build();

        final rootB = GoalBuilder()
            .withId('root-b')
            .withName('Goal B')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.month)
                  .withTimeValue(DateTime(2026, 3))
                  .build(),
            )
            .withDeadline(DateTime(2026, 3, 31))
            .withWeeklyRetrospectionEnabled(enabled: true)
            .withReflectionReminderMinuteOfDay(1260)
            .withSubGoals([weekSubB])
            .build();

        stubRoots([rootA, rootB]);

        await usecase();

        verify(
          () => mockScheduleReminder(
            subGoalId: 'week-a',
            rootGoalId: 'root-a',
            goalName: 'Goal A',
            reminderMinuteOfDay: 1200,
            periodEnd: DateTime(2026, 3, 15),
            context: RetrospectionContext.week,
          ),
        ).called(1);
        verify(
          () => mockScheduleReminder(
            subGoalId: 'week-b',
            rootGoalId: 'root-b',
            goalName: 'Goal B',
            reminderMinuteOfDay: 1260,
            periodEnd: DateTime(2026, 3, 15),
            context: RetrospectionContext.week,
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
            payload: retrospectionConsolidatedPayload,
          ),
        );
      },
    );

    test(
      'consolidates weekly and monthly notifications on same day and time',
      () async {
        MockableDate.setTestNow(DateTime(2026, 3));

        final weekSub = GoalBuilder()
            .withId('week-a')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.week)
                  .withTimeValue(DateTime(2026, 3, 30))
                  .build(),
            )
            .withDeadline(DateTime(2026, 3, 31))
            .build();

        final rootA = GoalBuilder()
            .withId('root-a')
            .withName('Goal A')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.month)
                  .withTimeValue(DateTime(2026, 3))
                  .build(),
            )
            .withDeadline(DateTime(2026, 3, 31))
            .withWeeklyRetrospectionEnabled(enabled: true)
            .withReflectionReminderMinuteOfDay(1200)
            .withSubGoals([weekSub])
            .build();

        final monthSub = GoalBuilder()
            .withId('month-b')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.month)
                  .withTimeValue(DateTime(2026, 3))
                  .build(),
            )
            .withDeadline(DateTime(2026, 3, 31))
            .build();

        final rootB = GoalBuilder()
            .withId('root-b')
            .withName('Goal B')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.month)
                  .withTimeValue(DateTime(2026, 3))
                  .build(),
            )
            .withDeadline(DateTime(2026, 4, 30))
            .withMonthlyRetrospectionEnabled(enabled: true)
            .withReflectionReminderMinuteOfDay(1200)
            .withSubGoals([monthSub])
            .build();

        stubRoots([rootA, rootB]);

        await usecase();

        final consolidatedId = consolidatedRetrospectionNotificationId(
          DateTime(2026, 3, 31),
          1200,
        );
        verify(
          () => mockNotificationRepository.scheduleNotification(
            id: consolidatedId,
            title: 'Time to Reflect',
            body:
                'Multiple goal reflections are due. '
                'Take a moment to review your progress.',
            scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
            channelId: retrospectionReminderChannelId,
            channelName: retrospectionReminderChannelName,
            payload: retrospectionConsolidatedPayload,
          ),
        ).called(1);
      },
    );

    test('skips goals with both toggles disabled', () async {
      MockableDate.setTestNow(DateTime(2026, 3));

      final weekSub = GoalBuilder()
          .withId('week-1')
          .withTimePeriod(
            TimePeriodBuilder()
                .withType(TimePeriodType.week)
                .withTimeValue(DateTime(2026, 3, 9))
                .build(),
          )
          .withDeadline(DateTime(2026, 3, 15))
          .build();

      final root = GoalBuilder()
          .withId('root-off')
          .withTimePeriod(
            TimePeriodBuilder()
                .withType(TimePeriodType.month)
                .withTimeValue(DateTime(2026, 3))
                .build(),
          )
          .withDeadline(DateTime(2026, 3, 31))
          .withWeeklyRetrospectionEnabled(enabled: false)
          .withMonthlyRetrospectionEnabled(enabled: false)
          .withReflectionReminderMinuteOfDay(1200)
          .withSubGoals([weekSub])
          .build();

      stubRoots([root]);

      await usecase();

      verifyNever(
        () => mockScheduleReminder(
          subGoalId: any(named: 'subGoalId'),
          rootGoalId: any(named: 'rootGoalId'),
          goalName: any(named: 'goalName'),
          reminderMinuteOfDay: any(named: 'reminderMinuteOfDay'),
          periodEnd: any(named: 'periodEnd'),
          context: any(named: 'context'),
        ),
      );
    });

    test('skips completed and deleted sub-goals', () async {
      MockableDate.setTestNow(DateTime(2026, 3));

      final completedSub = GoalBuilder()
          .withId('completed')
          .withTimePeriod(
            TimePeriodBuilder()
                .withType(TimePeriodType.week)
                .withTimeValue(DateTime(2026, 3, 9))
                .build(),
          )
          .withDeadline(DateTime(2026, 3, 15))
          .withIsCompleted(isCompleted: true)
          .build();

      final deletedSub = GoalBuilder()
          .withId('deleted')
          .withTimePeriod(
            TimePeriodBuilder()
                .withType(TimePeriodType.week)
                .withTimeValue(DateTime(2026, 3, 16))
                .build(),
          )
          .withDeadline(DateTime(2026, 3, 22))
          .deleted()
          .build();

      final root = GoalBuilder()
          .withId('root')
          .withTimePeriod(
            TimePeriodBuilder()
                .withType(TimePeriodType.month)
                .withTimeValue(DateTime(2026, 3))
                .build(),
          )
          .withDeadline(DateTime(2026, 3, 31))
          .withWeeklyRetrospectionEnabled(enabled: true)
          .withReflectionReminderMinuteOfDay(1200)
          .withSubGoals([completedSub, deletedSub])
          .build();

      stubRoots([root]);

      await usecase();

      verifyNever(
        () => mockScheduleReminder(
          subGoalId: 'completed',
          rootGoalId: any(named: 'rootGoalId'),
          goalName: any(named: 'goalName'),
          reminderMinuteOfDay: any(named: 'reminderMinuteOfDay'),
          periodEnd: any(named: 'periodEnd'),
          context: any(named: 'context'),
        ),
      );
      verifyNever(
        () => mockScheduleReminder(
          subGoalId: 'deleted',
          rootGoalId: any(named: 'rootGoalId'),
          goalName: any(named: 'goalName'),
          reminderMinuteOfDay: any(named: 'reminderMinuteOfDay'),
          periodEnd: any(named: 'periodEnd'),
          context: any(named: 'context'),
        ),
      );
    });

    test(
      'root summary dedup: skips root when descendant covers deadline',
      () async {
        MockableDate.setTestNow(DateTime(2026, 3));

        final month3 = GoalBuilder()
            .withId('month-3')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.month)
                  .withTimeValue(DateTime(2026, 5))
                  .build(),
            )
            .withDeadline(DateTime(2026, 5, 31))
            .build();

        final root = GoalBuilder()
            .withId('root')
            .withName('3 Month Goal')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.month)
                  .withTimeValue(DateTime(2026, 3))
                  .build(),
            )
            .withDeadline(DateTime(2026, 5, 31))
            .withMonthlyRetrospectionEnabled(enabled: true)
            .withReflectionReminderMinuteOfDay(1200)
            .withSubGoals([month3])
            .build();

        stubRoots([root]);

        await usecase();

        verify(
          () => mockScheduleReminder(
            subGoalId: 'month-3',
            rootGoalId: 'root',
            goalName: '3 Month Goal',
            reminderMinuteOfDay: 1200,
            periodEnd: DateTime(2026, 5, 31),
            context: RetrospectionContext.month,
          ),
        ).called(1);

        verifyNever(
          () => mockScheduleReminder(
            subGoalId: 'root',
            rootGoalId: any(named: 'rootGoalId'),
            goalName: any(named: 'goalName'),
            reminderMinuteOfDay: any(named: 'reminderMinuteOfDay'),
            periodEnd: any(named: 'periodEnd'),
            context: RetrospectionContext.rootSummary,
          ),
        );
      },
    );

    test(
      'consolidates three goals from different trees at same date and time',
      () async {
        MockableDate.setTestNow(DateTime(2026, 3));

        final deadline = DateTime(2026, 3, 15);

        Goal buildWeekGoal(String id, String name) {
          final weekSub = GoalBuilder()
              .withId('$id-week')
              .withTimePeriod(
                TimePeriodBuilder()
                    .withType(TimePeriodType.week)
                    .withTimeValue(DateTime(2026, 3, 9))
                    .build(),
              )
              .withDeadline(deadline)
              .build();

          return GoalBuilder()
              .withId(id)
              .withName(name)
              .withTimePeriod(
                TimePeriodBuilder()
                    .withType(TimePeriodType.month)
                    .withTimeValue(DateTime(2026, 3))
                    .build(),
              )
              .withDeadline(DateTime(2026, 3, 31))
              .withWeeklyRetrospectionEnabled(enabled: true)
              .withReflectionReminderMinuteOfDay(1200)
              .withSubGoals([weekSub])
              .build();
        }

        stubRoots([
          buildWeekGoal('root-a', 'Goal A'),
          buildWeekGoal('root-b', 'Goal B'),
          buildWeekGoal('root-c', 'Goal C'),
        ]);

        await usecase();

        verify(
          () => mockNotificationRepository.scheduleNotification(
            id: consolidatedRetrospectionNotificationId(deadline, 1200),
            title: 'Weekly Reflections',
            body: any(named: 'body'),
            scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
            channelId: retrospectionReminderChannelId,
            channelName: retrospectionReminderChannelName,
            payload: retrospectionConsolidatedPayload,
          ),
        ).called(1);
      },
    );

    test(
      'schedules individual premade journal notification with journal name',
      () async {
        MockableDate.setTestNow(DateTime(2026, 3));

        const journal = GoalGuidedJournalStatus(
          guidedJournalQuestionSetId: 'qs-1',
          questionSetName: 'Cardio Focus Reflection',
          isRequired: true,
          isCompleted: false,
        );

        final weekSub = GoalBuilder()
            .withId('premade-week')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.week)
                  .withTimeValue(DateTime(2026, 3, 9))
                  .build(),
            )
            .withDeadline(DateTime(2026, 3, 15))
            .withConnectedGuidedJournals([journal])
            .build();

        final root = GoalBuilder()
            .withId('premade-root')
            .withName('Fitness Goal')
            .withPremadeGoalId('template-1')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.month)
                  .withTimeValue(DateTime(2026, 3))
                  .build(),
            )
            .withDeadline(DateTime(2026, 3, 31))
            .withWeeklyRetrospectionEnabled(enabled: true)
            .withReflectionReminderMinuteOfDay(1200)
            .withSubGoals([weekSub])
            .build();

        stubRoots([root]);

        await usecase();

        verify(
          () => mockNotificationRepository.scheduleNotification(
            id: premadeJournalNotificationId('premade-week'),
            title: 'Guided Journal Reminder',
            body: 'Time to write your Cardio Focus Reflection.',
            scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
            channelId: retrospectionReminderChannelId,
            channelName: retrospectionReminderChannelName,
            payload: '${premadeJournalReminderPayloadPrefix}premade-week',
          ),
        ).called(1);

        verifyNever(
          () => mockScheduleReminder(
            subGoalId: any(named: 'subGoalId'),
            rootGoalId: any(named: 'rootGoalId'),
            goalName: any(named: 'goalName'),
            reminderMinuteOfDay: any(named: 'reminderMinuteOfDay'),
            periodEnd: any(named: 'periodEnd'),
            context: any(named: 'context'),
          ),
        );
      },
    );

    test(
      'consolidates premade journal notifications at same date and time',
      () async {
        MockableDate.setTestNow(DateTime(2026, 3));

        final deadline = DateTime(2026, 3, 15);

        GoalGuidedJournalStatus buildJournal(String name) =>
            GoalGuidedJournalStatus(
              guidedJournalQuestionSetId: 'qs-$name',
              questionSetName: name,
              isRequired: true,
              isCompleted: false,
            );

        Goal buildPremadeRoot(String id, String journalName) {
          final weekSub = GoalBuilder()
              .withId('$id-week')
              .withTimePeriod(
                TimePeriodBuilder()
                    .withType(TimePeriodType.week)
                    .withTimeValue(DateTime(2026, 3, 9))
                    .build(),
              )
              .withDeadline(deadline)
              .withConnectedGuidedJournals([buildJournal(journalName)])
              .build();

          return GoalBuilder()
              .withId(id)
              .withName('Premade $id')
              .withPremadeGoalId('template-$id')
              .withTimePeriod(
                TimePeriodBuilder()
                    .withType(TimePeriodType.month)
                    .withTimeValue(DateTime(2026, 3))
                    .build(),
              )
              .withDeadline(DateTime(2026, 3, 31))
              .withWeeklyRetrospectionEnabled(enabled: true)
              .withReflectionReminderMinuteOfDay(1200)
              .withSubGoals([weekSub])
              .build();
        }

        stubRoots([
          buildPremadeRoot('pa', 'Journal A'),
          buildPremadeRoot('pb', 'Journal B'),
        ]);

        await usecase();

        verify(
          () => mockNotificationRepository.scheduleNotification(
            id: consolidatedPremadeJournalNotificationId(deadline, 1200),
            title: 'Guided Journal Reminders',
            body: any(named: 'body'),
            scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
            channelId: retrospectionReminderChannelId,
            channelName: retrospectionReminderChannelName,
            payload: premadeJournalConsolidatedPayload,
          ),
        ).called(1);
      },
    );

    test(
      'custom and premade at same date+time stay independent',
      () async {
        MockableDate.setTestNow(DateTime(2026, 3));

        final deadline = DateTime(2026, 3, 15);

        final customWeek = GoalBuilder()
            .withId('custom-week')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.week)
                  .withTimeValue(DateTime(2026, 3, 9))
                  .build(),
            )
            .withDeadline(deadline)
            .build();

        final customRoot = GoalBuilder()
            .withId('custom-root')
            .withName('Custom Goal')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.month)
                  .withTimeValue(DateTime(2026, 3))
                  .build(),
            )
            .withDeadline(DateTime(2026, 3, 31))
            .withWeeklyRetrospectionEnabled(enabled: true)
            .withReflectionReminderMinuteOfDay(1200)
            .withSubGoals([customWeek])
            .build();

        const journal = GoalGuidedJournalStatus(
          guidedJournalQuestionSetId: 'qs-1',
          questionSetName: 'Week Review',
          isRequired: true,
          isCompleted: false,
        );
        final premadeWeek = GoalBuilder()
            .withId('premade-week')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.week)
                  .withTimeValue(DateTime(2026, 3, 9))
                  .build(),
            )
            .withDeadline(deadline)
            .withConnectedGuidedJournals([journal])
            .build();

        final premadeRoot = GoalBuilder()
            .withId('premade-root')
            .withName('Premade Goal')
            .withPremadeGoalId('template-1')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.month)
                  .withTimeValue(DateTime(2026, 3))
                  .build(),
            )
            .withDeadline(DateTime(2026, 3, 31))
            .withWeeklyRetrospectionEnabled(enabled: true)
            .withReflectionReminderMinuteOfDay(1200)
            .withSubGoals([premadeWeek])
            .build();

        stubRoots([customRoot, premadeRoot]);

        await usecase();

        verify(
          () => mockScheduleReminder(
            subGoalId: 'custom-week',
            rootGoalId: 'custom-root',
            goalName: 'Custom Goal',
            reminderMinuteOfDay: 1200,
            periodEnd: deadline,
            context: RetrospectionContext.week,
          ),
        ).called(1);

        verify(
          () => mockNotificationRepository.scheduleNotification(
            id: premadeJournalNotificationId('premade-week'),
            title: 'Guided Journal Reminder',
            body: 'Time to write your Week Review.',
            scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
            channelId: retrospectionReminderChannelId,
            channelName: retrospectionReminderChannelName,
            payload: '${premadeJournalReminderPayloadPrefix}premade-week',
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
            payload: retrospectionConsolidatedPayload,
          ),
        );
        verifyNever(
          () => mockNotificationRepository.scheduleNotification(
            id: any(named: 'id'),
            title: any(named: 'title'),
            body: any(named: 'body'),
            scheduledTimeUtc: any(named: 'scheduledTimeUtc'),
            channelId: any(named: 'channelId'),
            channelName: any(named: 'channelName'),
            payload: premadeJournalConsolidatedPayload,
          ),
        );
      },
    );

    test('skips completed premade guided journals', () async {
      MockableDate.setTestNow(DateTime(2026, 3));

      const completedJournal = GoalGuidedJournalStatus(
        guidedJournalQuestionSetId: 'qs-1',
        questionSetName: 'Done Reflection',
        isRequired: true,
        isCompleted: true,
      );

      final weekSub = GoalBuilder()
          .withId('premade-week')
          .withTimePeriod(
            TimePeriodBuilder()
                .withType(TimePeriodType.week)
                .withTimeValue(DateTime(2026, 3, 9))
                .build(),
          )
          .withDeadline(DateTime(2026, 3, 15))
          .withConnectedGuidedJournals([completedJournal])
          .build();

      final root = GoalBuilder()
          .withId('premade-root')
          .withPremadeGoalId('template-1')
          .withTimePeriod(
            TimePeriodBuilder()
                .withType(TimePeriodType.month)
                .withTimeValue(DateTime(2026, 3))
                .build(),
          )
          .withDeadline(DateTime(2026, 3, 31))
          .withWeeklyRetrospectionEnabled(enabled: true)
          .withReflectionReminderMinuteOfDay(1200)
          .withSubGoals([weekSub])
          .build();

      stubRoots([root]);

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
