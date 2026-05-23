import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';

class DefaultPremadeHabitsData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  static List<PremadeHabitsTableData> predefinedHabits = [
    // Fitness (14 habits)

    // 1. Go for a run
    PremadeHabitsTableData(
      id: 'premade_habit_run',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Go for a run',
      description:
          'Running is one of the most efficient ways to build cardiovascular fitness - all you need is shoes and a door. It improves heart health, boosts mood through endorphin release, and builds stamina that carries over into everything else. Start with whatever distance feels manageable and build from there. Consistency matters more than speed.',
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly3TimesAllWeekId,
      iconCode: 'running',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.fitness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statStrength: 3,
      statVitality: 2,
    ),

    // 2. Do a bodyweight workout
    PremadeHabitsTableData(
      id: 'premade_habit_bodyweight_workout',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Do a bodyweight workout',
      description:
          "Push-ups, pull-ups, squats, dips - no gym membership required. Bodyweight training builds functional strength that translates directly to real-life movement and athleticism. It's the most accessible form of strength training and you can do it anywhere. Perfect for days when you can't make it to the gym or when you're traveling.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly3TimesAllWeekId,
      iconCode: 'accessibility',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.fitness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statStrength: 4,
      statVitality: 1,
    ),

    // 3. Go to the gym
    PremadeHabitsTableData(
      id: 'premade_habit_gym',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Go to the gym',
      description:
          "Whether you're lifting weights, using machines, or doing a mix, showing up consistently is what separates people who get results from people who don't. The gym gives you access to progressive overload that's hard to replicate at home. Most of the results come from simply not skipping sessions. Find a program, trust the process, and let the weeks add up.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly4TimesAllWeekId,
      iconCode: 'workout',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.fitness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statStrength: 3,
      statVitality: 2,
    ),

    // 4. Go for a walk
    PremadeHabitsTableData(
      id: 'premade_habit_walk',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Go for a walk',
      description:
          "Walking is the most underrated form of exercise. It reduces stress, improves cardiovascular health, aids digestion, and gives your brain space to process things. You don't need special gear or a plan - just step outside. Even 20-30 minutes makes a measurable difference in how you feel for the rest of the day.",
      isBadHabit: false,
      acceptedUnitType: UnitType.time,
      unitId: DefaultDbData.unitMinuteId,
      intervalId: DefaultDbData.intervalDaily30MinutesAllWeekId,
      iconCode: 'walking',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.fitness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 3,
      statClarity: 2,
    ),

    // 5. Do a stretching routine
    PremadeHabitsTableData(
      id: 'premade_habit_stretching',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Do a stretching routine',
      description:
          "If you sit at a desk all day or train hard, your muscles are tighter than you think. A regular stretching routine prevents injuries, reduces chronic pain, and improves your range of motion over time. It doesn't need to be complicated - 10-15 minutes focusing on hips, hamstrings, and shoulders goes a long way. Your 40-year-old self will thank you.",
      isBadHabit: false,
      acceptedUnitType: UnitType.time,
      unitId: DefaultDbData.unitMinuteId,
      intervalId: DefaultDbData.intervalDaily15MinutesAllWeekId,
      iconCode: 'stretching',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.fitness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 3,
      statStrength: 2,
    ),

    // 6. Practice yoga
    PremadeHabitsTableData(
      id: 'premade_habit_yoga',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Practice yoga',
      description:
          "Yoga combines flexibility, balance, and strength in a way most other workouts miss entirely. It's also one of the few physical practices that directly reduces stress and improves mental clarity. You don't have to be flexible to start - that's literally the point. Even a basic 20-30 minute flow makes a noticeable difference in how your body feels day to day.",
      isBadHabit: false,
      acceptedUnitType: UnitType.time,
      unitId: DefaultDbData.unitMinuteId,
      intervalId: DefaultDbData.intervalDaily30MinutesAllWeekId,
      iconCode: 'yoga',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.fitness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 2,
      statClarity: 3,
    ),

    // 7. Go swimming
    PremadeHabitsTableData(
      id: 'premade_habit_swimming',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Go swimming',
      description:
          "Swimming is a full-body workout that's easy on your joints. It builds cardiovascular endurance, upper body strength, and lung capacity simultaneously. It's one of the few exercises you can do hard without beating up your knees and back. If you have access to a pool, it's one of the best things you can add to your routine.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly2TimesAllWeekId,
      iconCode: 'swimming',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.fitness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statStrength: 2,
      statVitality: 3,
    ),

    // 8. Go cycling
    PremadeHabitsTableData(
      id: 'premade_habit_cycling',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Go cycling',
      description:
          "Cycling builds leg strength and cardiovascular fitness while being significantly easier on your joints than running. It doubles as transportation, which means you can get your exercise done during your commute. Whether it's a road bike, mountain bike, or stationary bike - the cardiovascular benefits are real and they compound over time.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly3TimesAllWeekId,
      iconCode: 'cycling',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.fitness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statStrength: 2,
      statVitality: 3,
    ),

    // 9. Jump rope
    PremadeHabitsTableData(
      id: 'premade_habit_jump_rope',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Jump rope',
      description:
          r"Ten minutes of jump rope burns roughly the same calories as 30 minutes of jogging - it's absurdly efficient. It improves coordination, footwork, and cardiovascular fitness all at once. The barrier to entry is a $10 rope and a small patch of floor space. Start with 30-second intervals and work up from there.",
      isBadHabit: false,
      acceptedUnitType: UnitType.time,
      unitId: DefaultDbData.unitMinuteId,
      intervalId: DefaultDbData.intervalDaily10MinutesAllWeekId,
      iconCode: 'jumpRope',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.fitness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statStrength: 3,
      statVitality: 2,
    ),

    // 10. Do a core workout
    PremadeHabitsTableData(
      id: 'premade_habit_core_workout',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Do a core workout',
      description:
          'Your core is the foundation of every movement you make - lifting, running, even standing up straight. A strong core prevents lower back pain, improves posture, and makes you more stable in every other exercise. Planks, dead bugs, and hanging leg raises are more effective than hundreds of crunches. You can get a solid core session done in 15 minutes.',
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly3TimesAllWeekId,
      iconCode: 'heartPulse',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.fitness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statStrength: 4,
      statVitality: 1,
    ),

    // 11. Do a HIIT session
    PremadeHabitsTableData(
      id: 'premade_habit_hiit',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Do a HIIT session',
      description:
          "High-intensity interval training alternates between short bursts of all-out effort and brief rest periods. It's brutally effective for fat loss and cardiovascular fitness, and a solid session takes 20-30 minutes. The afterburn effect means your metabolism stays elevated for hours after. Not every workout needs to be HIIT, but 2-3 sessions a week alongside your other training is a strong combo.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly3TimesAllWeekId,
      iconCode: 'workout',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.fitness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statStrength: 3,
      statVitality: 2,
    ),

    // 12. Log your workout
    PremadeHabitsTableData(
      id: 'premade_habit_log_workout',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Log your workout',
      description:
          "What gets measured gets managed. Tracking your sets, reps, and weights lets you see exactly whether you're progressing or just spinning your wheels. It takes 30 seconds between sets and it's the difference between guessing and knowing. After a few months of logs, you'll have a clear picture of what works for your body and what doesn't.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'checklist',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.fitness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: 3,
      statIntelligence: 2,
    ),

    // 13. Go for a hike
    PremadeHabitsTableData(
      id: 'premade_habit_hike',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Go for a hike',
      description:
          "Hiking combines exercise with nature exposure - two things that independently improve mental and physical health. The uneven terrain builds stabilizer muscles and ankle strength that flat-ground walking doesn't. It's also one of those activities where the difficulty scales naturally with the trail you choose. Even an easy trail gets you outside and moving.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly1TimesAllWeekId,
      iconCode: 'hiking',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.fitness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 3,
      statClarity: 2,
    ),

    // 14. Do push-ups
    PremadeHabitsTableData(
      id: 'premade_habit_push_ups',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Do push-ups',
      description:
          "Push-ups are the most fundamental upper body exercise - they work your chest, shoulders, triceps, and core simultaneously. Doing them daily builds a base of pressing strength and muscular endurance that carries over to everything else. Start wherever you are, even if that's 5 reps. Add one rep per week and in a year you won't recognize yourself.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'accessibility',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.fitness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statStrength: 5,
    ),

    // Work (10 habits)

    // 1. Do a deep work session
    PremadeHabitsTableData(
      id: 'premade_habit_deep_work',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Do a deep work session',
      description:
          "Deep work is focused, uninterrupted time on cognitively demanding tasks - no Slack, no email, no \"quick checks.\" It's where your most valuable output happens. Most people can sustain 3-4 hours of genuine deep work per day, and that's enough to outperform most of your peers who spend their days in reactive mode. Block the time, kill the notifications, and protect it.",
      isBadHabit: false,
      acceptedUnitType: UnitType.time,
      unitId: DefaultDbData.unitMinuteId,
      intervalId: DefaultDbData.intervalDaily90MinutesWeekdaysId,
      iconCode: 'timer',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.work,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 3,
      statWillpower: 2,
    ),

    // 2. Plan your workday
    PremadeHabitsTableData(
      id: 'premade_habit_plan_workday',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Plan your workday',
      description:
          "Spending 5-10 minutes planning your day before diving in is the difference between being busy and being productive. Identify your top 3 priorities, block time for them, and batch similar tasks together. Without a plan, your day gets filled with whatever's loudest - email, Slack, other people's priorities. A plan puts you back in control.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesWeekdaysId,
      iconCode: 'calendar',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.work,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 3,
      statWillpower: 2,
    ),

    // 3. Clear your inbox
    PremadeHabitsTableData(
      id: 'premade_habit_clear_inbox',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Clear your inbox',
      description:
          "An overflowing inbox is a constant source of low-grade anxiety. Set a specific time to process it - reply, delegate, archive, or delete. The goal isn't zero inbox every day; it's making a deliberate pass so nothing important slips through the cracks. Batch your email processing instead of checking it every 10 minutes.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesWeekdaysId,
      iconCode: 'email',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.work,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: 3,
      statIntelligence: 2,
    ),

    // 4. Work on your side project
    PremadeHabitsTableData(
      id: 'premade_habit_side_project',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Work on your side project',
      description:
          "Side projects are where you build skills, explore interests, and create opportunities outside your day job. The hard part isn't the work itself - it's finding the energy to do it after everything else. Even 30 minutes of focused effort per day adds up to something real over months. Consistency beats intensity here.",
      isBadHabit: false,
      acceptedUnitType: UnitType.time,
      unitId: DefaultDbData.unitMinuteId,
      intervalId: DefaultDbData.intervalDaily30MinutesAllWeekId,
      iconCode: 'laptop',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.work,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 3,
      statWillpower: 2,
    ),

    // 5. Review your goals
    PremadeHabitsTableData(
      id: 'premade_habit_review_goals',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Review your goals',
      description:
          "Most people set goals in January and forget them by February. Weekly reviews keep your goals in front of you so you can actually make progress on them. It takes 10 minutes: check what you did this week, assess what's on track and what's not, and adjust your plan for next week. Simple, but most people never do it.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly1TimesAllWeekId,
      iconCode: 'target',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.work,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 2,
      statWillpower: 3,
    ),

    // 6. Do the hardest task first
    PremadeHabitsTableData(
      id: 'premade_habit_hardest_task_first',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Do the hardest task first',
      description:
          "Your willpower and focus are highest in the morning. Doing the task you've been dreading first means it gets your best energy instead of being pushed to 4pm when you're running on fumes. It also eliminates the background anxiety of knowing it's still waiting. Once the hard thing is done, the rest of the day feels easier.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesWeekdaysId,
      iconCode: 'task',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.work,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: 4,
      statIntelligence: 1,
    ),

    // 7. Take a proper lunch break
    PremadeHabitsTableData(
      id: 'premade_habit_lunch_break',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Take a proper lunch break',
      description:
          "Eating at your desk while answering emails isn't a break - it's just eating while working. A real lunch break means stepping away, eating actual food, and giving your brain 20-30 minutes to recover. You'll come back sharper for the afternoon. The people who skip breaks aren't more productive; they're just more tired.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesWeekdaysId,
      iconCode: 'lunch',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.work,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 3,
      statClarity: 2,
    ),

    // 8. Take regular breaks
    PremadeHabitsTableData(
      id: 'premade_habit_regular_breaks',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Take regular breaks',
      description:
          "Working for hours without stopping doesn't make you productive - it makes you slow and error-prone. Taking a 5-10 minute break every 60-90 minutes keeps your focus sharp and prevents that end-of-day brain fog. Get up, move, look at something far away. Your brain does some of its best processing during downtime.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesWeekdaysId,
      iconCode: 'alarm',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.work,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 3,
      statClarity: 2,
    ),

    // 9. Tidy your workspace
    PremadeHabitsTableData(
      id: 'premade_habit_tidy_workspace',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Tidy your workspace',
      description:
          "A cluttered workspace is a cluttered mind - it sounds clich\u00e9 because it's true. Visual clutter competes for your attention whether you realize it or not. Spending 5 minutes at the end of each day clearing your desk means you start tomorrow with a clean slate. It's a small ritual that signals to your brain that the workday is over.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesWeekdaysId,
      iconCode: 'desk',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.work,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: 3,
      statWillpower: 2,
    ),

    // 10. Disconnect from work after hours
    PremadeHabitsTableData(
      id: 'premade_habit_disconnect_after_hours',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Disconnect from work after hours',
      description:
          "Checking email at 10pm doesn't make you a harder worker - it makes you a worse one tomorrow. Your brain needs genuine off-time to recover and consolidate what it learned during the day. Set a hard cutoff time and stick to it. The work will still be there in the morning, and you'll handle it better if you actually rested.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesWeekdaysId,
      iconCode: 'home',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.work,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: 3,
      statVitality: 2,
    ),

    // Social (10 habits)

    // 1. Call a friend or family member
    PremadeHabitsTableData(
      id: 'premade_habit_call_friend',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Call a friend or family member',
      description:
          "Texting is convenient but it doesn't maintain relationships the way a real conversation does. A 15-minute phone call does more for a friendship than months of sporadic texting. It feels awkward at first if you're not used to it, but the people you call will appreciate it more than you expect. Just pick someone and dial.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly2TimesAllWeekId,
      iconCode: 'call',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.social,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: 3,
      statCharisma: 2,
    ),

    // 2. Spend quality time with someone
    PremadeHabitsTableData(
      id: 'premade_habit_quality_time',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Spend quality time with someone',
      description:
          "Quality time means being fully present with someone - not scrolling your phone while they talk. Whether it's a friend, partner, or family member, giving someone your undivided attention is increasingly rare and increasingly valuable. It doesn't have to be a big event. Cooking dinner together or going for a walk counts.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly3TimesAllWeekId,
      iconCode: 'people',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.social,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: 3,
      statCharisma: 2,
    ),

    // 3. Send a message to an old friend
    PremadeHabitsTableData(
      id: 'premade_habit_message_old_friend',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Send a message to an old friend',
      description:
          "Friendships don't end with a dramatic falling out - they usually just quietly fade because nobody makes the effort. Sending a quick \"hey, been thinking about you\" message takes 30 seconds and can reignite a connection you thought was gone. Most people are happy to hear from old friends. The worst that happens is they don't reply.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly1TimesAllWeekId,
      iconCode: 'chat',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.social,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: 4,
      statCharisma: 1,
    ),

    // 4. Do something kind for someone
    PremadeHabitsTableData(
      id: 'premade_habit_kindness',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Do something kind for someone',
      description:
          "Holding a door, buying someone's coffee, helping a coworker without being asked - small acts of kindness have an outsized impact on both the receiver and you. Research consistently shows that doing kind things for others improves your own mood and well-being more than doing things for yourself. It doesn't need to be a grand gesture.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'heart',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.social,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: 2,
      statCharisma: 3,
    ),

    // 5. Have a meaningful conversation
    PremadeHabitsTableData(
      id: 'premade_habit_meaningful_conversation',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Have a meaningful conversation',
      description:
          "A meaningful conversation goes beyond \"how's work\" and \"did you see the game.\" It's talking about things that matter - goals, struggles, ideas, feelings. Most guys are starved for this kind of connection but don't know how to initiate it. Start by asking a real question and actually listening to the answer. It gets easier with practice.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly3TimesAllWeekId,
      iconCode: 'handshake',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.social,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: 3,
      statCharisma: 2,
    ),

    // 6. Eat a meal with someone without phones
    PremadeHabitsTableData(
      id: 'premade_habit_meal_without_phones',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Eat a meal with someone without phones',
      description:
          "Sharing a meal used to be one of the primary ways humans bonded. Now it's two people eating next to each other while staring at screens. Put the phones away - face down, in a pocket, whatever works. The conversation that happens in that space is better than anything on your feed. It's also just more respectful.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly3TimesAllWeekId,
      iconCode: 'restaurant',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.social,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: 3,
      statCharisma: 2,
    ),

    // 7. Compliment someone genuinely
    PremadeHabitsTableData(
      id: 'premade_habit_compliment',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Compliment someone genuinely',
      description:
          "Most people notice positive things about others and keep it to themselves. Actually saying it out loud costs you nothing and can genuinely make someone's day. The key is being specific and sincere - \"that was a solid presentation\" hits differently than generic flattery. Guys especially don't hear enough genuine compliments.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'waving',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.social,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statCharisma: 3,
      statSocial: 2,
    ),

    // 8. Check in on a friend
    PremadeHabitsTableData(
      id: 'premade_habit_check_in_on_friend',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Check in on a friend',
      description:
          "A simple \"how are you doing?\" message can mean more than you realize, especially if someone's going through something. People often won't reach out when they're struggling - they wait to see who checks in. Being that person strengthens your friendships and creates the kind of support network that's there when you need it too.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly2TimesAllWeekId,
      iconCode: 'phone',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.social,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: 4,
      statCharisma: 1,
    ),

    // 9. Spend time with family
    PremadeHabitsTableData(
      id: 'premade_habit_family_time',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Spend time with family',
      description:
          "It's easy to take family for granted - they'll always be there, right? The reality is that the window for certain experiences with parents and siblings is smaller than you think. Making regular time for family doesn't have to mean big events. A weekly dinner, a phone call, or just sitting in the same room and talking works.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly2TimesAllWeekId,
      iconCode: 'family',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.social,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: 3,
      statCharisma: 2,
    ),

    // 10. Volunteer or help your community
    PremadeHabitsTableData(
      id: 'premade_habit_volunteer',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Volunteer or help your community',
      description:
          "Volunteering pulls you out of your own world and gives you perspective that's hard to get any other way. It also connects you with people outside your usual circles, which builds social skills and empathy in ways that hanging out with the same five people doesn't. Find something local that fits your schedule - even an hour a week makes a difference.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly1TimesAllWeekId,
      iconCode: 'volunteer',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.social,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: 3,
      statCharisma: 2,
    ),

    // Mindfulness (11 habits)

    // 1. Meditate
    PremadeHabitsTableData(
      id: 'premade_habit_meditate',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Meditate',
      description:
          "Meditation isn't about clearing your mind - it's about noticing where your mind goes and getting better at bringing it back. Even 10 minutes a day reduces anxiety, improves focus, and helps you respond to stress instead of reacting to it. It feels pointless at first, but the effects compound significantly after a few weeks. Start small and build up.",
      isBadHabit: false,
      acceptedUnitType: UnitType.time,
      unitId: DefaultDbData.unitMinuteId,
      intervalId: DefaultDbData.intervalDaily15MinutesAllWeekId,
      iconCode: 'meditation',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.mindfulness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: 4,
      statVitality: 1,
    ),

    // 2. Write in a journal
    PremadeHabitsTableData(
      id: 'premade_habit_journal',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Write in a journal',
      description:
          "Getting your thoughts out of your head and onto paper clarifies things in a way that thinking alone doesn't. Journaling helps you process emotions, track patterns in your behavior, and make better decisions. It doesn't have to be poetic - bullet points about your day, what went well, and what's on your mind works fine. Five minutes is enough.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'journal',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.mindfulness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: 3,
      statIntelligence: 2,
    ),

    // 3. Practice gratitude
    PremadeHabitsTableData(
      id: 'premade_habit_gratitude',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Practice gratitude',
      description:
          'Writing down 3 things you\'re grateful for sounds like a clich\u00e9 self-help exercise - and it is, because it works. Gratitude practice literally rewires your brain to notice more positive things, which over time changes your baseline mood. The key is being specific: "I\'m grateful for the conversation I had with Jake at lunch" beats "I\'m grateful for friends."',
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'gratitude',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.mindfulness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: 3,
      statSocial: 2,
    ),

    // 4. Do a breathing exercise
    PremadeHabitsTableData(
      id: 'premade_habit_breathing_exercise',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Do a breathing exercise',
      description:
          "Controlled breathing is one of the fastest ways to shift your nervous system from stress mode to calm. Techniques like box breathing (4 seconds in, hold 4, out 4, hold 4) can lower your heart rate in under a minute. It's the one tool that works in real-time - before a meeting, after an argument, or when you can't fall asleep.",
      isBadHabit: false,
      acceptedUnitType: UnitType.time,
      unitId: DefaultDbData.unitMinuteId,
      intervalId: DefaultDbData.intervalDaily5MinutesAllWeekId,
      iconCode: 'breathing',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.mindfulness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: 3,
      statVitality: 2,
    ),

    // 5. Practice mindful eating
    PremadeHabitsTableData(
      id: 'premade_habit_mindful_eating',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Practice mindful eating',
      description:
          "Eating while watching a screen means you don't taste half of what you eat and you blow past your body's fullness signals. Mindful eating just means paying attention - chewing slower, noticing flavors, putting your fork down between bites. It improves digestion, helps with portion control, and makes food more enjoyable. One mindful meal a day is a good start.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'mindfulness',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.mindfulness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: 2,
      statVitality: 3,
    ),

    // 6. Do a digital detox
    PremadeHabitsTableData(
      id: 'premade_habit_digital_detox',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Do a digital detox',
      description:
          "Designating a chunk of time each day without screens - no phone, no laptop, no TV - gives your brain the space it needs to decompress. You'll be surprised how restless you feel at first, which tells you a lot about how dependent you've become. Read a book, go outside, or just sit. The goal is boredom, because boredom is where creativity starts.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'screenTime',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.mindfulness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: 3,
      statWillpower: 2,
    ),

    // 6b. Embrace boredom (connected to Dopamine Detox goal)
    PremadeHabitsTableData(
      id: 'premade_habit_embrace_boredom',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Embrace boredom',
      description:
          'Spend time doing absolutely nothing. No phone, no book, no '
          'music, no activity. Sit, lie down, or stare out a window. Let your '
          'mind wander wherever it goes. This is the hardest habit in the goal '
          'and the most important one. Your brain needs unstructured idle time '
          'to activate the default mode network - the system responsible for '
          'creativity, self-reflection, and problem-solving. It feels '
          'unbearable at first. That discomfort is the point.',
      isBadHabit: false,
      acceptedUnitType: UnitType.time,
      unitId: DefaultDbData.unitMinuteId,
      intervalId: DefaultDbData.intervalDaily10MinutesAllWeekId,
      iconCode: 'meditation',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.health,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: true,
      statClarity: 3,
      statWillpower: 2,
    ),

    // 7. Pray or practice spirituality
    PremadeHabitsTableData(
      id: 'premade_habit_pray',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Pray or practice spirituality',
      description:
          "Whatever form your spiritual practice takes - prayer, meditation, reading scripture, or quiet reflection - it provides a framework for processing life's bigger questions. Regular spiritual practice is consistently linked to lower anxiety, greater sense of purpose, and stronger community ties. It's a few minutes of stepping back from the noise to connect with something larger.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'prayer',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.mindfulness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: 3,
      statWillpower: 2,
    ),

    // 8. Go for a mindful walk
    PremadeHabitsTableData(
      id: 'premade_habit_mindful_walk',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Go for a mindful walk',
      description:
          "A mindful walk is a regular walk minus the headphones and the mental to-do list. Pay attention to what you see, hear, and feel. Notice the temperature, the sounds, the ground under your feet. It sounds simple, and it is - that's the point. It combines the physical benefits of walking with the mental benefits of meditation.",
      isBadHabit: false,
      acceptedUnitType: UnitType.time,
      unitId: DefaultDbData.unitMinuteId,
      intervalId: DefaultDbData.intervalDaily20MinutesAllWeekId,
      iconCode: 'nature',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.mindfulness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: 3,
      statVitality: 2,
    ),

    // 9. Set an intention for the day
    PremadeHabitsTableData(
      id: 'premade_habit_set_intention',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Set an intention for the day',
      description:
          "Before you check your phone or open your laptop, take 30 seconds to decide how you want to approach the day. \"I'm going to stay focused during meetings.\" \"I'm going to be patient.\" It's not a to-do list - it's a mindset anchor. Having a single intention gives you something to return to when the day inevitably pulls you in ten directions.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'sunrise',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.mindfulness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: 3,
      statWillpower: 2,
    ),

    // 10. Log your mood
    PremadeHabitsTableData(
      id: 'premade_habit_log_mood',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Log your mood',
      description:
          "Most people have no idea what their actual mood patterns look like - they just know they feel \"off\" sometimes. Logging your mood daily creates data you can use to identify triggers, track the impact of your habits, and notice patterns you'd otherwise miss. It takes 10 seconds and it turns vague feelings into actionable information.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'mood',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.mindfulness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: 4,
      statIntelligence: 1,
    ),

    // 11. Say positive affirmations
    PremadeHabitsTableData(
      id: 'premade_habit_positive_affirmations',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Say positive affirmations',
      description:
          'Repeating things like "I\'m capable" or "I can handle this" feels weird at first, especially if you\'re skeptical. But self-affirmation research shows it reduces stress responses and improves problem-solving under pressure. The trick is choosing statements you can actually believe - not delusional hype, just countering the negative narrative your brain defaults to.',
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'calm',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.mindfulness,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: 3,
      statCharisma: 2,
    ),

    // Learning (10 habits)

    // 1. Read a book
    PremadeHabitsTableData(
      id: 'premade_habit_read_a_book',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Read a book',
      description:
          "Reading is the most efficient way to download someone else's lifetime of knowledge into your brain in a few hours. Whether it's non-fiction for learning or fiction for empathy and creativity, regular reading sharpens your thinking and gives you frameworks for understanding the world. 30 minutes before bed is an easy slot that also helps you sleep better than screens.",
      isBadHabit: false,
      acceptedUnitType: UnitType.time,
      unitId: DefaultDbData.unitMinuteId,
      intervalId: DefaultDbData.intervalDaily30MinutesAllWeekId,
      iconCode: 'book',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.learning,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 3,
      statClarity: 2,
    ),

    // 2. Practice coding
    PremadeHabitsTableData(
      id: 'premade_habit_practice_coding',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Practice coding',
      description:
          "Coding is a skill that compounds aggressively - every problem you solve makes the next one easier. Whether you're building your career, working on a side project, or automating parts of your life, regular practice is non-negotiable. An hour a day of focused coding (not just watching tutorials) is where real skill development happens.",
      isBadHabit: false,
      acceptedUnitType: UnitType.time,
      unitId: DefaultDbData.unitMinuteId,
      intervalId: DefaultDbData.intervalDaily60MinutesAllWeekId,
      iconCode: 'coding',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.learning,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 4,
      statClarity: 1,
    ),

    // 3. Study a new language
    PremadeHabitsTableData(
      id: 'premade_habit_study_language',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Study a new language',
      description:
          "Language learning is a long game - there's no shortcut to fluency. The good news is that 20 minutes of daily practice beats 3-hour weekend cramming sessions because your brain needs repetition and sleep to consolidate new language patterns. Mix methods: flashcards, listening, speaking, reading. Consistency over months is what gets you there.",
      isBadHabit: false,
      acceptedUnitType: UnitType.time,
      unitId: DefaultDbData.unitMinuteId,
      intervalId: DefaultDbData.intervalDaily20MinutesAllWeekId,
      iconCode: 'language',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.learning,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 3,
      statClarity: 2,
    ),

    // 4. Take an online course lesson
    PremadeHabitsTableData(
      id: 'premade_habit_online_course',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Take an online course lesson',
      description:
          "The internet gives you access to world-class education for free or cheap - the bottleneck is actually doing the lessons. One lesson per day is manageable enough to stick with and enough to finish most courses in a few weeks. The key is treating it like a commitment, not something you'll get to \"when you have time.\"",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'graduationCap',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.learning,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 4,
      statClarity: 1,
    ),

    // 5. Practice a musical instrument
    PremadeHabitsTableData(
      id: 'premade_habit_musical_instrument',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Practice a musical instrument',
      description:
          "Learning an instrument rewires your brain in ways that improve memory, coordination, and emotional processing. It's also one of the most rewarding long-term skills because the feedback loop is immediate - you can hear yourself getting better. The first few months are the hardest, but once you can play a song you actually like, the motivation takes care of itself.",
      isBadHabit: false,
      acceptedUnitType: UnitType.time,
      unitId: DefaultDbData.unitMinuteId,
      intervalId: DefaultDbData.intervalDaily30MinutesAllWeekId,
      iconCode: 'music',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.learning,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 2,
      statClarity: 3,
    ),

    // 6. Watch an educational video
    PremadeHabitsTableData(
      id: 'premade_habit_educational_video',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Watch an educational video',
      description:
          "There's an incredible amount of high-quality educational content available for free - documentaries, lectures, explainers. Swapping one mindless YouTube session for something genuinely informative is one of the lowest-effort ways to learn. It's not a substitute for deep study, but it builds general knowledge and often sparks curiosity about topics you wouldn't have explored otherwise.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'movie',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.learning,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 3,
      statClarity: 2,
    ),

    // 7. Write or blog
    PremadeHabitsTableData(
      id: 'premade_habit_write_or_blog',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Write or blog',
      description:
          "Writing forces you to organize your thoughts in a way that thinking alone doesn't. Whether it's a blog, notes, or just putting ideas on paper, regular writing sharpens your communication skills and deepens your understanding of any topic you write about. You don't need an audience to benefit - writing for yourself is enough.",
      isBadHabit: false,
      acceptedUnitType: UnitType.time,
      unitId: DefaultDbData.unitMinuteId,
      intervalId: DefaultDbData.intervalDaily30MinutesAllWeekId,
      iconCode: 'article',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.learning,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 3,
      statClarity: 2,
    ),

    // 8. Solve a puzzle or brain teaser
    PremadeHabitsTableData(
      id: 'premade_habit_puzzle',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Solve a puzzle or brain teaser',
      description:
          "Crosswords, Sudoku, logic puzzles, chess problems - they all force your brain to work in ways that scrolling a feed never will. Regular puzzle-solving maintains cognitive sharpness and improves pattern recognition. It's also a solid way to unwind that doesn't involve a screen. Pick whatever type you enjoy and make it part of your routine.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'puzzle',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.learning,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 4,
      statClarity: 1,
    ),

    // 9. Review your notes or flashcards
    PremadeHabitsTableData(
      id: 'premade_habit_review_notes',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Review your notes or flashcards',
      description:
          "The forgetting curve is brutal - you lose most of what you learned within 48 hours if you don't review it. Spaced repetition (reviewing material at increasing intervals) is the most scientifically validated study technique there is. It works for languages, technical knowledge, anything factual. 15 minutes of review beats an hour of initial study that you never revisit.",
      isBadHabit: false,
      acceptedUnitType: UnitType.time,
      unitId: DefaultDbData.unitMinuteId,
      intervalId: DefaultDbData.intervalDaily15MinutesAllWeekId,
      iconCode: 'notebook',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.learning,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 3,
      statClarity: 2,
    ),

    // 10. Listen to an educational podcast
    PremadeHabitsTableData(
      id: 'premade_habit_educational_podcast',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Listen to an educational podcast',
      description:
          "Podcasts let you learn while doing things that would otherwise be dead time - commuting, cooking, working out. A good educational podcast exposes you to ideas and expertise you'd never encounter on your own. The key is being intentional about what you listen to instead of just defaulting to entertainment. Curate your feed like you'd curate a bookshelf.",
      isBadHabit: false,
      acceptedUnitType: UnitType.time,
      unitId: DefaultDbData.unitMinuteId,
      intervalId: DefaultDbData.intervalDaily30MinutesAllWeekId,
      iconCode: 'podcast',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.learning,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 3,
      statClarity: 2,
    ),

    // Finance (10 habits)

    // 1. Track your expenses
    PremadeHabitsTableData(
      id: 'premade_habit_track_expenses',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Track your expenses',
      description:
          "You can't improve what you don't measure. Most people have no idea where their money actually goes - they just know there's less of it than they expected. Logging every expense for even a month reveals patterns that are impossible to see otherwise. That daily coffee habit, the subscription you forgot about, the \"small\" purchases that add up to hundreds.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'receipt',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.finance,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 3,
      statClarity: 2,
    ),

    // 2. Review your budget
    PremadeHabitsTableData(
      id: 'premade_habit_review_budget',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Review your budget',
      description:
          "A budget that sits in a spreadsheet untouched is just a wish list. Weekly reviews keep you honest about whether your spending matches your priorities. It takes 10-15 minutes: check what you spent, compare it to your plan, and adjust for the coming week. The people who are good with money aren't lucky - they just pay attention.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly1TimesAllWeekId,
      iconCode: 'accountBalance',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.finance,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 3,
      statClarity: 2,
    ),

    // 3. Save a fixed amount
    PremadeHabitsTableData(
      id: 'premade_habit_save_money',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Save a fixed amount',
      description:
          "\"Pay yourself first\" means moving money into savings before you spend on anything else - not saving whatever's left over (because there's never anything left over). Even a small fixed amount each week builds the habit and the balance. Automate it if you can. The amount matters less than the consistency, especially when you're starting out.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly1TimesAllWeekId,
      iconCode: 'savings',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.finance,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: 3,
      statIntelligence: 2,
    ),

    // 4. Review your subscriptions
    PremadeHabitsTableData(
      id: 'premade_habit_review_subscriptions',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Review your subscriptions',
      description:
          "The average person spends more on subscriptions than they realize because each one is \"only\" \$10-15. Review your bank statement monthly and ask: \"Did I actually use this in the last 30 days?\" If the answer is no twice in a row, cancel it. You can always re-subscribe. Companies count on you forgetting - don't let them.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalMonthly1TimesId,
      iconCode: 'creditCard',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.finance,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 3,
      statWillpower: 2,
    ),

    // 5. Pack lunch instead of buying
    PremadeHabitsTableData(
      id: 'premade_habit_pack_lunch',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Pack lunch instead of buying',
      description:
          r"Buying lunch every workday easily costs $50-75+ per week. Packing it costs a fraction of that and usually means eating healthier too. It doesn't need to be elaborate - leftovers, a sandwich, meal prep containers all work. The savings alone add up to thousands per year, which is money you could invest or spend on things you actually care about.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesWeekdaysId,
      iconCode: 'lunch',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.finance,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: 3,
      statVitality: 2,
    ),

    // 6. Research an investment
    PremadeHabitsTableData(
      id: 'premade_habit_research_investment',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Research an investment',
      description:
          "Most people either invest blindly or don't invest at all - both are bad strategies. Spending an hour a week understanding what you're putting your money into (or could be) puts you ahead of the vast majority. Read about index funds, look at company fundamentals, understand the basics of asset allocation. Informed investing isn't gambling.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly1TimesAllWeekId,
      iconCode: 'investment',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.finance,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 4,
      statClarity: 1,
    ),

    // 7. Check your financial goals
    PremadeHabitsTableData(
      id: 'premade_habit_check_financial_goals',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Check your financial goals',
      description:
          "Financial goals without regular check-ins are just daydreams. Whether it's an emergency fund target, a savings milestone, or a debt payoff plan - reviewing your progress weekly keeps you accountable and motivated. It also lets you catch and correct course early when something's off track, instead of discovering it months later.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly1TimesAllWeekId,
      iconCode: 'target',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.finance,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 3,
      statWillpower: 2,
    ),

    // 8. Avoid unnecessary purchases
    PremadeHabitsTableData(
      id: 'premade_habit_avoid_unnecessary_purchases',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Avoid unnecessary purchases',
      description:
          "Before buying something non-essential, wait 24 hours. If you still want it tomorrow, maybe it's worth it. This simple rule eliminates the majority of impulse purchases that feel urgent in the moment but meaningless a week later. The goal isn't to never spend money on fun - it's to spend intentionally instead of reactively.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'moneyOff',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.finance,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: 4,
      statClarity: 1,
    ),

    // 9. Read about personal finance
    PremadeHabitsTableData(
      id: 'premade_habit_read_personal_finance',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Read about personal finance',
      description:
          "Schools don't teach personal finance, which means you have to learn it yourself. Understanding compound interest, tax-advantaged accounts, debt management, and basic investing isn't optional - it directly determines your quality of life in 10-20 years. Even 15 minutes a day of reading adds up to a solid financial education within a few months.",
      isBadHabit: false,
      acceptedUnitType: UnitType.time,
      unitId: DefaultDbData.unitMinuteId,
      intervalId: DefaultDbData.intervalDaily15MinutesAllWeekId,
      iconCode: 'wallet',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.finance,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 4,
      statClarity: 1,
    ),

    // 10. Have a no-spend day
    PremadeHabitsTableData(
      id: 'premade_habit_no_spend_day',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Have a no-spend day',
      description:
          'Choosing one day a week where you spend zero money (no coffee, no takeout, no online shopping) resets your relationship with spending. It proves that you can go a full day without buying anything, which is surprisingly hard for most people. It also highlights how many purchases are habitual rather than necessary.',
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly1TimesAllWeekId,
      iconCode: 'priceCheck',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.finance,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: 4,
      statClarity: 1,
    ),

    // Nutrition (10 habits)

    // 1. Cook a meal at home
    PremadeHabitsTableData(
      id: 'premade_habit_cook_at_home',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Cook a meal at home',
      description:
          "Cooking at home gives you full control over what goes into your body - something restaurant food and takeout never will. It's cheaper, usually healthier, and it's a life skill that pays for itself thousands of times over. You don't need to be a chef. Start with 3-4 simple recipes you can rotate, and expand from there.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'cooking',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.nutrition,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 3,
      statIntelligence: 2,
    ),

    // 2. Eat a serving of vegetables
    PremadeHabitsTableData(
      id: 'premade_habit_eat_vegetables',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Eat a serving of vegetables',
      description:
          "Most guys eat way fewer vegetables than they should. The fiber, vitamins, and micronutrients in vegetables support everything from gut health to immune function to mental clarity. You don't have to love salads - throw spinach in a smoothie, add vegetables to whatever you're already cooking, or just eat some carrots with hummus. The bar is low; most people aren't clearing it.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'nutrition',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.nutrition,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 4,
      statClarity: 1,
    ),

    // 3. Meal prep for the week
    PremadeHabitsTableData(
      id: 'premade_habit_meal_prep',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Meal prep for the week',
      description:
          "Spending 1-2 hours on a Sunday prepping meals for the week eliminates the daily \"what should I eat\" problem that leads to takeout. When healthy food is already in the fridge, you eat it. When it's not, you order pizza. Meal prep is less about cooking skills and more about removing the friction between you and eating well.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly1TimesAllWeekId,
      iconCode: 'kitchen',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.nutrition,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 3,
      statWillpower: 2,
    ),

    // 4. Eat a healthy breakfast
    PremadeHabitsTableData(
      id: 'premade_habit_healthy_breakfast',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Eat a healthy breakfast',
      description:
          'What you eat in the first hour of your day sets the tone for your energy and focus. A breakfast with protein and some complex carbs keeps your blood sugar stable through the morning - unlike a sugar-loaded cereal or pastry that spikes and crashes you by 10am. Eggs, oats, Greek yogurt, or a smoothie are all solid options that take under 10 minutes.',
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'breakfast',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.nutrition,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 3,
      statClarity: 2,
    ),

    // 5. Track your macros
    PremadeHabitsTableData(
      id: 'premade_habit_track_macros',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Track your macros',
      description:
          "Tracking protein, carbs, and fats gives you an objective view of your diet instead of guessing. Most people who \"eat healthy\" are surprised to find they're under-eating protein and over-eating carbs. You don't have to track forever - even a few weeks of logging reveals patterns and teaches you to estimate portions intuitively.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'checklist',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.nutrition,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 3,
      statVitality: 2,
    ),

    // 6. Try a new healthy recipe
    PremadeHabitsTableData(
      id: 'premade_habit_new_healthy_recipe',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Try a new healthy recipe',
      description:
          "Eating the same 3 meals on repeat is a fast track to getting bored and ordering takeout. Trying one new healthy recipe per week keeps things interesting and gradually expands your cooking skills. Search for \"easy healthy [cuisine] recipes\" - Thai, Mediterranean, Mexican, whatever sounds good. Over a year, that's 52 new dishes in your rotation.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly1TimesAllWeekId,
      iconCode: 'rice',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.nutrition,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: 2,
      statVitality: 3,
    ),

    // 7. Eat enough protein
    PremadeHabitsTableData(
      id: 'premade_habit_eat_protein',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Eat enough protein',
      description:
          "Protein is the most important macronutrient for building muscle, recovering from workouts, and staying full. Most guys under-eat protein without realizing it. Aim for roughly 1.6-2.2g per kg of body weight if you're active. Distribute it across meals - your body can only use so much at once. Chicken, eggs, Greek yogurt, legumes, and protein powder are your easiest sources.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'egg',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.nutrition,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 4,
      statStrength: 1,
    ),

    // 8. Limit sugar intake
    PremadeHabitsTableData(
      id: 'premade_habit_limit_sugar',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Limit sugar intake',
      description:
          "Sugar is in almost everything - sauces, bread, drinks, \"healthy\" snacks. Excess sugar consumption is linked to energy crashes, weight gain, inflammation, and long-term metabolic issues. You don't need to go zero-sugar, but being conscious about it makes a big difference. Start by cutting sugary drinks - that alone eliminates a massive source for most people.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'noDrinks',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.nutrition,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: 3,
      statVitality: 2,
    ),

    // 9. Eat a piece of fruit
    PremadeHabitsTableData(
      id: 'premade_habit_eat_fruit',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Eat a piece of fruit',
      description:
          "An apple, a banana, some berries - fruit is nature's fast food. It's full of vitamins, fiber, and natural sugars that your body actually knows what to do with. Keeping fruit visible and accessible makes it a default snack instead of reaching for chips or candy. It's one of the easiest nutritional wins you can get.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'apple',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.nutrition,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 4,
      statClarity: 1,
    ),

    // 10. Drink a protein shake
    PremadeHabitsTableData(
      id: 'premade_habit_protein_shake',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Drink a protein shake',
      description:
          "If you struggle to hit your protein targets through whole foods alone, a shake fills the gap in under a minute. Whey or plant protein mixed with water or milk after a workout (or anytime) is simple and effective. It's a supplement, not a replacement - real food should still be the foundation. But on busy days, a shake beats skipping protein entirely.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'blender',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.nutrition,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 3,
      statStrength: 2,
    ),

    // Health (17 habits)

    // 1. Drink enough water
    PremadeHabitsTableData(
      id: 'premade_habit_drink_water',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Drink enough water',
      description:
          "Your body is mostly water and it needs a constant supply to function properly. Even mild dehydration affects your energy, focus, and mood - most people walk around chronically dehydrated without realizing it. Keep a water bottle nearby and drink consistently throughout the day. If your pee is dark yellow, you're behind.",
      isBadHabit: false,
      acceptedUnitType: UnitType.volume,
      unitId: DefaultDbData.unitLiterId,
      intervalId: DefaultDbData.intervalDaily2LitersAllWeekId,
      iconCode: 'water',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.health,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 4,
      statClarity: 1,
    ),

    // 2. Follow a bedtime routine
    PremadeHabitsTableData(
      id: 'premade_habit_bedtime_routine',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Follow a bedtime routine',
      description:
          "A consistent bedtime routine signals to your brain that it's time to wind down. Dim the lights, put the phone away, maybe read or stretch - the specific activities matter less than doing them consistently at the same time. Good sleep is the foundation of everything else: focus, mood, recovery, willpower. Fix your sleep and everything else gets easier.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'sleep',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.health,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 3,
      statClarity: 2,
    ),

    // 3. Take your vitamins
    PremadeHabitsTableData(
      id: 'premade_habit_take_vitamins',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Take your vitamins',
      description:
          "Vitamins fill nutritional gaps that are almost impossible to cover with diet alone - especially vitamin D if you're indoors a lot. The key is consistency: vitamins work through steady, daily intake, not sporadic megadoses. Keep them next to something you use every morning (toothbrush, coffee maker) so you don't forget.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'vitamins',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.health,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 4,
      statClarity: 1,
    ),

    // 4. Brush your teeth
    PremadeHabitsTableData(
      id: 'premade_habit_brush_teeth',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Brush your teeth',
      description:
          "Brushing twice a day - morning and night - is the bare minimum for preventing cavities, gum disease, and the kind of dental problems that get expensive fast. Poor oral health is also linked to heart disease and other systemic issues. Two minutes, twice a day. It's the easiest health habit that people still somehow skip.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily2TimesAllWeekId,
      iconCode: 'dental',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.health,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 3,
      statClarity: 2,
    ),

    // 5. Take a shower
    PremadeHabitsTableData(
      id: 'premade_habit_shower',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Take a shower',
      description:
          "A daily shower isn't just about hygiene - it's a reset button. It wakes you up in the morning, helps you decompress in the evening, and is one of those baseline self-care habits that affects how you feel about yourself. On days when motivation is low, just getting in the shower often creates enough momentum to get moving.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'shower',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.health,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 3,
      statClarity: 2,
    ),

    // 6. Apply sunscreen
    PremadeHabitsTableData(
      id: 'premade_habit_sunscreen',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Apply sunscreen',
      description:
          "UV damage is cumulative and mostly invisible until it's too late. Daily sunscreen on your face and exposed skin prevents premature aging, sun spots, and significantly reduces skin cancer risk. It takes 30 seconds to apply and it's the single most effective anti-aging product that exists. SPF 30+ on your face, every day, even when it's cloudy.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'sunscreen',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.health,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 4,
      statClarity: 1,
    ),

    // 7. Stand up and move every hour
    PremadeHabitsTableData(
      id: 'premade_habit_stand_and_move',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Stand up and move every hour',
      description:
          'Sitting for hours straight is terrible for your body regardless of how much you exercise otherwise. Standing up and moving for even 2-3 minutes every hour improves circulation, reduces back pain, and keeps your metabolism active. Set a timer if you have to. A quick walk, some stretches, or just standing and moving around is enough.',
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'heartPulse',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.health,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 3,
      statStrength: 2,
    ),

    // 8. Limit caffeine intake
    PremadeHabitsTableData(
      id: 'premade_habit_limit_caffeine',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Limit caffeine intake',
      description:
          'Caffeine is useful in moderation but it has a half-life of 5-6 hours - meaning that 3pm coffee is still in your system at 9pm. Excessive caffeine disrupts sleep quality (even if you fall asleep fine), increases anxiety, and creates dependency. Try to keep it to the morning and cap it at 2-3 cups. Your sleep will improve noticeably.',
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'coffee',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.health,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 3,
      statWillpower: 2,
    ),

    // 9. Floss your teeth
    PremadeHabitsTableData(
      id: 'premade_habit_floss',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Floss your teeth',
      description:
          "Brushing only cleans about 60% of your tooth surfaces - flossing gets the rest. The bacteria that builds up between teeth causes gum disease, which is linked to heart disease, diabetes, and other problems you don't want. It takes 2 minutes and your dentist can literally tell if you've been doing it. No amount of brushing compensates for not flossing.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'healthAndSafety',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.health,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 3,
      statClarity: 2,
    ),

    // 10. Wake up at a consistent time
    PremadeHabitsTableData(
      id: 'premade_habit_consistent_wake_time',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Wake up at a consistent time',
      description:
          "Your circadian rhythm works best with consistency. Waking up at the same time every day - including weekends - trains your body to feel alert in the morning and tired at night without relying on caffeine and melatonin. The first two weeks of consistency are the hardest. After that, your body adjusts and you'll often wake up before your alarm.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'alarm',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.health,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 3,
      statWillpower: 2,
    ),

    // 11. Spend time outdoors
    PremadeHabitsTableData(
      id: 'premade_habit_time_outdoors',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Spend time outdoors',
      description:
          "Humans aren't designed to spend all day indoors under artificial light. Time outside - even in a city park - reduces cortisol, improves mood, and supports vitamin D production. Studies show that spending 2+ hours per week in nature has measurable mental health benefits. It doesn't need to be a hike - just being outside counts.",
      isBadHabit: false,
      acceptedUnitType: UnitType.time,
      unitId: DefaultDbData.unitMinuteId,
      intervalId: DefaultDbData.intervalDaily30MinutesAllWeekId,
      iconCode: 'park',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.health,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 3,
      statClarity: 2,
    ),

    // 12. Practice good posture
    PremadeHabitsTableData(
      id: 'premade_habit_good_posture',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Practice good posture',
      description:
          "Years of sitting at desks and looking at phones create chronic slouching that leads to back pain, neck pain, and headaches. Actively checking and correcting your posture throughout the day retrains the muscles that hold you upright. Shoulders back, chin tucked, core slightly engaged. It feels unnatural at first because your muscles are weak - that's exactly why you need to do it.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'accessibility',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.health,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 3,
      statStrength: 2,
    ),

    // 13. Take a cold shower
    PremadeHabitsTableData(
      id: 'premade_habit_cold_shower',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Take a cold shower',
      description:
          'Cold exposure reduces inflammation, improves circulation, and boosts alertness better than any amount of coffee. But the real benefit is psychological - voluntarily doing something uncomfortable first thing in the morning builds mental toughness that carries over to everything else. Start with 30 seconds of cold at the end of your regular shower and work up from there.',
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'water2',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.health,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: 3,
      statVitality: 2,
    ),

    // 14. Do a skincare routine
    PremadeHabitsTableData(
      id: 'premade_habit_skincare',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Do a skincare routine',
      description:
          "Skincare isn't vanity - it's maintenance. Cleanser, moisturizer, and sunscreen is a 2-minute routine that prevents acne, premature aging, and skin damage. Your skin is the largest organ you have and it's exposed to everything. Taking care of it now pays off massively in your 30s and 40s when the difference between people who did and didn't becomes obvious.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'skincare',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.health,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 3,
      statCharisma: 2,
    ),

    // 15. Wake up early
    PremadeHabitsTableData(
      id: 'premade_habit_wake_up_early',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Wake up early',
      description:
          "Waking up early isn't inherently better than waking up late - but the quiet hours before the world starts demanding things from you are uniquely valuable. No notifications, no meetings, no distractions. It's the easiest time to work out, read, plan, or just exist without pressure. The tradeoff is you have to go to bed earlier, which means less late-night screen time.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'sunrise',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.health,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: 3,
      statVitality: 2,
    ),

    // 16. Get sunlight in the morning
    PremadeHabitsTableData(
      id: 'premade_habit_morning_sunlight',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Get sunlight in the morning',
      description:
          "Getting 10-15 minutes of natural light within an hour of waking up is one of the most effective things you can do for your circadian rhythm. It signals to your brain that the day has started, which improves alertness now and makes you sleepier at the right time later. Step outside, drink your coffee on the porch, or walk to get breakfast. It doesn't need direct sunlight - even a cloudy sky works.",
      isBadHabit: false,
      acceptedUnitType: UnitType.time,
      unitId: DefaultDbData.unitMinuteId,
      intervalId: DefaultDbData.intervalDaily10MinutesAllWeekId,
      iconCode: 'sunrise',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.health,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 3,
      statClarity: 2,
    ),

    // 17. Take your medication
    PremadeHabitsTableData(
      id: 'premade_habit_take_medication',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Take your medication',
      description:
          "If your doctor prescribed it, there's a reason. Skipping doses or being inconsistent with medication undermines the entire treatment. Many medications need steady levels in your system to work properly. Set a daily alarm, pair it with an existing habit (like brushing your teeth), and don't rely on memory alone. Consistency is the difference between treatment working and not working.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'medicine',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.health,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: 5,
    ),

    // Other (4 habits)

    // 1. Make your bed
    PremadeHabitsTableData(
      id: 'premade_habit_make_bed',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Make your bed',
      description:
          "Making your bed takes 60 seconds and it's the first completed task of your day. It won't change your life, but it sets a tone of order and follow-through that subtly carries into everything else. Plus, coming home to a made bed just feels better than coming home to a mess. It's the lowest-effort habit with the highest consistency payoff.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'bedroom',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.other,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: 3,
      statClarity: 2,
    ),

    // 2. Clean your living space
    PremadeHabitsTableData(
      id: 'premade_habit_clean_living_space',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Clean your living space',
      description:
          'Your environment shapes your mental state more than you realize. A cluttered, messy space creates background stress and makes it harder to focus or relax. Spending 10-15 minutes tidying up each day prevents the kind of mess that requires a full weekend to deal with. Small, frequent effort beats one massive cleaning session every few weeks.',
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'cleaning',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.other,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: 3,
      statClarity: 2,
    ),

    // 3. Do the dishes
    PremadeHabitsTableData(
      id: 'premade_habit_do_dishes',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Do the dishes',
      description:
          "A sink full of dirty dishes is the universal sign of \"I've lost control of my life a little bit.\" Doing them right after eating takes 5 minutes. Letting them pile up turns it into a 45-minute chore you dread. It's also the kind of small discipline that disproportionately affects how your space feels. Clean kitchen, clearer head.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'kitchen',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.other,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: 3,
      statClarity: 2,
    ),

    // 4. Do laundry
    PremadeHabitsTableData(
      id: 'premade_habit_do_laundry',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Do laundry',
      description:
          "Laundry is one of those chores that snowballs fast if you let it. One load per week keeps it manageable. Two weeks of ignoring it means you're wearing questionable clothes and facing a mountain of sorting. Set a specific day, throw it in, and fold it the same day. The hardest part is the folding - get it over with.",
      isBadHabit: false,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalWeekly1TimesAllWeekId,
      iconCode: 'laundry',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.other,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: 3,
      statClarity: 2,
    ),

    // Bad habits (DEMONS)

    // Wrath (10 habits)

    // 1. Lose your temper
    PremadeHabitsTableData(
      id: 'premade_habit_lose_your_temper',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Lose your temper',
      description:
          "That moment where something snaps and you say or do things you immediately regret. Losing your temper doesn't just affect the situation - it damages trust with the people around you. The more often it happens, the more people start walking on eggshells instead of being honest with you. Learning to pause before reacting is one of the highest-leverage skills you can build.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'mood',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.wrath,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: -5,
      statCharisma: -5,
    ),

    // 2. Send an angry message
    PremadeHabitsTableData(
      id: 'premade_habit_send_angry_message',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Send an angry message',
      description:
          "Firing off a heated text, email, or DM feels satisfying for about 10 seconds. Then you're stuck with a screenshot-able record of your worst impulse. Unlike a verbal argument, angry messages can be re-read, forwarded, and held against you indefinitely. Draft it if you need to vent - then wait an hour before sending.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'chat',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.wrath,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: -4,
      statCharisma: -4,
    ),

    // 3. Argue unnecessarily
    PremadeHabitsTableData(
      id: 'premade_habit_argue_unnecessarily',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Argue unnecessarily',
      description:
          "Not every disagreement needs to become a debate. Arguing for the sake of being right - especially over things that don't matter - drains your energy and pushes people away. It's one thing to stand your ground on something important; it's another to turn every conversation into a contest. Pick your battles.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'forum',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.wrath,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: -3,
      statCharisma: -3,
    ),

    // 4. Talk behind someone's back
    PremadeHabitsTableData(
      id: 'premade_habit_talk_behind_back',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: "Talk behind someone's back",
      description:
          "Venting about someone when they're not around feels harmless, but it erodes trust in every direction. The people you're talking to will wonder what you say about them behind their backs. It poisons your reputation more than the person you're talking about. If you have a problem with someone, address it directly or let it go.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'people',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.wrath,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: -5,
      statCharisma: -3,
    ),

    // 5. Break or slam things in anger
    PremadeHabitsTableData(
      id: 'premade_habit_break_things_in_anger',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Break or slam things in anger',
      description:
          "Punching a wall, slamming a door, or throwing something when you're frustrated is a loss of control, period. It scares the people around you even if you think it's \"not a big deal.\" It also trains your brain to use physical aggression as an outlet. This is a pattern that escalates over time if left unchecked.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'fire',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.wrath,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: -6,
      statCharisma: -6,
    ),

    // 6. Engage in negative self-talk
    PremadeHabitsTableData(
      id: 'premade_habit_negative_self_talk',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Engage in negative self-talk',
      description:
          "That inner voice telling you you're not good enough, not smart enough, not capable - it's not honesty, it's a habit. Negative self-talk shapes how you show up in every area of your life, from work to relationships. You'd never talk to a friend the way you talk to yourself. Catching the pattern is the first step to changing it.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'brain',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.wrath,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statCharisma: -5,
      statClarity: -4,
    ),

    // 7. Complain
    PremadeHabitsTableData(
      id: 'premade_habit_complain',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Complain',
      description:
          'Everyone complains sometimes, but when it becomes your default response to everything, it changes how people perceive you. Chronic complaining keeps your focus locked on problems instead of solutions. It also drains the energy of everyone around you. Noticing how often you complain is usually enough to start cutting back.',
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'emoticon',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.wrath,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: -2,
      statCharisma: -2,
    ),

    // 8. Be passive-aggressive
    PremadeHabitsTableData(
      id: 'premade_habit_passive_aggressive',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Be passive-aggressive',
      description:
          "Sarcastic comments, the silent treatment, deliberately \"forgetting\" to do things - passive aggression is anger wearing a mask. It feels safer than direct confrontation, but it's actually more damaging because the other person can sense the hostility without being able to address it. It breeds resentment on both sides. Say what you mean or decide it's not worth bringing up.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'peace',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.wrath,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: -4,
      statCharisma: -4,
    ),

    // 9. Hold a grudge
    PremadeHabitsTableData(
      id: 'premade_habit_hold_grudge',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Hold a grudge',
      description:
          "Holding onto anger from past conflicts doesn't punish the other person - it keeps you stuck. Grudges take up mental real estate that could be used for literally anything more productive. This doesn't mean you have to forgive everything or pretend it didn't happen. It means choosing to stop letting it run in the background of your life.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'hourglass',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.wrath,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: -3,
      statClarity: -3,
    ),

    // 10. Blame others for your problems
    PremadeHabitsTableData(
      id: 'premade_habit_blame_others',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Blame others for your problems',
      description:
          "It's easy to point fingers when things go wrong - your boss, your parents, your circumstances. Sometimes external factors are genuinely at fault. But making it a habit means you're handing over control of your life to other people. Owning your part in a problem is uncomfortable, but it's the only way to actually change the outcome next time.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'psychology',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.wrath,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: -3,
      statWillpower: -3,
    ),

    // Pride (10 habits)

    // 1. Refuse to ask for help
    PremadeHabitsTableData(
      id: 'premade_habit_refuse_ask_for_help',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Refuse to ask for help',
      description:
          "Thinking you should be able to figure everything out alone isn't strength - it's ego getting in the way of progress. Refusing to ask for help means choosing to struggle unnecessarily when someone could save you hours or weeks. Every successful person you admire got there by leveraging other people's knowledge. Asking for help is a skill, not a weakness.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'psychology',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.pride,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: -3,
      statSocial: -3,
    ),

    // 2. Dismiss someone's feedback
    PremadeHabitsTableData(
      id: 'premade_habit_dismiss_feedback',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: "Dismiss someone's feedback",
      description:
          "When someone gives you feedback and your first instinct is to explain why they're wrong, that's a red flag. Dismissing feedback - especially from people who care about you - cuts off your best source of growth information. You don't have to agree with everything, but you do have to actually consider it before pushing back.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'forum',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.pride,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: -5,
      statSocial: -3,
    ),

    // 3. Need to have the last word
    PremadeHabitsTableData(
      id: 'premade_habit_last_word',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Need to have the last word',
      description:
          "The compulsion to get one more point in, to make sure you \"won\" the conversation - it's exhausting for everyone involved, including you. Having the last word doesn't mean you were right. It usually means the other person gave up trying to talk to you. Letting a conversation end without your final take is an underrated move.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'chat',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.pride,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: -3,
      statIntelligence: -2,
    ),

    // 4. Avoid admitting a mistake
    PremadeHabitsTableData(
      id: 'premade_habit_avoid_admitting_mistake',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Avoid admitting a mistake',
      description:
          "Doubling down when you're wrong doesn't protect your image - everyone can already see the mistake. What they're watching is how you handle it. People who admit mistakes quickly earn more respect than people who never seem to make them. The cover-up is always worse than the crime.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'brain',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.pride,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: -4,
      statSocial: -3,
    ),

    // 5. Look down on someone
    PremadeHabitsTableData(
      id: 'premade_habit_look_down_on_someone',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Look down on someone',
      description:
          "Feeling superior to someone - whether it's about money, intelligence, status, or lifestyle - says more about your insecurities than their shortcomings. Everyone is dealing with things you know nothing about. Looking down on people also shrinks your world because you only let in people you deem \"worthy.\" That's a lonely way to live.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'people',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.pride,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: -5,
      statCharisma: -3,
    ),

    // 6. Brag or show off
    PremadeHabitsTableData(
      id: 'premade_habit_brag',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Brag or show off',
      description:
          "There's a difference between sharing something you're proud of and making sure everyone knows how great you are. Bragging pushes people away because it makes the conversation about your need for validation, not genuine connection. The things that actually impress people are things they discover about you on their own.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'socialMedia',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.pride,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: -3,
      statCharisma: -3,
    ),

    // 7. Refuse to apologize
    PremadeHabitsTableData(
      id: 'premade_habit_refuse_to_apologize',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Refuse to apologize',
      description:
          'Knowing you should apologize and choosing not to is pride in its purest form. It values your ego over the relationship. A genuine apology costs nothing but a moment of discomfort, while refusing to apologize can cost you friendships and professional opportunities. The longer you wait, the harder it gets and the less it means.',
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'peace',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.pride,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: -5,
      statCharisma: -3,
    ),

    // 8. Lie to someone
    PremadeHabitsTableData(
      id: 'premade_habit_lie_to_someone',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Lie to someone',
      description:
          'Every lie creates a parallel reality you have to maintain. It might solve the immediate problem, but it builds a house of cards that gets more stressful over time. When the truth comes out - and it usually does - the damage is far worse than whatever you were trying to avoid. Trust, once broken, takes a long time to rebuild.',
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'emoticon',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.pride,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: -5,
      statIntelligence: -3,
    ),

    // 9. Interrupt others
    PremadeHabitsTableData(
      id: 'premade_habit_interrupt_others',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Interrupt others',
      description:
          "Cutting someone off mid-sentence sends a clear message: what you have to say matters more than what they're saying. Most people don't realize how often they do it. It kills conversations, makes people feel unheard, and means you're formulating your response instead of actually listening. Try waiting two seconds after someone finishes before you speak.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'chat',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.pride,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: -3,
      statCharisma: -2,
    ),

    // 10. Pretend to know something you don't
    PremadeHabitsTableData(
      id: 'premade_habit_pretend_to_know',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: "Pretend to know something you don't",
      description:
          "Nodding along and pretending you understand when you don't is a trap. It blocks you from learning the thing, and people eventually figure out you were faking. Saying \"I don't know\" or \"can you explain that?\" is disarming - it shows confidence and makes people want to help you. Nobody expects you to know everything.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'brain',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.pride,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statIntelligence: -4,
      statSocial: -2,
    ),

    // Sloth (10 habits)

    // 1. Hit snooze repeatedly
    PremadeHabitsTableData(
      id: 'premade_habit_hit_snooze',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Hit snooze repeatedly',
      description:
          "Those extra 10-minute chunks of fragmented sleep aren't actually restful - they just make it harder to get up each time. Hitting snooze is the first decision of your day, and it's a decision to avoid discomfort. It sets the tone for how you'll handle everything else that follows. Put your alarm across the room if you have to.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'alarm',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.sloth,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: -3,
      statStrength: -2,
    ),

    // 2. Procrastinate on important tasks
    PremadeHabitsTableData(
      id: 'premade_habit_procrastinate',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Procrastinate on important tasks',
      description:
          "Procrastination isn't laziness - it's usually avoidance of discomfort. The task feels overwhelming, boring, or threatening to your ego, so your brain offers easier alternatives. The problem is that the task doesn't go away; it just accumulates stress interest. Starting is almost always the hardest part - commit to just 5 minutes and momentum usually takes over.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'hourglass',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.sloth,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: -5,
      statStrength: -2,
    ),

    // 3. Skip a planned workout
    PremadeHabitsTableData(
      id: 'premade_habit_skip_workout',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Skip a planned workout',
      description:
          "You had it on the calendar, you knew it was coming, and you talked yourself out of it anyway. Skipping one workout isn't a big deal, but the habit of skipping is. Each time you bail, it gets easier to bail next time. Your future self is counting on the version of you that shows up even when motivation is gone.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'workout',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.sloth,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statStrength: -5,
      statWillpower: -4,
    ),

    // 4. Leave tasks half-finished
    PremadeHabitsTableData(
      id: 'premade_habit_leave_tasks_half_finished',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Leave tasks half-finished',
      description:
          'Starting things feels productive. Finishing them is where the actual value is. Leaving tasks 80% done means you carry the mental weight of unfinished work without getting any of the relief of completion. A half-finished project is worse than an unstarted one because it clutters both your to-do list and your headspace.',
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'checklist',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.sloth,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: -4,
      statStrength: -2,
    ),

    // 5. Cancel plans out of laziness
    PremadeHabitsTableData(
      id: 'premade_habit_cancel_plans',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Cancel plans out of laziness',
      description:
          "You agreed to something when you had energy, and now that the time has come, the couch is winning. Canceling occasionally is fine - doing it regularly makes you the person people stop inviting. Relationships need follow-through just as much as work does. Most of the time, you'll be glad you went once you're actually there.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'people',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.sloth,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: -4,
      statStrength: -2,
    ),

    // 6. Avoid a difficult conversation
    PremadeHabitsTableData(
      id: 'premade_habit_avoid_difficult_conversation',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Avoid a difficult conversation',
      description:
          "The conversation you've been putting off isn't getting easier with time - it's getting harder. Unresolved issues don't disappear; they fester and make the eventual conversation worse. Whether it's with a boss, partner, or friend, the temporary discomfort of speaking up is almost always less painful than the long-term cost of staying silent.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'chat',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.sloth,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: -4,
      statSocial: -3,
    ),

    // 7. Show up late
    PremadeHabitsTableData(
      id: 'premade_habit_show_up_late',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Show up late',
      description:
          "Being consistently late tells people their time matters less than yours. It doesn't matter if you're \"just 5 minutes late\" - it's a pattern that chips away at how seriously people take you. Punctuality is one of the easiest ways to show respect and build a reputation as someone reliable.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'timer',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.sloth,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: -3,
      statCharisma: -2,
    ),

    // 8. Put off replying to messages
    PremadeHabitsTableData(
      id: 'premade_habit_put_off_replying',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Put off replying to messages',
      description:
          "That text you've been meaning to reply to for three days? It's taking up more mental energy sitting in your \"I'll get to it later\" pile than it would to just answer. Delayed responses strain relationships and make simple logistics unnecessarily complicated. If it takes less than two minutes, reply now.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'phone',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.sloth,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: -2,
      statSocial: -2,
    ),

    // 9. Skip a chore or responsibility
    PremadeHabitsTableData(
      id: 'premade_habit_skip_chore',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Skip a chore or responsibility',
      description:
          "Dishes in the sink, laundry piling up, that thing you said you'd handle - every skipped responsibility adds to a background hum of low-grade stress. Your environment reflects your mental state and also shapes it. Staying on top of small responsibilities builds the discipline muscle for bigger ones.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'home',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.sloth,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: -3,
      statStrength: -2,
    ),

    // 10. Order takeout instead of cooking
    PremadeHabitsTableData(
      id: 'premade_habit_order_takeout',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Order takeout instead of cooking',
      description:
          "There's nothing wrong with takeout sometimes. But when \"I'll just order something\" becomes your default because cooking feels like too much effort, you're losing money, eating worse, and avoiding a basic life skill. A simple home-cooked meal takes 20-30 minutes and costs a fraction of delivery. The convenience tax adds up fast.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'restaurant',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.sloth,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: -2,
      statVitality: -2,
    ),

    // Lust (10 habits)

    // 1. Doomscroll social media
    PremadeHabitsTableData(
      id: 'premade_habit_doomscroll_social_media',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Doomscroll social media',
      description:
          "You open the app to \"just check something\" and 45 minutes vanish. Social media is engineered to hijack your attention - the feed is infinite, the content is optimized for engagement, and your brain gets micro-doses of dopamine that keep you scrolling. The time spent isn't the worst part - it's the residual brain fog and the things you didn't do instead.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'socialMedia',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.lust,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: -5,
      statWillpower: -4,
    ),

    // 2. Binge-watch TV or YouTube
    PremadeHabitsTableData(
      id: 'premade_habit_binge_watch',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Binge-watch TV or YouTube',
      description:
          "One episode turns into four. One video turns into an hour-long rabbit hole. Binge-watching isn't relaxation - it's avoidance disguised as entertainment. You know the difference between watching something you chose and enjoy versus mindlessly hitting \"next episode\" because getting up feels like too much effort. The latter leaves you feeling worse, not better.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'movie',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.lust,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: -4,
      statWillpower: -3,
    ),

    // 3. Play games excessively
    PremadeHabitsTableData(
      id: 'premade_habit_play_games_excessively',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Play games excessively',
      description:
          "Gaming in moderation is fine. Gaming for 4+ hours when you have things to do is avoidance. The problem is that games are designed to give you a sense of progress and achievement that real life delivers much more slowly. When the virtual progress starts replacing real progress - in your career, health, or relationships - that's when it becomes a problem.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'gaming',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.lust,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: -4,
      statWillpower: -4,
    ),

    // 4. Check your phone compulsively
    PremadeHabitsTableData(
      id: 'premade_habit_check_phone_compulsively',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Check your phone compulsively',
      description:
          "Picking up your phone without any intention - just to check, to see if anything happened - is a compulsive behavior most people don't even notice they're doing. The average person checks their phone 80+ times a day. Each check fragments your attention and makes deep focus harder. It's not about using your phone less - it's about using it intentionally.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'smartphone',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.lust,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: -4,
      statWillpower: -3,
    ),

    // 5. Browse the internet mindlessly
    PremadeHabitsTableData(
      id: 'premade_habit_mindless_browsing',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Browse the internet mindlessly',
      description:
          "You open a browser to look something up and 30 minutes later you're reading about something completely unrelated. Mindless browsing is the digital equivalent of wandering a mall with no shopping list - you'll always find something to consume, but rarely anything you needed. Notice the difference between directed searching and aimless clicking.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'web',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.lust,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: -3,
      statWillpower: -3,
    ),

    // 6. Watch pornography
    PremadeHabitsTableData(
      id: 'premade_habit_watch_pornography',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Watch pornography',
      description:
          "Frequent porn consumption rewires your brain's dopamine response in ways that affect motivation, sexual function, and how you perceive real relationships. It escalates - you need more novelty to get the same response, which trains your brain to be dissatisfied with normal experiences. This is one of the hardest habits to break because it's private, free, and instantly available.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'screenTime',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.lust,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: -5,
      statWillpower: -5,
    ),

    // 7. Shop online impulsively
    PremadeHabitsTableData(
      id: 'premade_habit_shop_online_impulsively',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Shop online impulsively',
      description:
          "One-click ordering makes it dangerously easy to buy things you don't need in the heat of the moment. The dopamine hit comes from the purchase, not the product - which is why the excitement fades before the package arrives. If you wouldn't drive to a store to buy it, you don't actually want it. Delete saved credit cards from shopping apps.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'shopping',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.lust,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: -3,
      statWillpower: -4,
    ),

    // 8. Smoke a cigarette
    PremadeHabitsTableData(
      id: 'premade_habit_smoke_cigarette',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Smoke a cigarette',
      description:
          'Every cigarette delivers nicotine to your brain in under 10 seconds, creating one of the strongest chemical dependencies there is. Beyond addiction, smoking damages virtually every organ in your body and cuts years off your life. The "stress relief" you feel is actually just relieving the withdrawal that the last cigarette created. Each one makes quitting harder.',
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'fire',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.lust,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: -6,
      statWillpower: -5,
    ),

    // 9. Vape
    PremadeHabitsTableData(
      id: 'premade_habit_vape',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Vape',
      description:
          "Vaping delivers nicotine more efficiently than cigarettes, which means dependency builds faster. The \"it's healthier than smoking\" argument isn't a good reason to vape - it's still nicotine addiction with unknown long-term respiratory effects. The convenience of vaping (no smell, no stepping outside) makes it easier to do more often, which deepens the dependency.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'cloud',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.lust,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: -5,
      statWillpower: -4,
    ),

    // 10. Use your phone in bed
    PremadeHabitsTableData(
      id: 'premade_habit_phone_in_bed',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Use your phone in bed',
      description:
          "Blue light from screens suppresses melatonin production and tricks your brain into thinking it's still daytime. But the bigger issue is that scrolling in bed trains your brain to associate your bed with stimulation instead of sleep. The result is taking longer to fall asleep and getting lower quality sleep when you do. Charge your phone in another room.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'nightlight',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.lust,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: -4,
      statVitality: -3,
    ),

    // Gluttony (9 habits)

    // 1. Binge eat or overeat
    PremadeHabitsTableData(
      id: 'premade_habit_binge_eat',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Binge eat or overeat',
      description:
          "Eating past the point of fullness until you feel physically uncomfortable isn't about hunger - it's usually about numbing an emotion or filling a void. Binge eating creates a cycle of guilt and restriction that leads to more bingeing. Learning to eat slowly and check in with your body's actual hunger signals is the foundation of breaking this pattern.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'restaurant',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.gluttony,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: -5,
      statWillpower: -4,
    ),

    // 2. Eat junk food
    PremadeHabitsTableData(
      id: 'premade_habit_eat_junk_food',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Eat junk food',
      description:
          'Junk food is engineered to be hyper-palatable - the combination of sugar, salt, and fat triggers reward pathways that make it hard to stop. Occasional junk food is normal. When it becomes a regular part of your diet, it displaces the nutrients your body actually needs and drives inflammation, energy crashes, and weight gain. Notice the pattern and reduce gradually.',
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'cake',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.gluttony,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: -4,
      statWillpower: -2,
    ),

    // 3. Drink alcohol excessively
    PremadeHabitsTableData(
      id: 'premade_habit_drink_alcohol',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Drink alcohol excessively',
      description:
          "A drink or two socially is one thing. Regularly drinking to the point where it affects your next day is another. Excessive alcohol disrupts sleep (even though it makes you pass out faster), damages your liver, adds empty calories, and impairs judgment. The line between \"social drinking\" and \"problem drinking\" moves gradually, and it's easy to miss.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'localBar',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.gluttony,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: -5,
      statWillpower: -4,
    ),

    // 4. Snack late at night
    PremadeHabitsTableData(
      id: 'premade_habit_late_night_snacking',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Snack late at night',
      description:
          "Late-night snacking is rarely about hunger - it's about boredom, habit, or the need for comfort at the end of the day. Eating close to bedtime disrupts sleep quality and digestion. The calories also tend to be from whatever's easiest to grab, which is usually not the healthiest option. If you're genuinely hungry, eat something light. If you're bored, you need a different solution.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'dinner',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.gluttony,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: -3,
      statWillpower: -2,
    ),

    // 5. Drink sugary beverages
    PremadeHabitsTableData(
      id: 'premade_habit_sugary_beverages',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Drink sugary beverages',
      description:
          "Soda, energy drinks, sweetened coffee, juice - liquid sugar is one of the biggest sources of empty calories in most diets. Your body doesn't register liquid calories the same way it registers food, so you end up consuming hundreds of extra calories without feeling any fuller. Switching to water, black coffee, or unsweetened alternatives eliminates a massive sugar source.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'noDrinks',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.gluttony,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: -3,
      statWillpower: -2,
    ),

    // 6. Stress eat
    PremadeHabitsTableData(
      id: 'premade_habit_stress_eat',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Stress eat',
      description:
          "Using food to manage stress works in the moment because eating triggers a temporary dopamine release. But it doesn't address the stress - it just adds guilt on top of whatever was bothering you. The key is noticing when you're eating because you're stressed versus eating because you're hungry. Once you catch the pattern, you can find better coping mechanisms.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'nutrition',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.gluttony,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: -3,
      statWillpower: -3,
    ),

    // 7. Eat out of boredom
    PremadeHabitsTableData(
      id: 'premade_habit_eat_out_of_boredom',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Eat out of boredom',
      description:
          "Wandering to the kitchen because you don't know what else to do is one of the most common eating habits that has nothing to do with hunger. Boredom eating adds calories your body doesn't need and reinforces the association between \"nothing to do\" and \"time to eat.\" When you catch yourself reaching for food out of boredom, ask what you actually need - often it's stimulation, not food.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'iceCream',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.gluttony,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: -3,
      statWillpower: -3,
    ),

    // 8. Eat too fast
    PremadeHabitsTableData(
      id: 'premade_habit_eat_too_fast',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Eat too fast',
      description:
          "It takes about 20 minutes for your brain to register that you're full. If you finish your meal in 5, you've blown past that signal and eaten more than you needed. Eating fast also impairs digestion and reduces the enjoyment of the food itself. Slow down, chew properly, and put your fork down between bites. It sounds basic, but most people don't do it.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'speed',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.gluttony,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: -3,
      statClarity: -2,
    ),

    // 9. Skip a meal then overeat later
    PremadeHabitsTableData(
      id: 'premade_habit_skip_meal_overeat',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Skip a meal then overeat later',
      description:
          "Skipping meals tanks your blood sugar, kills your focus, and makes you ravenous by the next meal - which leads to overeating and poor food choices. The \"I'll save calories by skipping\" logic backfires because your body compensates by craving high-calorie food later. Regular, balanced meals keep your energy stable and prevent the feast-or-famine cycle.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'breakfast',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.gluttony,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statVitality: -4,
      statWillpower: -3,
    ),

    // Envy (7 habits)

    // 1. Compare yourself on social media
    PremadeHabitsTableData(
      id: 'premade_habit_compare_on_social_media',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Compare yourself on social media',
      description:
          "You're comparing your behind-the-scenes to everyone else's highlight reel. Social media shows curated snapshots of people's best moments - not the anxiety, failures, and boring days that make up 95% of real life. Scrolling through other people's wins while feeling stuck in your own life doesn't motivate you; it just makes you feel worse. Mute or unfollow accounts that trigger this.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'socialMedia',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.envy,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: -5,
      statSocial: -3,
    ),

    // 2. Resent someone's success
    PremadeHabitsTableData(
      id: 'premade_habit_resent_success',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: "Resent someone's success",
      description:
          "When someone you know succeeds and your gut reaction is bitterness instead of happiness for them, that's worth examining. Resenting others' success doesn't slow them down - it just keeps you focused on what you don't have instead of what you could be building. Their success isn't your failure. The energy spent on resentment is better spent on your own progress.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'psychology',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.envy,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: -4,
      statSocial: -4,
    ),

    // 3. Stalk an ex online
    PremadeHabitsTableData(
      id: 'premade_habit_stalk_ex_online',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Stalk an ex online',
      description:
          "Checking your ex's profile to see who they're with, what they're doing, and whether they're happier without you is emotional self-harm. Every time you look, you reopen the wound and delay your own healing. The information you find either hurts you or gives you false hope - neither is useful. Block, mute, or unfollow. Your future self will thank you.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'smartphone',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.envy,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: -5,
      statSocial: -3,
    ),

    // 4. Keep score in a relationship
    PremadeHabitsTableData(
      id: 'premade_habit_keep_score',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Keep score in a relationship',
      description:
          "\"I did the dishes last time.\" \"I always initiate plans.\" Keeping a mental tally of who did what turns a relationship into a transaction. It breeds resentment and makes every interaction a potential grievance. Healthy relationships aren't perfectly balanced at every moment - they're balanced over time, with both people contributing without counting.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'people',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.envy,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: -4,
      statClarity: -3,
    ),

    // 5. Obsess over what others have
    PremadeHabitsTableData(
      id: 'premade_habit_obsess_over_others',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Obsess over what others have',
      description:
          "Fixating on someone else's car, apartment, relationship, or career keeps your attention locked on what you lack instead of what you can build. There will always be someone with more than you - that never changes regardless of how successful you get. The only comparison that matters is you versus who you were six months ago.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'brain',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.envy,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: -5,
      statSocial: -2,
    ),

    // 6. Dismiss someone's achievement
    PremadeHabitsTableData(
      id: 'premade_habit_dismiss_achievement',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: "Dismiss someone's achievement",
      description:
          "\"They were just lucky.\" \"Anyone could do that.\" Dismissing what someone accomplished to protect your own ego is a sign of insecurity, not confidence. It damages relationships because people notice when you can't be genuinely happy for them. Celebrating someone's win costs you nothing and strengthens the relationship.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'medal',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.envy,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: -4,
      statClarity: -2,
    ),

    // 7. Check your likes and follower count
    PremadeHabitsTableData(
      id: 'premade_habit_check_likes_followers',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Check your likes and follower count',
      description:
          "Checking how many people liked your post or whether your follower count went up ties your self-worth to metrics that are essentially meaningless. The number of likes you get has no correlation with the quality of your life, your relationships, or your actual achievements. It's a dopamine slot machine that keeps you coming back for validation you don't need.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'trending',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.envy,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: -4,
      statSocial: -2,
    ),

    // Greed (7 habits)

    // 1. Make an impulse purchase
    PremadeHabitsTableData(
      id: 'premade_habit_impulse_purchase',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Make an impulse purchase',
      description:
          "The excitement of buying something fades faster than the credit card charge. Impulse purchases are driven by emotion, not need - and the satisfaction rarely lasts past unboxing. Before buying anything non-essential, wait 24-48 hours. If you still want it after sleeping on it, it might be worth it. Most of the time, you'll forget about it entirely.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'shopping',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.greed,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: -3,
      statWillpower: -4,
    ),

    // 2. Hoard things you don't need
    PremadeHabitsTableData(
      id: 'premade_habit_hoard_things',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: "Hoard things you don't need",
      description:
          "Keeping things \"just in case\" eventually fills your space with stuff you never use. Hoarding creates physical clutter that becomes mental clutter. If you haven't used it in a year, you almost certainly won't. Letting go of possessions is uncomfortable, but the freedom from a cleaner, lighter space is worth it.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'archive',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.greed,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: -3,
      statSocial: -2,
    ),

    // 3. Overwork at the expense of health
    PremadeHabitsTableData(
      id: 'premade_habit_overwork',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Overwork at the expense of health',
      description:
          "Working 60+ hour weeks might feel productive, but you're borrowing from your health, relationships, and future cognitive ability to get marginal returns now. Burnout doesn't come with a warning - it hits suddenly after months of \"I'm fine, just busy.\" No amount of career success is worth it if your health collapses or your relationships fall apart.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'work',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.greed,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: -4,
      statVitality: -4,
    ),

    // 4. Gamble
    PremadeHabitsTableData(
      id: 'premade_habit_gamble',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Gamble',
      description:
          "Gambling - whether it's sports betting, poker, or casino games - is mathematically designed so you lose over time. The occasional win creates a dopamine response that keeps you chasing losses. Online betting apps have made this especially dangerous because they're always available and the friction to bet is near zero. The house always wins. Always.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'dice',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.greed,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: -5,
      statWillpower: -5,
    ),

    // 5. Buy something just because it's on sale
    PremadeHabitsTableData(
      id: 'premade_habit_buy_on_sale',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: "Buy something just because it's on sale",
      description:
          "A 50% discount on something you don't need is still 100% wasted money. Sales create artificial urgency that makes you feel like you're being smart with money when you're actually spending more than you would have otherwise. The question isn't \"is this a good deal?\" - it's \"would I buy this at full price?\" If the answer is no, the sale price doesn't change anything.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'sell',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.greed,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: -2,
      statWillpower: -3,
    ),

    // 6. Spend to impress others
    PremadeHabitsTableData(
      id: 'premade_habit_spend_to_impress',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Spend to impress others',
      description:
          "Buying things to signal status - expensive clothes, cars, dinners - is spending money you might not have to impress people who don't care as much as you think. The people worth having in your life aren't evaluating you based on your purchases. The irony is that the truly wealthy people are often the least flashy, because they don't need external validation.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'creditCard',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.greed,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statSocial: -3,
      statClarity: -3,
    ),

    // 7. Check stock or crypto prices obsessively
    PremadeHabitsTableData(
      id: 'premade_habit_check_stock_prices',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Check stock or crypto prices obsessively',
      description:
          "Checking your portfolio every hour doesn't make it grow faster - it just ties your emotional state to daily market noise. Markets fluctuate constantly, and obsessive price-checking leads to anxiety-driven decisions like panic selling or FOMO buying. If your investment strategy is sound, it shouldn't require constant monitoring. Check weekly or monthly, not hourly.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'investment',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.greed,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statClarity: -4,
      statWillpower: -3,
    ),

    // Other demon (1 habit)

    // 1. Bite your nails
    PremadeHabitsTableData(
      id: 'premade_habit_bite_nails',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Bite your nails',
      description:
          "Nail biting is a nervous habit that most people develop young and carry into adulthood without thinking about it. It's usually triggered by stress, boredom, or anxiety. Beyond the obvious hygiene issues (your fingers touch everything), chronic nail biting can damage your teeth and the skin around your nails. Awareness is half the battle - once you notice the trigger, you can redirect it.",
      isBadHabit: true,
      acceptedUnitType: UnitType.times,
      unitId: DefaultDbData.unitTimesId,
      intervalId: DefaultDbData.intervalDaily1TimesAllWeekId,
      iconCode: 'firstAid',
      bannerImageLocalPath:
          'lib/app/assets/images/habit_banners/habit_banner.png',
      categoryType: HabitCategoryType.otherDemon,
      numberOfUsers: 0,
      isArchived: false,
      isGoalExclusive: false,
      statWillpower: -2,
      statVitality: -1,
    ),
  ];
}
