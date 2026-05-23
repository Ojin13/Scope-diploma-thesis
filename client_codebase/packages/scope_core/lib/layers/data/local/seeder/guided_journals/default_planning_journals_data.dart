import 'dart:convert';

import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';

class DefaultPlanningJournalsData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  static String _encodeQuestions(List<String> questions) =>
      jsonEncode(questions);

  static String _encodeTimePeriodTypes(List<String> types) => jsonEncode(types);

  static List<GuidedJournalQuestionSetsTableData> planningJournals = [
    // Daily planning (7 Variations)

    // 1. Focus & Action
    GuidedJournalQuestionSetsTableData(
      id: 'qs_daily_planning',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Focus & Action',
      questions: _encodeQuestions([
        'What is the single most important thing you want to accomplish today?',
        'What might get in your way, and how will you handle it if it does?',
        'How do you want to feel by the end of today?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['day']),
      isForPlanning: true,
      isForReflection: false,
    ),

    // 2. Energy & Vitality
    GuidedJournalQuestionSetsTableData(
      id: 'qs_daily_planning_energy',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Energy & Vitality',
      questions: _encodeQuestions([
        'How is your energy level right now, and what does that tell you about how to approach today?',
        'What is the most demanding thing on your plate today - when will you tackle it relative to your energy?',
        'What will you do today to recharge or take care of yourself, even briefly?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['day']),
      isForPlanning: true,
      isForReflection: false,
    ),

    // 3. Values & Purpose
    GuidedJournalQuestionSetsTableData(
      id: 'qs_daily_planning_values',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Values & Purpose',
      questions: _encodeQuestions([
        'What matters most to you right now in this season of your life?',
        'What is one thing you could do today that your future self would thank you for?',
        'What do you want to bring to the people you interact with today?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['day']),
      isForPlanning: true,
      isForReflection: false,
    ),

    // 4. Learning & Challenge
    GuidedJournalQuestionSetsTableData(
      id: 'qs_daily_planning_growth',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Learning & Challenge',
      questions: _encodeQuestions([
        'What is something difficult or uncomfortable you are willing to take on today?',
        'What skill or area of knowledge could you develop today, even slightly?',
        'What would \u201cgood enough\u201d look like today - where can you release perfectionism?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['day']),
      isForPlanning: true,
      isForReflection: false,
    ),

    // 5. Connection & Contribution
    GuidedJournalQuestionSetsTableData(
      id: 'qs_daily_planning_connection',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Connection & Contribution',
      questions: _encodeQuestions([
        'Who are the people you will spend time with or interact with today?',
        'How can you be fully present with someone today, even for a few minutes?',
        'Is there someone who could use your encouragement, help, or attention today?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['day']),
      isForPlanning: true,
      isForReflection: false,
    ),

    // 6. Mindful Presence
    GuidedJournalQuestionSetsTableData(
      id: 'qs_daily_planning_presence',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Mindful Presence',
      questions: _encodeQuestions([
        'Before you plan anything - how are you feeling right now, honestly?',
        'What do you need today that you might not get unless you intentionally make space for it?',
        'What is one moment today where you want to be fully present rather than rushing through?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['day']),
      isForPlanning: true,
      isForReflection: false,
    ),

    // 7. Strengths & Momentum
    GuidedJournalQuestionSetsTableData(
      id: 'qs_daily_planning_momentum',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Strengths & Momentum',
      questions: _encodeQuestions([
        'What recent progress, however small, can you build on today?',
        'What personal strengths will serve you well today?',
        'What is one small win you can aim for early in the day to build momentum?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['day']),
      isForPlanning: true,
      isForReflection: false,
    ),

    // Weekly planning (5 Variations)

    // 8. Outcomes & Balance
    GuidedJournalQuestionSetsTableData(
      id: 'qs_weekly_planning',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Outcomes & Balance',
      questions: _encodeQuestions([
        'What are the key outcomes you want to achieve this week?',
        'Which of your ongoing goals or projects will you focus on this week?',
        'What is one thing you\u2019ve been putting off that you could make progress on this week?',
        'What does a balanced week look like for you - how will you make room for rest or things you enjoy?',
        'Is there anyone you want to connect with or support this week?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: true,
      isForReflection: false,
    ),

    // 9. Energy Allocation
    GuidedJournalQuestionSetsTableData(
      id: 'qs_weekly_planning_energy',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Energy Allocation',
      questions: _encodeQuestions([
        'Looking at the week ahead, which days or blocks feel most demanding?',
        'Where in the week will you protect time for deep, focused work on what matters most?',
        'What drains you that you could reduce, delegate, or handle differently this week?',
        'How will you recover and recharge throughout the week - what does rest look like for you?',
        'What is one thing you want to do this week purely because you enjoy it?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: true,
      isForReflection: false,
    ),

    // 10. Priorities & Boundaries
    GuidedJournalQuestionSetsTableData(
      id: 'qs_weekly_planning_boundaries',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Priorities & Boundaries',
      questions: _encodeQuestions([
        'If you could only accomplish three things this week, what would they be?',
        'What will you say no to or deprioritize this week to protect what matters?',
        'What boundary do you need to set or reinforce this week - with others or with yourself?',
        'What would \u201cenough\u201d look like this week? How will you know when to stop?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: true,
      isForReflection: false,
    ),

    // 11. Skills & Stretch
    GuidedJournalQuestionSetsTableData(
      id: 'qs_weekly_planning_growth',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Skills & Stretch',
      questions: _encodeQuestions([
        'What skill or capability do you want to develop or practice this week?',
        'Where is the edge of your comfort zone this week - what would stretch you?',
        'Who could you learn from this week, and how might you create that opportunity?',
        'What would make this a week of meaningful progress, not just busy activity?',
        'How will you approach setbacks or frustrations if they arise this week?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: true,
      isForReflection: false,
    ),

    // 12. Holistic Well-being
    GuidedJournalQuestionSetsTableData(
      id: 'qs_weekly_planning_wellbeing',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Holistic Well-being',
      questions: _encodeQuestions([
        'How are you doing - physically, emotionally, and mentally - heading into this week?',
        'What does your body need this week that you\u2019ve been neglecting?',
        'What relationship or connection deserves your attention this week?',
        'What would bring you a sense of accomplishment this week?',
        'What would bring you a sense of joy or play this week?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: true,
      isForReflection: false,
    ),

    // Monthly planning (3 Variations)

    // 13. Theme & Goals
    GuidedJournalQuestionSetsTableData(
      id: 'qs_monthly_planning',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Theme & Goals',
      questions: _encodeQuestions([
        'What do you want this month to be about? What theme or focus feels right?',
        'What are the most important goals or milestones you want to reach by the end of this month?',
        'What habits or routines do you want to build, maintain, or let go of this month?',
        'What potential challenges do you foresee, and what is your plan for navigating them?',
        'What is one area of your life that has been neglected and deserves more attention this month?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['month']),
      isForPlanning: true,
      isForReflection: false,
    ),

    // 14. Identity & Experiments
    GuidedJournalQuestionSetsTableData(
      id: 'qs_monthly_planning_identity',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Identity & Experiments',
      questions: _encodeQuestions([
        'Who are you becoming? What kind of person do you want to show up as this month?',
        'What is one new behavior, approach, or mindset you want to experiment with this month?',
        'What would it look like to take better care of yourself this month than you did last month?',
        'What will you measure your month by - what does a successful month look like beyond just tasks completed?',
        'What are you curious about right now, and how could you explore that this month?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['month']),
      isForPlanning: true,
      isForReflection: false,
    ),

    // 15. Renewal & Recalibration
    GuidedJournalQuestionSetsTableData(
      id: 'qs_monthly_planning_renewal',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Renewal & Recalibration',
      questions: _encodeQuestions([
        'What is working well in your life right now that you want to protect and continue?',
        'What feels off or out of alignment, and what would it take to adjust?',
        'What commitments or responsibilities are weighing on you - can any be renegotiated, reduced, or released?',
        'Where do you need more margin, space, or breathing room this month?',
        'What is one thing you want to do this month that is just for you - not productive, not for anyone else?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['month']),
      isForPlanning: true,
      isForReflection: false,
    ),

    // Yearly planning (2 Variations)

    // 16. Vision & Identity
    GuidedJournalQuestionSetsTableData(
      id: 'qs_yearly_planning',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Vision & Identity',
      questions: _encodeQuestions([
        'When you imagine yourself at the end of this year, what kind of person do you want to have become?',
        'What are the most meaningful goals you want to pursue this year, and why do they matter to you?',
        'What areas of your life - career, health, relationships, personal growth - need the most attention this year?',
        'What beliefs, habits, or patterns from the past do you want to leave behind this year?',
        'What will you do to stay connected to these intentions as the year unfolds?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['year']),
      isForPlanning: true,
      isForReflection: false,
    ),

    // 17. Legacy & Contribution
    GuidedJournalQuestionSetsTableData(
      id: 'qs_yearly_planning_legacy',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Legacy & Contribution',
      questions: _encodeQuestions([
        'What do you want this year to mean when you look back on it years from now?',
        'What impact do you want to have on the people and communities around you this year?',
        'What is the most important thing you could invest in this year - something that will compound over time?',
        'What fears or doubts might hold you back this year, and how do you want to relate to them?',
        'If you wrote a letter to yourself to open next year, what would you want it to say about how you lived this year?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['year']),
      isForPlanning: true,
      isForReflection: false,
    ),
  ];
}
