// "HABI" in hex, only one daily reminder exists at a time
const int habitReminderNotificationId = 0x48414249;

const String habitReminderChannelId = 'habit_reminder';

const String habitReminderChannelName = 'Habit Reminders';

const String habitReminderPayload = 'habit_reminder';

const String perHabitReminderChannelId = 'per_habit_reminder';

const String perHabitReminderChannelName = 'Individual Habit Reminders';

// format is per_habit_reminder:{habitId}
const String perHabitReminderPayloadPrefix = 'per_habit_reminder:';

const String perHabitConsolidatedPayload = 'per_habit_reminder_list';

int perHabitNotificationId(String habitId) =>
    habitId.hashCode.abs() % 0x7FFFFFFF;

int consolidatedHabitNotificationId(int minuteOfDay) =>
    'habit_consolidated:$minuteOfDay'.hashCode.abs() % 0x7FFFFFFF;
