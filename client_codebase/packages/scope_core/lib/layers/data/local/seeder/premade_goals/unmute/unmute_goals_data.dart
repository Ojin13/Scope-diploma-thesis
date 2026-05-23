import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/unmute/unmute_ids.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

class UnmuteGoalsData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  static List<PremadeGoalsTableData> goals = [
    // Root container
    PremadeGoalsTableData(
      id: UnmuteIds.root,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Unmute',
      description:
          'You did not lose the ability to talk to people. You just stopped '
          'practicing. Three weeks of small daily reps to get your voice back, '
          'get comfortable starting conversations with strangers, and learn how '
          'to keep them going once they start. Nothing fake, no scripts, no '
          'manipulation tactics. Just you, trained back into someone who speaks '
          'up.',
      difficulty: 4,
      timePeriodType: TimePeriodType.week,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      imagePath: 'lib/app/assets/images/goals/goal_unmute.png',
      timePeriodOffset: 0,
      sortOrder: 0,
      numberOfUsers: 0,
    ),

    // Week 1: take up space
    PremadeGoalsTableData(
      id: UnmuteIds.w1,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Take Up Space',
      description:
          'Before you can start conversations with strangers, you need to '
          'stop whispering when you order coffee. This week is voice, eye '
          'contact, and physical presence - the foundation that most people '
          'skip. By the end of the week you will notice how much of your '
          'social hesitation was actually just being quiet enough to be missed.',
      difficulty: 3,
      timePeriodType: TimePeriodType.week,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: false,
      imagePath: 'lib/app/assets/images/goals/goal_take_space.png',
      parentPremadeGoalId: UnmuteIds.root,
      timePeriodOffset: 0,
      sortOrder: 0,
      premadeDungeonId: UnmuteIds.dungeonSilence,
      numberOfUsers: 0,
    ),

    // Week 1 Day Containers
    PremadeGoalsTableData(
      id: UnmuteIds.w1d1,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Sound Check',
      description:
          'Discover your speaking volume baseline and adjust it in one real '
          'interaction. Takes under 5 minutes.',
      difficulty: 3,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w1,
      timePeriodOffset: 0,
      sortOrder: 0,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: UnmuteIds.w1d2,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Locked In',
      description:
          'Train eye contact as a deliberate skill. Most social hesitation '
          'starts with breaking gaze too early.',
      difficulty: 3,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w1,
      timePeriodOffset: 1,
      sortOrder: 1,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: UnmuteIds.w1d3,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Steady Signal',
      description:
          'Adjust your speaking pace. Rushing words signals nervousness. '
          'Slowing down signals composure.',
      difficulty: 3,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w1,
      timePeriodOffset: 2,
      sortOrder: 2,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: UnmuteIds.w1d4,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Full Frame',
      description:
          'Posture shapes how others see you and how you feel. Today you fix '
          'the physical side of presence.',
      difficulty: 3,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w1,
      timePeriodOffset: 3,
      sortOrder: 3,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: UnmuteIds.w1d5,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Open Frequency',
      description:
          'Your first stranger interactions. Just greetings - not '
          'conversations. Five hellos and one real exchange with a service '
          'worker.',
      difficulty: 3,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w1,
      timePeriodOffset: 4,
      sortOrder: 4,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: UnmuteIds.w1d6,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Full Broadcast',
      description:
          'Combine everything from this week into one day. Volume, eye '
          'contact, pace, posture, and greeting strangers - all at once.',
      difficulty: 3,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w1,
      timePeriodOffset: 5,
      sortOrder: 5,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: UnmuteIds.w1d7,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Transmission Log',
      description:
          'Review your progress and set your intention for Week 2. Next week '
          'you start initiating conversations with strangers.',
      difficulty: 3,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w1,
      timePeriodOffset: 6,
      sortOrder: 6,
      numberOfUsers: 0,
    ),

    // Week 2: first contact
    PremadeGoalsTableData(
      id: UnmuteIds.w2,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'First Contact',
      description:
          'Now you make first contact with strangers. Not because you need '
          'something from them. Because initiating is a skill and you have '
          'stopped training it. Each day is one specific kind of rep, '
          'graduated from near-nothing to a real exchange. The goal is the '
          'initiation, not the outcome. If they give a one-word answer and '
          'walk away, you still completed the rep.',
      difficulty: 4,
      timePeriodType: TimePeriodType.week,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: false,
      imagePath: 'lib/app/assets/images/goals/goal_contact.png',
      parentPremadeGoalId: UnmuteIds.root,
      timePeriodOffset: 1,
      sortOrder: 1,
      premadeDungeonId: UnmuteIds.dungeonWall,
      numberOfUsers: 0,
    ),

    // Week 2 Day Containers
    PremadeGoalsTableData(
      id: UnmuteIds.w2d1,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Ping',
      description:
          'Your first stranger initiations. Ask three people a simple '
          'question. The ask is the rep - the answer is irrelevant.',
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w2,
      timePeriodOffset: 0,
      sortOrder: 0,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: UnmuteIds.w2d2,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Signal Flare',
      description:
          'Give one genuine compliment about something specific a stranger '
          "chose. Then keep yesterday's reps going.",
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w2,
      timePeriodOffset: 1,
      sortOrder: 1,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: UnmuteIds.w2d3,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Open Channel',
      description:
          'Move past logistics into genuine curiosity. Ask one stranger a '
          'question that invites a real answer.',
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w2,
      timePeriodOffset: 2,
      sortOrder: 2,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: UnmuteIds.w2d4,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Hold the Line',
      description:
          'Start one conversation that lasts longer than a single exchange. '
          'The follow-up question is the skill.',
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w2,
      timePeriodOffset: 3,
      sortOrder: 3,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: UnmuteIds.w2d5,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Countercurrent',
      description:
          'Practice asserting your perspective. Disagree with something you '
          'disagree with. Tell a short story. Stop defaulting to agreement '
          'and silence.',
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w2,
      timePeriodOffset: 4,
      sortOrder: 4,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: UnmuteIds.w2d6,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Full Sweep',
      description:
          'High rep day. Ten interactions with strangers beyond a '
          'transaction. Prove to yourself that the friction has dropped.',
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w2,
      timePeriodOffset: 5,
      sortOrder: 5,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: UnmuteIds.w2d7,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Field Notes',
      description:
          'Count your initiations, identify your best conversation, and '
          'preview what Week 3 will build.',
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w2,
      timePeriodOffset: 6,
      sortOrder: 6,
      numberOfUsers: 0,
    ),

    // Week 3: the long game
    PremadeGoalsTableData(
      id: UnmuteIds.w3,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Long Game',
      description:
          'Starting a conversation is one skill. Playing the long game - '
          'keeping it alive past the first exchange - is another. This week '
          'you build the continuation muscle. Follow-up questions that are '
          'not forced, short stories that make you interesting, graceful '
          'exits that leave a good impression. By the end you will have had '
          'real conversations with strangers that went somewhere.',
      difficulty: 4,
      timePeriodType: TimePeriodType.week,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: false,
      imagePath: 'lib/app/assets/images/goals/goal_long_journey.png',
      parentPremadeGoalId: UnmuteIds.root,
      timePeriodOffset: 2,
      sortOrder: 2,
      premadeDungeonId: UnmuteIds.dungeonKept,
      numberOfUsers: 0,
    ),

    // Week 3 Day Containers
    PremadeGoalsTableData(
      id: UnmuteIds.w3d1,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Thread',
      description:
          'In every conversation today, ask at least one follow-up question. '
          'This single behavior transforms how people experience talking to '
          'you.',
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w3,
      timePeriodOffset: 0,
      sortOrder: 0,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: UnmuteIds.w3d2,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Open Hand',
      description:
          'Practice reciprocal self-disclosure. Share something real about '
          'yourself without being asked.',
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w3,
      timePeriodOffset: 1,
      sortOrder: 1,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: UnmuteIds.w3d3,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Campfire',
      description:
          'Practice telling a short story in conversation. Stories are how '
          'people become interesting to talk to.',
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w3,
      timePeriodOffset: 2,
      sortOrder: 2,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: UnmuteIds.w3d4,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Below the Surface',
      description:
          'Move one level below surface small talk. Ask something you are '
          'genuinely curious about. Have one real conversation today.',
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w3,
      timePeriodOffset: 3,
      sortOrder: 3,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: UnmuteIds.w3d5,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Clean Exit',
      description:
          'Practice ending conversations deliberately. A clean exit is a '
          'social skill most people never learn.',
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w3,
      timePeriodOffset: 4,
      sortOrder: 4,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: UnmuteIds.w3d6,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Proving Ground',
      description:
          'One full conversation using everything you have learned. Then '
          'reflect on how far you have come.',
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w3,
      timePeriodOffset: 5,
      sortOrder: 5,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: UnmuteIds.w3d7,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Unmuted',
      description:
          'Two real conversations with strangers. Then reread your Week 1 '
          'statement and decide what stays in your life after this goal ends.',
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.social,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: UnmuteIds.w3,
      timePeriodOffset: 6,
      sortOrder: 6,
      numberOfUsers: 0,
    ),
  ];
}
