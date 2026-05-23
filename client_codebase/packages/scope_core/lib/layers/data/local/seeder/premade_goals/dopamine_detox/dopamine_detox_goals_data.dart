import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/dopamine_detox/dopamine_detox_ids.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

class DopamineDetoxGoalsData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  static List<PremadeGoalsTableData> goals = [
    // Root container
    PremadeGoalsTableData(
      id: DopamineDetoxIds.root,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Dopamine Detox',
      description:
          'Thirty days to reclaim your attention from the pull of constant '
          'stimulation. This is not about willpower - it is about systematically '
          'rewiring how your brain responds to boredom, discomfort, and idle time. '
          'Each week strips away another layer of compulsive behavior and replaces '
          'it with something real. By the end you will have hard proof that your '
          'focus, mood, and sense of control have fundamentally changed. This is '
          'the hardest goal in the library. It is also the one with the highest '
          'return.',
      difficulty: 5,
      timePeriodType: TimePeriodType.week,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      imagePath: 'lib/app/assets/images/goals/goal_dopamine.png',
      timePeriodOffset: 0,
      sortOrder: 0,
      numberOfUsers: 0,
    ),

    // Week 1: detachment
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w1,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Detachment',
      description:
          'This week you measure the damage and take your first real actions '
          'to interrupt the cycle. You will track every compulsive phone pickup, '
          'identify your specific triggers, and start replacing automatic '
          'stimulation with deliberate alternatives. It will feel uncomfortable '
          'almost immediately - that discomfort is the signal that the '
          'intervention is working. Your habits this week train soldiers that will '
          'fight for you in the first dungeon.',
      difficulty: 4,
      timePeriodType: TimePeriodType.week,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: false,
      imagePath: 'lib/app/assets/images/goals/goal_detachment.png',
      parentPremadeGoalId: DopamineDetoxIds.root,
      timePeriodOffset: 0,
      sortOrder: 0,
      premadeDungeonId: DopamineDetoxIds.dungeonScrollPit,
      numberOfUsers: 0,
    ),

    // Week 1 Day Containers
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w1d1,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Ground Zero',
      description:
          'Measure the damage, strip the first layer, and declare the terms. '
          'By the end of today your phone will already be different.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w1,
      timePeriodOffset: 0,
      sortOrder: 0,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w1d2,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Recon',
      description:
          'Identify the specific moments and emotions that trigger compulsive '
          'phone use. You cannot change what you cannot see.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w1,
      timePeriodOffset: 1,
      sortOrder: 1,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w1d3,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'First Silence',
      description:
          'Your first extended screen-free block. Face the discomfort directly '
          'and notice what happens on the other side of it.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w1,
      timePeriodOffset: 2,
      sortOrder: 2,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w1d4,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Arsenal',
      description:
          'Build your list of screen-free alternatives. You cannot remove a '
          'behavior without replacing it.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w1,
      timePeriodOffset: 3,
      sortOrder: 3,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w1d5,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Dark Mode',
      description:
          'Your first fully screen-free evening. Replace the entire '
          'post-dinner window with analog alternatives.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w1,
      timePeriodOffset: 4,
      sortOrder: 4,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w1d6,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Long Quiet',
      description:
          'Extend your screen-free window. Push into the discomfort zone and '
          'practice sitting with nothing to do.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w1,
      timePeriodOffset: 5,
      sortOrder: 5,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w1d7,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Field Report',
      description:
          'Review everything from this week. Identify what is working and '
          'what your brain is still fighting.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w1,
      timePeriodOffset: 6,
      sortOrder: 6,
      numberOfUsers: 0,
    ),

    // Week 2: the wasteland
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w2,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Wasteland',
      description:
          'You stripped away the easy defaults last week. Now you train the '
          'skill that makes everything else possible - the ability to be bored '
          'without reaching for stimulation. Each day extends your tolerance. '
          'Morning routines go screen-free. Focus blocks get longer. Social time '
          'goes phoneless. By the end of this week, you should be able to sit with '
          'nothing for 20 minutes without crawling out of your skin. That is a '
          'superpower most people will never develop.',
      difficulty: 5,
      timePeriodType: TimePeriodType.week,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: false,
      imagePath: 'lib/app/assets/images/goals/goal_wasteland.png',
      parentPremadeGoalId: DopamineDetoxIds.root,
      timePeriodOffset: 1,
      sortOrder: 1,
      premadeDungeonId: DopamineDetoxIds.dungeonFeed,
      numberOfUsers: 0,
    ),

    // Week 2 Day Containers
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w2d1,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Dawn Patrol',
      description:
          'Start the day on your own terms. No screens for the first 60 '
          'minutes after waking.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w2,
      timePeriodOffset: 0,
      sortOrder: 0,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w2d2,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Sit',
      description:
          'Extend your ability to sit with nothing. Twenty minutes with no '
          'input, no activity, no escape.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w2,
      timePeriodOffset: 1,
      sortOrder: 1,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w2d3,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: "No Man's Land",
      description:
          'Take back the in-between moments. Commutes, waiting rooms, and '
          'queues become practice grounds.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w2,
      timePeriodOffset: 2,
      sortOrder: 2,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w2d4,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Locked In',
      description:
          'Your longest focus block yet. Test what your attention can do now '
          'that it has been recovering for almost two weeks.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w2,
      timePeriodOffset: 3,
      sortOrder: 3,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w2d5,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Open Channel',
      description:
          'Have a real conversation without any device present. Reconnect '
          'with what undistracted human interaction feels like.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w2,
      timePeriodOffset: 4,
      sortOrder: 4,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w2d6,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Lights Out',
      description:
          'Second full screen-free evening. This time you know the playbook '
          '- execute it and extend it.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w2,
      timePeriodOffset: 5,
      sortOrder: 5,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w2d7,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Midpoint',
      description:
          'You are halfway through the hardest goal in the library. Take '
          'stock of what has changed and prepare for the crucible.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w2,
      timePeriodOffset: 6,
      sortOrder: 6,
      numberOfUsers: 0,
    ),

    // Week 3: the crucible
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w3,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Crucible',
      description:
          'This is the hardest week. You have spent two weeks building '
          'tolerance. Now you push into genuinely uncomfortable territory. Extended '
          'periods of minimal stimulation. Full mornings and evenings without '
          'screens. A day designed to simulate monastic simplicity. This is where '
          'most people would quit. It is also where the deepest neurological '
          "recalibration happens. Anna Lembke's research shows that the third and "
          "fourth weeks of abstinence are when the brain's reward system completes "
          'its reset. Push through and you will come out the other side with a '
          'fundamentally different baseline.',
      difficulty: 5,
      timePeriodType: TimePeriodType.week,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: false,
      imagePath: 'lib/app/assets/images/goals/goal_crucible.png',
      parentPremadeGoalId: DopamineDetoxIds.root,
      timePeriodOffset: 2,
      sortOrder: 2,
      premadeDungeonId: DopamineDetoxIds.dungeonVoid,
      numberOfUsers: 0,
    ),

    // Week 3 Day Containers
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w3d1,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Severed Line',
      description:
          'Extend the morning screen-free window to 90 minutes. Add '
          'meditation to the routine.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w3,
      timePeriodOffset: 0,
      sortOrder: 0,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w3d2,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Endurance Test',
      description:
          'Push your sustained attention to a new personal record. Test what '
          'your recalibrating brain can do.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w3,
      timePeriodOffset: 1,
      sortOrder: 1,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w3d3,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Monastery Day',
      description:
          'A day of deliberate simplicity. Use your phone only for calls and '
          'navigation. Everything else is analog.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w3,
      timePeriodOffset: 2,
      sortOrder: 2,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w3d4,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Restoration',
      description:
          'Use nature as an attention restoration tool. Extended time '
          'outdoors without any technology.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w3,
      timePeriodOffset: 3,
      sortOrder: 3,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w3d5,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Forge',
      description:
          'Channel the empty space into something creative. Discover what '
          'your mind produces when there is nothing to consume.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w3,
      timePeriodOffset: 4,
      sortOrder: 4,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w3d6,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Long March',
      description:
          'Twelve consecutive hours without your phone. The peak challenge '
          'of the entire goal.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w3,
      timePeriodOffset: 5,
      sortOrder: 5,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w3d7,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'After Action',
      description:
          'The hardest week is behind you. Assess what changed and prepare '
          'for the final phase - intentional reintroduction.',
      difficulty: 5,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w3,
      timePeriodOffset: 6,
      sortOrder: 6,
      numberOfUsers: 0,
    ),

    // Week 4: reclamation
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w4,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Reclamation',
      description:
          'The reset is nearly complete. This week you rebuild your digital '
          'life intentionally - bringing back only what genuinely serves you and '
          'leaving the rest behind. This is not about going back to how things were '
          'with a few tweaks. It is about designing a new relationship with '
          'technology from scratch, using everything you learned about yourself '
          'over the past three weeks. You decide what earns a place in your life. '
          'Everything else stays deleted.',
      difficulty: 4,
      timePeriodType: TimePeriodType.week,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: false,
      imagePath: 'lib/app/assets/images/goals/goal_reclamation.png',
      parentPremadeGoalId: DopamineDetoxIds.root,
      timePeriodOffset: 3,
      sortOrder: 3,
      premadeDungeonId: DopamineDetoxIds.dungeonAlgorithm,
      numberOfUsers: 0,
    ),

    // Week 4 Day Containers
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w4d1,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Salvage',
      description:
          'Audit every app, platform, and digital habit you had before the '
          'detox. Decide what earns its way back.',
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w4,
      timePeriodOffset: 0,
      sortOrder: 0,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w4d2,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'First Contact',
      description:
          'Bring back one tool from your list. Use it with rules and notice '
          'how it feels with a reset brain.',
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w4,
      timePeriodOffset: 1,
      sortOrder: 1,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w4d3,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Terms of Engagement',
      description:
          'Formalize the rules for your new digital life. Write a contract '
          'with yourself that defines how technology fits in.',
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w4,
      timePeriodOffset: 2,
      sortOrder: 2,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w4d4,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Trial by Fire',
      description:
          'Test your new rules under pressure. A busy, stressful day '
          'reveals whether your systems hold.',
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w4,
      timePeriodOffset: 3,
      sortOrder: 3,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w4d5,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Verdict',
      description:
          'The biggest decision of the detox: what role does social media '
          'play in your life going forward?',
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w4,
      timePeriodOffset: 4,
      sortOrder: 4,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w4d6,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'New Order',
      description:
          'Solidify the permanent changes. Lock in the rules, habits, and '
          'systems that will outlast this goal.',
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w4,
      timePeriodOffset: 5,
      sortOrder: 5,
      numberOfUsers: 0,
    ),
    PremadeGoalsTableData(
      id: DopamineDetoxIds.w4d7,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Proving Ground',
      description:
          'Thirty days complete. Compare everything, measure the change, '
          'and choose what comes next.',
      difficulty: 4,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.mindfulness,
      allowUnorderedCompletion: false,
      isContainer: true,
      parentPremadeGoalId: DopamineDetoxIds.w4,
      timePeriodOffset: 6,
      sortOrder: 6,
      numberOfUsers: 0,
    ),
  ];
}
