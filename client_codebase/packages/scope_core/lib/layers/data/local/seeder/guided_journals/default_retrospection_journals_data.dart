import 'dart:convert';

import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/journal/retrospection_category.dart';

class DefaultRetrospectionJournalsData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  static String _encodeQuestions(List<String> questions) =>
      jsonEncode(questions);

  static String _encodeTimePeriodTypes(List<String> types) => jsonEncode(types);

  static List<GuidedJournalQuestionSetsTableData> retrospectionJournals = [
    // Daily retrospection (7 Variations)

    // 18. Wins & Closure
    GuidedJournalQuestionSetsTableData(
      id: 'qs_daily_retrospection',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Wins & Closure',
      questions: _encodeQuestions([
        'What went well today, and what made it possible?',
        'What was the most challenging part of your day, and how did you handle it?',
        'Is there anything left unfinished that is on your mind? Write it down to let it go for now.',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['day']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.general,
    ),

    // 19. Gratitude & Savoring
    GuidedJournalQuestionSetsTableData(
      id: 'qs_daily_retrospection_gratitude',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Gratitude & Savoring',
      questions: _encodeQuestions([
        'What are three things from today - big or small - that you are grateful for?',
        'What was the best moment of your day? Describe it in enough detail to relive it briefly.',
        'Who made a positive difference in your day, and what did they do?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['day']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.general,
    ),

    // 20. Emotional Landscape
    GuidedJournalQuestionSetsTableData(
      id: 'qs_daily_retrospection_emotions',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Emotional Landscape',
      questions: _encodeQuestions([
        'What emotions showed up most strongly for you today?',
        'Was there a moment when you felt stressed, frustrated, or overwhelmed? What was happening?',
        'What is one thing you could do to take care of yourself right now, before the day ends?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['day']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.general,
    ),

    // 21. Lessons & Adaptation
    GuidedJournalQuestionSetsTableData(
      id: 'qs_daily_retrospection_growth',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Lessons & Adaptation',
      questions: _encodeQuestions([
        'What did you try today that was new, difficult, or outside your comfort zone?',
        'What did today teach you - about your work, your habits, or yourself?',
        'What is one small adjustment you want to carry into tomorrow?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['day']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.general,
    ),

    // 22. Body & Presence
    GuidedJournalQuestionSetsTableData(
      id: 'qs_daily_retrospection_body',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Body & Presence',
      questions: _encodeQuestions([
        'How does your body feel right now? Where are you holding tension, tiredness, or comfort?',
        'When were you most present today - fully engaged in what you were doing?',
        'What does your body need from you before you go to sleep tonight?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['day']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.general,
    ),

    // 23. Interactions & Belonging
    GuidedJournalQuestionSetsTableData(
      id: 'qs_daily_retrospection_connection',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Interactions & Belonging',
      questions: _encodeQuestions([
        'Who did you interact with today, and how did those interactions feel?',
        'Did you feel seen, heard, or appreciated by anyone today? What happened?',
        'Was there an interaction that felt difficult or left something unresolved?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['day']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.general,
    ),

    // 24. Meaning & Contribution
    GuidedJournalQuestionSetsTableData(
      id: 'qs_daily_retrospection_meaning',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Meaning & Contribution',
      questions: _encodeQuestions([
        'What felt meaningful about today, even in small or ordinary moments?',
        'How did you contribute to someone else\u2019s well-being or progress today?',
        'As you close this day, what is one word or phrase that captures its essence?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['day']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.general,
    ),

    // Weekly retrospection (5 Variations)

    // 25. Progress & Alignment
    GuidedJournalQuestionSetsTableData(
      id: 'qs_weekly_retrospection',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Progress & Alignment',
      questions: _encodeQuestions([
        'What were your biggest wins or moments of progress this week?',
        'What didn\u2019t go as planned, and what can you take away from it?',
        'When did you feel most energized this week, and when did you feel most drained?',
        'How well did your actions this week align with what actually matters to you?',
        'What is one thing you want to do differently next week?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.general,
    ),

    // 26. Patterns & Habits
    GuidedJournalQuestionSetsTableData(
      id: 'qs_weekly_retrospection_patterns',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Patterns & Habits',
      questions: _encodeQuestions([
        'What habits or routines served you well this week?',
        'What patterns did you notice that are not serving you - things you keep doing even though they don\u2019t help?',
        'What triggered your best and worst moments this week?',
        'What is one habit you want to strengthen or introduce, and what small step would start it?',
        'Looking at your week overall, what would you rate your satisfaction and why?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.general,
    ),

    // 27. Emotional Terrain
    GuidedJournalQuestionSetsTableData(
      id: 'qs_weekly_retrospection_emotional',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Emotional Terrain',
      questions: _encodeQuestions([
        'What was the emotional tone of this week - if it had a color or weather, what would it be?',
        'When did you feel most like yourself this week?',
        'What caused you stress or worry, and how did you cope with it?',
        'What brought you unexpected joy, relief, or comfort?',
        'What do you need emotionally heading into next week?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.general,
    ),

    // 28. Relationships & Support
    GuidedJournalQuestionSetsTableData(
      id: 'qs_weekly_retrospection_relationships',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Relationships & Support',
      questions: _encodeQuestions([
        'Which relationships got your best attention this week, and which were neglected?',
        'What is the most meaningful conversation you had this week?',
        'Did you ask for or receive help this week? How did that feel?',
        'Is there any unspoken tension or appreciation you are carrying from this week?',
        'Who do you want to prioritize connecting with next week?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.general,
    ),

    // 29. Effectiveness & Systems
    GuidedJournalQuestionSetsTableData(
      id: 'qs_weekly_retrospection_effectiveness',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Effectiveness & Systems',
      questions: _encodeQuestions([
        'What did you accomplish this week that moved your goals meaningfully forward?',
        'Where did you spend time that, in hindsight, was not worth it?',
        'What systems, tools, or routines helped you be effective this week?',
        'What felt harder than it should have been - is there a way to make it easier next time?',
        'What is the most important lesson from this week that you don\u2019t want to forget?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['week']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.general,
    ),

    // Monthly retrospection (3 Variations)

    // 30. Pride & Wisdom
    GuidedJournalQuestionSetsTableData(
      id: 'qs_monthly_retrospection',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Pride & Wisdom',
      questions: _encodeQuestions([
        'What are you most proud of from this past month?',
        'What goals or intentions did you set at the start of the month, and how did they play out?',
        'What surprised you this month - something unexpected that happened or something you learned about yourself?',
        'What relationships or connections were meaningful to you this month?',
        'If you could give your beginning-of-the-month self one piece of advice, what would it be?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['month']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.general,
    ),

    // 31. Story & Meaning
    GuidedJournalQuestionSetsTableData(
      id: 'qs_monthly_retrospection_narrative',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Story & Meaning',
      questions: _encodeQuestions([
        'If this month were a chapter in your life story, what would you title it?',
        'What was the central struggle or tension of this month, and how did you navigate it?',
        'What moment from this month do you most want to remember?',
        'How did this month change you, even in small ways?',
        'What unfinished threads from this month do you want to carry intentionally into the next?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['month']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.general,
    ),

    // 32. Needs & Fulfillment
    GuidedJournalQuestionSetsTableData(
      id: 'qs_monthly_retrospection_needs',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Needs & Fulfillment',
      questions: _encodeQuestions([
        'How fulfilled did you feel this month - and what contributed most to that feeling?',
        'Which of your needs were well-met this month (connection, achievement, rest, creativity, adventure)?',
        'Where did you feel depleted, and what was missing?',
        'What did you do for yourself this month that you\u2019re glad you did?',
        'Heading into next month, what do you need more of and what do you need less of?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['month']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.general,
    ),

    // Yearly retrospection (2 Variations)

    // 33. Defining Moments
    GuidedJournalQuestionSetsTableData(
      id: 'qs_yearly_retrospection',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Defining Moments',
      questions: _encodeQuestions([
        'What were the defining moments of this year - the experiences that shaped who you are now?',
        'What are you most grateful for from this past year?',
        'What was the hardest thing you went through, and how did it change you?',
        'In what ways have you grown as a person this year?',
        'What do you want to carry forward into next year, and what do you want to leave behind?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['year']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.general,
    ),

    // 34. Evolution & Wisdom
    GuidedJournalQuestionSetsTableData(
      id: 'qs_yearly_retrospection_evolution',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Evolution & Wisdom',
      questions: _encodeQuestions([
        'Who were you at the start of this year, and who are you now? What changed?',
        'What relationships deepened, began, or ended this year - and what did they mean to you?',
        'What is the most important thing you learned about yourself this year?',
        'What risks did you take this year, and what came of them?',
        'What advice would you give someone about to live the year you just lived?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes(['year']),
      isForPlanning: false,
      isForReflection: true,
      retrospectionCategory: RetrospectionCategory.general,
    ),
  ];
}
