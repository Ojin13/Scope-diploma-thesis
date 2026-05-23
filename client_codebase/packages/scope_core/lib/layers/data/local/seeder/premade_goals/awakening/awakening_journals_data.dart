import 'dart:convert';

import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/awakening/awakening_ids.dart';

class AwakeningJournalsData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  static String _encodeQuestions(List<String> questions) =>
      jsonEncode(questions);

  static String _encodeTimePeriodTypes(List<String> types) => jsonEncode(types);

  // Guided Journal Question Sets
  static List<GuidedJournalQuestionSetsTableData> questionSets = [
    GuidedJournalQuestionSetsTableData(
      id: AwakeningIds.journalW1CheckIn,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Week 1 Check-In',
      questions: _encodeQuestions([
        'Which number from this week surprised you the most - screen time, energy patterns, push-up count, or something else? Why?',
        'What is one thing you discovered about yourself that you did not expect?',
        'Looking at your Day 1 commitments - do they still feel right, or would you rewrite them now that you have more data?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: false,
      isForReflection: false,
    ),
    GuidedJournalQuestionSetsTableData(
      id: AwakeningIds.journalW2RoadAhead,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Road Ahead',
      questions: _encodeQuestions([
        'What is the biggest difference between how you saw your life two weeks ago and how you see it now?',
        'Which system or habit from these two weeks are you most likely to keep doing on your own?',
        'If you could only change one thing about your daily routine permanently, what would have the biggest compounding effect over a year?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: false,
      isForReflection: false,
    ),
  ];

  // Journal ↔ Goal Junctions
  static List<PremadeGoalGuidedJournalsTableData> journalConnectors = [
    PremadeGoalGuidedJournalsTableData(
      id: AwakeningIds.journalConnectorW1,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeGoalId: AwakeningIds.w1,
      guidedJournalQuestionSetId: AwakeningIds.journalW1CheckIn,
      isRequired: false,
    ),
    PremadeGoalGuidedJournalsTableData(
      id: AwakeningIds.journalConnectorW2,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeGoalId: AwakeningIds.w2,
      guidedJournalQuestionSetId: AwakeningIds.journalW2RoadAhead,
      isRequired: false,
    ),
  ];
}
