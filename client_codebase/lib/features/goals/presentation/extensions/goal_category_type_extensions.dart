import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';

extension GoalCategoryTypeX on GoalCategoryType {
  String get displayName => switch (this) {
    GoalCategoryType.fitness => 'Fitness',
    GoalCategoryType.social => 'Social',
    GoalCategoryType.mindfulness => 'Mindfulness',
    GoalCategoryType.learning => 'Learning',
    GoalCategoryType.finance => 'Finance',
    GoalCategoryType.work => 'Work',
    GoalCategoryType.nutrition => 'Nutrition',
    GoalCategoryType.health => 'Health',
  };

  String get description => switch (this) {
    GoalCategoryType.fitness =>
      'Goals related to physical exercise and fitness.',
    GoalCategoryType.social =>
      'Goals related to social interactions and relationships.',
    GoalCategoryType.mindfulness =>
      'Goals related to mental well-being and mindfulness.',
    GoalCategoryType.learning =>
      'Goals related to acquiring new knowledge or skills.',
    GoalCategoryType.finance => 'Goals related to managing personal finances.',
    GoalCategoryType.work =>
      'Goals related to professional life and career development.',
    GoalCategoryType.nutrition =>
      'Goals related to healthy eating and nutrition.',
    GoalCategoryType.health =>
      'Goals related to overall health and well-being.',
  };
}
