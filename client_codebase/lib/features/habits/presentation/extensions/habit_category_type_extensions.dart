import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';

extension HabitCategoryTypePresentationX on HabitCategoryType {
  String get displayName => switch (this) {
    HabitCategoryType.fitness => 'Fitness',
    HabitCategoryType.social => 'Social',
    HabitCategoryType.mindfulness => 'Mindfulness',
    HabitCategoryType.learning => 'Learning',
    HabitCategoryType.finance => 'Finance',
    HabitCategoryType.work => 'Work',
    HabitCategoryType.nutrition => 'Nutrition',
    HabitCategoryType.health => 'Health',
    HabitCategoryType.other => 'Other',
    HabitCategoryType.wrath => 'Wrath',
    HabitCategoryType.pride => 'Pride',
    HabitCategoryType.sloth => 'Sloth',
    HabitCategoryType.lust => 'Lust',
    HabitCategoryType.gluttony => 'Gluttony',
    HabitCategoryType.envy => 'Envy',
    HabitCategoryType.greed => 'Greed',
    HabitCategoryType.otherDemon => 'Other',
  };

  String get description => switch (this) {
    HabitCategoryType.fitness =>
      'Habits related to physical exercise and fitness in general. For example: running, gym, sports, etc.',
    HabitCategoryType.social =>
      'Habits related to social interactions and building relationships. For example: calling a friend, attending social events, etc.',
    HabitCategoryType.mindfulness =>
      'Habits related to mental well-being and mindfulness practices. For example: meditation, journaling, etc.',
    HabitCategoryType.learning =>
      'Habits related to acquiring new knowledge or skills. For example: reading, online courses, etc.',
    HabitCategoryType.finance =>
      'Habits related to managing personal finances. For example: budgeting, saving, investing, etc.',
    HabitCategoryType.work =>
      'Habits related to professional life and career development. For example: completing tasks, networking, etc.',
    HabitCategoryType.nutrition =>
      'Habits related to healthy eating and nutrition. For example: meal planning, cooking, etc.',
    HabitCategoryType.health =>
      'Habits related to overall health and well-being. For example: brushing teeth, doctor visits, medication adherence, etc.',
    HabitCategoryType.other =>
      'Other habits that do not fit into any specific category.',
    HabitCategoryType.wrath =>
      'Bad habits driven by anger, rage, and aggression. For example: losing your temper, road rage, verbal outbursts, picking fights, etc.',
    HabitCategoryType.pride =>
      'Bad habits rooted in arrogance and excessive self-importance. For example: refusing to ask for help, dismissing feedback, boasting, looking down on others, etc.',
    HabitCategoryType.sloth =>
      'Bad habits stemming from laziness, apathy, and avoidance. For example: procrastination, skipping responsibilities, excessive sleeping, avoiding effort, etc.',
    HabitCategoryType.lust =>
      'Bad habits driven by obsessive desire and lack of self-control. For example: compulsive scrolling, binge-watching, impulsive shopping, excessive screen time, etc.',
    HabitCategoryType.gluttony =>
      'Bad habits related to overconsumption and excess. For example: overeating, binge eating, excessive snacking, eating junk food, etc.',
    HabitCategoryType.envy =>
      'Bad habits fueled by jealousy and social comparison. For example: obsessive social media comparison, resentment, gossip, coveting what others have, etc.',
    HabitCategoryType.greed =>
      'Bad habits driven by material excess and hoarding. For example: unnecessary spending, hoarding possessions, overworking for money, gambling, etc.',
    HabitCategoryType.otherDemon =>
      'Other bad habits that do not fit into any specific sin category.',
  };
}
