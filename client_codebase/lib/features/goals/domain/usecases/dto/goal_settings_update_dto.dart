import 'package:scope/features/goals/domain/models/goal.dart';

class GoalSettingsUpdateDto {
  GoalSettingsUpdateDto({
    required this.goal,
    required this.motivation,
    required this.desiredOutcome,
    required this.weeklyRetrospectionEnabled,
    required this.monthlyRetrospectionEnabled,
    this.reflectionReminderMinuteOfDay,
  });

  final Goal goal;
  final String motivation;
  final String desiredOutcome;
  final bool weeklyRetrospectionEnabled;
  final bool monthlyRetrospectionEnabled;
  final int? reflectionReminderMinuteOfDay;
}
