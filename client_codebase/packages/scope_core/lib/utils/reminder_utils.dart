import 'dart:math';

// Picks a random half-hour slot between 12:00 and 20:00 and returns the
// time as minutes since midnight. 17 slots total.
int generateRandomReminderMinuteOfDay() {
  final halfHourSlot = Random().nextInt(17);
  return 12 * 60 + halfHourSlot * 30;
}
