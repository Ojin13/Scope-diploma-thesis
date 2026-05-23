import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/awakening/awakening_ids.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

class AwakeningGoalsData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  static List<PremadeGoalsTableData> goals = [
    // Root container
    PremadeGoalsTableData(
      id: AwakeningIds.root,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Awakening',
      description:
          'Two weeks to get a clear read on where you stand and start '
          'building from there. Every day mixes measuring and doing - you collect '
          'real data on your time, body, focus, and connections, then immediately '
          'act on it. Think of this as your starting zone. By the end you will '
          'have hard numbers, real progress, and a clear direction for what to '
          'level up next.',
      difficulty: 2,
      timePeriodType: TimePeriodType.week,
      categoryType: GoalCategoryType.health,
      allowUnorderedCompletion: false,
      isContainer: true,
      imagePath: 'lib/app/assets/images/goals/goal_awakening.png',
      timePeriodOffset: 0,
      sortOrder: 0,
      numberOfUsers: 0,
    ),

    // Week 1: recon
    PremadeGoalsTableData(
      id: AwakeningIds.w1,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Recon',
      description:
          'This week you check your stats. Screen time, physical capacity, '
          'time allocation, focus, social connections - measured honestly for the first '
          'time. But this is not just an audit. Every day you measure something and '
          'then take action on it. Your habits are also training soldiers that will '
          "fight for you in this week's dungeon. By the end you will have a full "
          'baseline, real progress, and your first battle behind you.',
      difficulty: 2,
      timePeriodType: TimePeriodType.week,
      categoryType: GoalCategoryType.health,
      allowUnorderedCompletion: false,
      isContainer: false,
      imagePath: 'lib/app/assets/images/goals/goal_recon.png',
      parentPremadeGoalId: AwakeningIds.root,
      timePeriodOffset: 0,
      sortOrder: 0,
      premadeDungeonId: AwakeningIds.dungeonFog,
      numberOfUsers: 0,
    ),

    // Week 1 Day Containers
    PremadeGoalsTableData(
      id: AwakeningIds.w1d1,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'First Light',
      description:
          'Define where you are headed, set your commitments, and establish '
          'your first baseline. Everything starts here.',
      difficulty: 2,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.health,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: AwakeningIds.w1,
      timePeriodOffset: 0,
      sortOrder: 0,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: AwakeningIds.w1d2,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Breaking Static',
      description:
          'Get your body moving and notice how it changes your energy. '
          'Start building your movement preference list.',
      difficulty: 2,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.health,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: AwakeningIds.w1,
      timePeriodOffset: 1,
      sortOrder: 1,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: AwakeningIds.w1d3,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Signal and Noise',
      description:
          'Audit your screen time, take your first action to reclaim '
          'attention, and test your focus baseline.',
      difficulty: 2,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.health,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: AwakeningIds.w1,
      timePeriodOffset: 2,
      sortOrder: 2,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: AwakeningIds.w1d4,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Open Channel',
      description:
          'Reach out to someone and have a real conversation. Small '
          'social actions have outsized effects.',
      difficulty: 2,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.health,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: AwakeningIds.w1,
      timePeriodOffset: 3,
      sortOrder: 3,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: AwakeningIds.w1d5,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Inner Compass',
      description:
          'Track your energy and mood throughout the day. Start noticing '
          'the connection between what you do and how you feel.',
      difficulty: 2,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.health,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: AwakeningIds.w1,
      timePeriodOffset: 4,
      sortOrder: 4,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: AwakeningIds.w1d6,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Lock In',
      description:
          'Push your focus further with a longer session and your '
          'distraction countermeasure. Audit how you spend your time.',
      difficulty: 2,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.health,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: AwakeningIds.w1,
      timePeriodOffset: 5,
      sortOrder: 5,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: AwakeningIds.w1d7,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Field Report',
      description:
          'Review everything you collected this week. Identify your '
          'biggest lever for change heading into Week 2.',
      difficulty: 2,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.health,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: AwakeningIds.w1,
      timePeriodOffset: 6,
      sortOrder: 6,
      numberOfUsers: 0,
    ),

    // Week 2: the build
    PremadeGoalsTableData(
      id: AwakeningIds.w2,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Build',
      description:
          'You have the data. Now you build systems. Each day takes '
          'something you measured last week and turns it into a repeatable action. '
          'Morning structure, focus blocks, digital boundaries, stretching, social '
          'commitments. Think of this as assembling your first real toolkit - both '
          'for your daily routine and for your full soldier formation heading into '
          'the final dungeon.',
      difficulty: 3,
      timePeriodType: TimePeriodType.week,
      categoryType: GoalCategoryType.health,
      allowUnorderedCompletion: false,
      isContainer: false,
      imagePath: 'lib/app/assets/images/goals/goal_the_build.png',
      parentPremadeGoalId: AwakeningIds.root,
      timePeriodOffset: 1,
      sortOrder: 1,
      premadeDungeonId: AwakeningIds.dungeonHaze,
      numberOfUsers: 0,
    ),

    // Week 2 Day Containers
    PremadeGoalsTableData(
      id: AwakeningIds.w2d1,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Base Camp',
      description:
          'Build your morning routine, set your first priority, and '
          'reclaim your notifications. Your daily system starts here.',
      difficulty: 3,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.health,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: AwakeningIds.w2,
      timePeriodOffset: 0,
      sortOrder: 0,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: AwakeningIds.w2d2,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Raise the Bar',
      description:
          'Test your morning sequence, push harder on exercise, and '
          'run the plan-execute cycle for the first time.',
      difficulty: 3,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.health,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: AwakeningIds.w2,
      timePeriodOffset: 1,
      sortOrder: 1,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: AwakeningIds.w2d3,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Signal Boost',
      description:
          'Set hard limits on your time-sink apps and compare your '
          'screen time to Week 1. See if the changes are working.',
      difficulty: 3,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.health,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: AwakeningIds.w2,
      timePeriodOffset: 2,
      sortOrder: 2,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: AwakeningIds.w2d4,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Long Focus',
      description:
          'Your longest focus block yet. Plan it, execute it, and '
          'compare your focus growth since Day 3 of Week 1.',
      difficulty: 3,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.health,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: AwakeningIds.w2,
      timePeriodOffset: 3,
      sortOrder: 3,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: AwakeningIds.w2d5,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'New Terrain',
      description:
          'Spend 20 minutes on something you have been putting off. '
          'Prove that starting is the actual hard part.',
      difficulty: 3,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.health,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: AwakeningIds.w2,
      timePeriodOffset: 4,
      sortOrder: 4,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: AwakeningIds.w2d6,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Rally Point',
      description:
          'Follow up on your Week 1 outreach, make real plans to see '
          'someone, and do something for someone else.',
      difficulty: 3,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.health,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: AwakeningIds.w2,
      timePeriodOffset: 5,
      sortOrder: 5,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: AwakeningIds.w2d7,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Proving Ground',
      description:
          'Retest your push-ups, compare your screen time, reread your '
          'Day 1 commitments, and choose what comes next.',
      difficulty: 3,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.health,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: AwakeningIds.w2,
      timePeriodOffset: 6,
      sortOrder: 6,
      numberOfUsers: 0,
    ),
  ];
}
