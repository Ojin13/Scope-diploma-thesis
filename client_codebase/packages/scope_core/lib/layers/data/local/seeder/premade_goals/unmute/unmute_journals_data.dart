import 'dart:convert';

import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/unmute/unmute_ids.dart';

class UnmuteJournalsData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  static String _encodeQuestions(List<String> questions) =>
      jsonEncode(questions);

  static String _encodeTimePeriodTypes(List<String> types) => jsonEncode(types);

  // Guided Journal Question Sets
  static List<GuidedJournalQuestionSetsTableData> questionSets = [
    GuidedJournalQuestionSetsTableData(
      id: UnmuteIds.journalW1Voice,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Finding Your Voice',
      questions: _encodeQuestions([
        "Which of this week's skills - volume, eye contact, pace, or posture - produced the biggest shift in how you felt during conversations? What made that one stand out?",
        'When you greeted strangers, what surprised you about how people responded? Did the reality match what you expected?',
        'What is one social habit you had before this week that you now recognize was avoidance disguised as preference - like wearing headphones everywhere or choosing self-checkout?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: false,
      isForReflection: false,
    ),
    GuidedJournalQuestionSetsTableData(
      id: UnmuteIds.journalW2Initiation,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Initiation Check-In',
      questions: _encodeQuestions([
        'What was the single hardest initiation you made this week, and what made it feel harder than the others?',
        'How did your prediction of how interactions would go compare to how they actually went? What does that gap tell you about how your brain estimates social risk?',
        'Think about the three-second window - acting before your brain generates objections. Did that get easier with practice, or does it still require conscious effort?',
        'Who is one person you spoke to this week that you would never have spoken to before starting this goal?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: false,
      isForReflection: false,
    ),
    GuidedJournalQuestionSetsTableData(
      id: UnmuteIds.journalW3Reflection,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'What Changed',
      questions: _encodeQuestions([
        'Which of the three weeks was hardest for you, and why? That answer reveals where your resistance actually lives - in the physical mechanics, the initiation, or the continuation.',
        'What is one specific moment from these three weeks you will remember - a conversation, an interaction, a small win that surprised you?',
        'Who is one person you spoke with during this goal that you would never have spoken to before starting it?',
        'What changed about how you see social situations - not what you do differently, but how you think about them? What shifted in the way you perceive the risk and reward of speaking up?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: false,
      isForReflection: false,
    ),
  ];

  // Journal ↔ Goal Junctions
  static List<PremadeGoalGuidedJournalsTableData> journalConnectors = [
    PremadeGoalGuidedJournalsTableData(
      id: UnmuteIds.journalConnectorW1,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeGoalId: UnmuteIds.w1,
      guidedJournalQuestionSetId: UnmuteIds.journalW1Voice,
      isRequired: false,
    ),
    PremadeGoalGuidedJournalsTableData(
      id: UnmuteIds.journalConnectorW2,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeGoalId: UnmuteIds.w2,
      guidedJournalQuestionSetId: UnmuteIds.journalW2Initiation,
      isRequired: false,
    ),
    PremadeGoalGuidedJournalsTableData(
      id: UnmuteIds.journalConnectorW3,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeGoalId: UnmuteIds.w3,
      guidedJournalQuestionSetId: UnmuteIds.journalW3Reflection,
      isRequired: false,
    ),
  ];
}
