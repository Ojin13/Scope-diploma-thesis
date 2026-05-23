import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';

class GoalUpdateDto {
  GoalUpdateDto({
    required this.goal,
    this.name,
    this.description,
    this.motivation,
    this.desiredOutcome,
    this.timePeriod,
    this.category,
  });
  final Goal goal;
  final String? name;
  final String? description;

  // null keeps the old value, empty or whitespace clears it
  final String? motivation;
  // null keeps the old value, empty or whitespace clears it
  final String? desiredOutcome;

  final TimePeriod? timePeriod;
  final GoalCategoryType? category;
}
