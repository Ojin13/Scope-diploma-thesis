import 'dart:convert';

import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/journal/retrospection_category.dart';

class DefaultGoalRetrospectionJournalsData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  static String _encodeQuestions(List<String> questions) =>
      jsonEncode(questions);

  static String _encodeTimePeriodTypes(List<String> types) => jsonEncode(types);

  // Goal-specific retrospection journals.
  static List<GuidedJournalQuestionSetsTableData> goalRetrospectionJournals = [
    // Goal-specific weekly retrospection, 3 variations.

    // 35. Goal Progress Check-in
    GuidedJournalQuestionSetsTableData(
      id: 'qs_goal_weekly_progress',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Goal Progress Check-in',
      questions: _encodeQuestions([
        'What specific actions did you take toward this goal this week?',
        'How much progress did you make compared to what you planned?',
        'What is one thing that went better than expected in pursuing this goal?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.goalProgress,
    ),

    // 36. Goal Obstacle Analysis
    GuidedJournalQuestionSetsTableData(
      id: 'qs_goal_weekly_obstacles',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Goal Obstacle Analysis',
      questions: _encodeQuestions([
        'What obstacles or challenges did you face with this goal this week?',
        'What prevented you from making more progress, and what could you do differently?',
        'Did you need any resources, support, or knowledge that you did not have?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.goalProgress,
    ),

    // 37. Goal Momentum & Motivation
    GuidedJournalQuestionSetsTableData(
      id: 'qs_goal_weekly_momentum',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Goal Momentum & Motivation',
      questions: _encodeQuestions([
        'On a scale of 1 to 10, how motivated do you feel about this goal right now? What is driving that number?',
        'What keeps you going when working toward this goal feels hard?',
        'What is one small win from this week that you can build on next week?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.goalProgress,
    ),

    // Goal-specific monthly retrospection, 2 variations.

    // 38. Goal Milestone Review
    GuidedJournalQuestionSetsTableData(
      id: 'qs_goal_monthly_milestones',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Goal Milestone Review',
      questions: _encodeQuestions([
        'Looking back at this month, what milestones or key results did you achieve toward this goal?',
        'How does your current progress compare to where you expected to be?',
        'What has been your biggest accomplishment related to this goal this month?',
        'What have you learned about yourself through pursuing this goal?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['month']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.goalProgress,
    ),

    // 39. Goal Strategy & Adaptation
    GuidedJournalQuestionSetsTableData(
      id: 'qs_goal_monthly_strategy',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Goal Strategy & Adaptation',
      questions: _encodeQuestions([
        'Is your current approach to this goal working? What evidence supports your answer?',
        'What adjustments to your strategy, habits, or routines would accelerate your progress?',
        'Are there any aspects of this goal that need to be redefined or broken down differently?',
        'What will you commit to doing differently next month to move closer to this goal?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['month']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.goalProgress,
    ),
  ];
}
