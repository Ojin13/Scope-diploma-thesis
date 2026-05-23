import 'dart:convert';

import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/dopamine_detox/dopamine_detox_ids.dart';

class DopamineDetoxJournalsData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  static String _encodeQuestions(List<String> questions) =>
      jsonEncode(questions);

  static String _encodeTimePeriodTypes(List<String> types) => jsonEncode(types);

  // Guided Journal Question Sets
  static List<GuidedJournalQuestionSetsTableData> questionSets = [
    GuidedJournalQuestionSetsTableData(
      id: DopamineDetoxIds.journalW1Withdrawal,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Withdrawal Check-In',
      questions: _encodeQuestions([
        'What surprised you most about tracking your phone usage this week - the numbers, the triggers, or how you felt without it?',
        'Describe the physical and emotional sensations you experienced during your longest screen-free block. How did they change from start to finish?',
        'What did you discover about yourself in the moments when you had nothing to do and no screen to reach for?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: false,
      isForReflection: false,
    ),
    GuidedJournalQuestionSetsTableData(
      id: DopamineDetoxIds.journalW2Boredom,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Boredom Report',
      questions: _encodeQuestions([
        'How has your relationship with boredom changed over the past two weeks? What does it feel like now compared to when you started?',
        'What activity or moment from this week gave you genuine satisfaction that you would not have experienced before the detox?',
        'What is still pulling you back toward old patterns, and what do you think is driving that pull?',
        'Halfway through - what do you want the second half of this month to prove to you?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: false,
      isForReflection: false,
    ),
    GuidedJournalQuestionSetsTableData(
      id: DopamineDetoxIds.journalW3AfterNoise,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'After the Noise',
      questions: _encodeQuestions([
        'What was the most difficult moment of this week, and what did you learn from getting through it?',
        'Has your experience of boredom fundamentally changed? Describe what boredom feels like now versus when you started this goal.',
        'What activity or experience from this week would have been impossible for you three weeks ago?',
        'If you could only keep three changes from this month permanently, which three would you choose and why?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: false,
      isForReflection: false,
    ),
    GuidedJournalQuestionSetsTableData(
      id: DopamineDetoxIds.journalW4NewBaseline,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The New Baseline',
      questions: _encodeQuestions([
        'What is the single biggest change in how you experience daily life after this month? Something specific and observable, not just a feeling.',
        'Which technology decision from this week are you most confident about, and which one still feels uncertain?',
        'What would you tell someone on Day 1 of this goal who is about to begin?',
        'How do you want your relationship with technology to look one year from now?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: false,
      isForReflection: false,
    ),
  ];

  // Journal ↔ Goal Junctions
  static List<PremadeGoalGuidedJournalsTableData> journalConnectors = [
    PremadeGoalGuidedJournalsTableData(
      id: DopamineDetoxIds.journalConnectorW1,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeGoalId: DopamineDetoxIds.w1,
      guidedJournalQuestionSetId: DopamineDetoxIds.journalW1Withdrawal,
      isRequired: false,
    ),
    PremadeGoalGuidedJournalsTableData(
      id: DopamineDetoxIds.journalConnectorW2,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeGoalId: DopamineDetoxIds.w2,
      guidedJournalQuestionSetId: DopamineDetoxIds.journalW2Boredom,
      isRequired: false,
    ),
    PremadeGoalGuidedJournalsTableData(
      id: DopamineDetoxIds.journalConnectorW3,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeGoalId: DopamineDetoxIds.w3,
      guidedJournalQuestionSetId: DopamineDetoxIds.journalW3AfterNoise,
      isRequired: false,
    ),
    PremadeGoalGuidedJournalsTableData(
      id: DopamineDetoxIds.journalConnectorW4,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeGoalId: DopamineDetoxIds.w4,
      guidedJournalQuestionSetId: DopamineDetoxIds.journalW4NewBaseline,
      isRequired: false,
    ),
  ];
}
