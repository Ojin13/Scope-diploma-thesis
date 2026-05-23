import 'package:scope/features/goals/domain/models/premade_goal.dart';

class ClonePremadeGoalDto {
  ClonePremadeGoalDto({
    required this.premadeGoal,
    this.startDate,
    this.weeklyRetrospectionEnabled = false,
    this.monthlyRetrospectionEnabled = false,
    this.reflectionReminderMinuteOfDay,
  });

  final PremadeGoal premadeGoal;
  // defaults to today when null
  final DateTime? startDate;
  final bool weeklyRetrospectionEnabled;
  final bool monthlyRetrospectionEnabled;
  // minutes since midnight
  final int? reflectionReminderMinuteOfDay;
}
