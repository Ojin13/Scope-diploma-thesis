import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';

class GoalCreationDto {
  GoalCreationDto({
    required this.name,
    required this.description,
    required this.timePeriod,
    required this.started,
    this.category,
    this.allowUnorderedCompletion = false,
    this.isRootParent = false,
    this.motivation,
    this.desiredOutcome,
    this.weeklyRetrospectionEnabled = false,
    this.monthlyRetrospectionEnabled = false,
    this.reflectionReminderMinuteOfDay,
    this.deadline,
    this.parentGoalId,
    this.premadeGoalId,
  });
  final String name;
  final String description;
  final TimePeriod timePeriod;
  final GoalCategoryType? category;
  final DateTime started;
  final bool isRootParent;
  final String? motivation;
  final String? desiredOutcome;
  final bool weeklyRetrospectionEnabled;
  final bool monthlyRetrospectionEnabled;
  final int? reflectionReminderMinuteOfDay;
  final DateTime? deadline;
  final String? parentGoalId;
  final String? premadeGoalId;
  final bool allowUnorderedCompletion;
}
