const String retrospectionReminderChannelId = 'retrospection_reminder';

const String retrospectionReminderChannelName = 'Retrospection Reminders';

const String retrospectionReminderPayloadPrefix = 'goal_retrospection:';

const String retrospectionConsolidatedPayload = 'goal_retrospection_list';

// 20:00 as minutes since midnight
const int defaultRetrospectionReminderMinuteOfDay = 1200;

const String premadeJournalReminderPayloadPrefix = 'premade_journal:';

const String premadeJournalConsolidatedPayload = 'premade_journal_list';

int retrospectionNotificationId(String subGoalId) =>
    subGoalId.hashCode.abs() % 0x7FFFFFFF;

int consolidatedRetrospectionNotificationId(
  DateTime date,
  int minuteOfDay,
) {
  final daysSinceEpoch = date.difference(DateTime(2020)).inDays;
  return 'consolidated:$daysSinceEpoch:$minuteOfDay'.hashCode.abs() %
      0x7FFFFFFF;
}

// salted to avoid colliding with custom goal ids
int premadeJournalNotificationId(String subGoalId) =>
    'premade:$subGoalId'.hashCode.abs() % 0x7FFFFFFF;

int consolidatedPremadeJournalNotificationId(
  DateTime date,
  int minuteOfDay,
) {
  final daysSinceEpoch = date.difference(DateTime(2020)).inDays;
  return 'premade_consolidated:$daysSinceEpoch:$minuteOfDay'.hashCode.abs() %
      0x7FFFFFFF;
}
