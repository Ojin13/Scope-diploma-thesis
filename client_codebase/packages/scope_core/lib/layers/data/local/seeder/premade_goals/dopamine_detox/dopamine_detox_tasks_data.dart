import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/dopamine_detox/dopamine_detox_ids.dart';

class DopamineDetoxTasksData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  static List<PremadeTasksTableData> tasks = [
    // Week 1, Day 1 - Ground Zero (5 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w1d1_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Check your screen time report and write down your daily average and top 3 apps',
      description:
          'Every phone tracks this. Open the report right now and note '
          'the daily average plus which three apps consume the most time. Do not '
          'round down. The honest number is the only one that matters. This is your '
          'baseline - the number you will measure everything against.',
      premadeGoalId: DopamineDetoxIds.w1d1,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d1_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Delete your biggest time-sink app right now',
      description:
          'Not your messaging apps or tools you need for work. The one '
          'you open reflexively when you have three seconds of downtime. Delete it '
          'from your phone. Not move it, not hide it - delete it. You can always '
          'reinstall it in 30 days if you decide you actually want it back.',
      premadeGoalId: DopamineDetoxIds.w1d1,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d1_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Turn off all non-essential notifications',
      description:
          'Keep calls, direct messages from real people, and calendar '
          'reminders. Disable everything else - every app alert, every news ping, '
          'every promotional notification. This takes 2 minutes and immediately '
          'changes how your phone interacts with your brain.',
      premadeGoalId: DopamineDetoxIds.w1d1,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d1_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Set up a charging station outside your bedroom - your phone sleeps somewhere else tonight',
      description:
          'From tonight onward, your phone does not enter your bedroom. '
          'This single change eliminates the two highest-dependency moments - '
          'scrolling before sleep and checking your phone the instant you wake up. '
          'Find a spot, plug in a cable, and move your phone there now.',
      premadeGoalId: DopamineDetoxIds.w1d1,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d1_t5',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Write one sentence: what you want to be different about your attention in 30 days',
      description:
          'Not a paragraph. One clear sentence. This is your north star '
          'for the month. You will reread it at the halfway mark and again on the '
          'last day. Make it specific enough that future you can measure whether '
          'you got there.',
      premadeGoalId: DopamineDetoxIds.w1d1,
      sortOrder: 4,
    ),

    // Week 1, Day 2 - Recon (4 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w1d2_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Track every time you reach for your phone today and note why',
      description:
          'Keep a tally. Every single pickup - whether you follow '
          'through or not. Next to each mark, write one word for why. Bored. '
          'Anxious. Habit. Notification. By tonight you will have a map of your '
          'triggers.',
      premadeGoalId: DopamineDetoxIds.w1d2,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d2_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Categorize your pickups into three buckets - environmental, emotional, and habitual',
      description:
          'Look at your tally from today. Which pickups were triggered '
          'by a sound or visual cue? Which were driven by an emotion? Which happened '
          'at a specific moment you always check your phone? This tells you where '
          'the biggest leaks are.',
      premadeGoalId: DopamineDetoxIds.w1d2,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d2_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Move all social media and entertainment apps off your home screen into a folder',
      description:
          'Not deleting them yet - just adding one layer of friction. '
          'Research shows that even one second of added effort before opening an app '
          'cuts mindless usage by 20 to 30 percent. Make the default screen boring '
          'on purpose.',
      premadeGoalId: DopamineDetoxIds.w1d2,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d2_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Calculate your annual screen time: daily average times 365 divided by 24',
      description:
          'This puts the number in perspective. Four hours a day is 61 '
          'full days per year - two entire months of your life staring at a screen. '
          'Write the number down next to your daily average. Let it sink in.',
      premadeGoalId: DopamineDetoxIds.w1d2,
      sortOrder: 4,
    ),

    // Week 1, Day 3 - First Silence (5 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w1d3_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Do a 1-hour screen-free block - no phone, no laptop, no TV',
      description:
          'Set a timer and put every screen out of reach. Not in your '
          'pocket on silent - physically in another room. One hour. Do whatever you '
          'want except use a screen. Notice the urges as they come and let them '
          'pass.',
      premadeGoalId: DopamineDetoxIds.w1d3,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d3_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Write down every urge to check your phone that hit during the hour',
      description:
          'How many times did you reach for something that was not there? '
          'What triggered each urge? This list is objective proof of how automatic '
          'the behavior has become.',
      premadeGoalId: DopamineDetoxIds.w1d3,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d3_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Notice how you feel at the end of the hour compared to the start',
      description:
          'Most people report initial restlessness that peaks around '
          '15 to 20 minutes and then gradually fades. By the end of the hour, '
          'something shifts. Describe what you felt in one or two words.',
      premadeGoalId: DopamineDetoxIds.w1d3,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d3_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Set your phone to grayscale mode',
      description:
          'Go into your accessibility or display settings and switch '
          'to grayscale. Color is one of the primary tools apps use to grab your '
          'attention - red notification badges, vibrant thumbnails, bright icons. '
          'Removing color makes your phone functional but boring. Leave it on for '
          'the rest of the month.',
      premadeGoalId: DopamineDetoxIds.w1d3,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d3_t5',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'When you wake up tomorrow, do not touch your phone for the first 30 minutes',
      description:
          'Your phone is already outside the bedroom. Tomorrow morning, '
          'leave it there. Drink water, stretch, look outside. Thirty minutes of '
          'your own thoughts before the world gets a say. This is the seed of a '
          'habit that will grow across the entire month.',
      premadeGoalId: DopamineDetoxIds.w1d3,
      sortOrder: 4,
    ),

    // Week 1, Day 4 - The Arsenal (4 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w1d4_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Write a list of 10 things you can do without a screen that you actually enjoy',
      description:
          'Not things you think you should enjoy. Things you actually '
          'enjoy or used to enjoy before screens took over. Walking, cooking, '
          'drawing, playing an instrument, reading, stretching, talking to someone, '
          'building something, playing a sport, sitting outside. Get to 10.',
      premadeGoalId: DopamineDetoxIds.w1d4,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d4_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Pick three items from your list and make them physically accessible right now',
      description:
          'Put the book on your couch. Leave the sketch pad on the '
          'table. Set the guitar next to your chair. Place the deck of cards where '
          'you sit. The goal is that when the urge to scroll hits, an alternative '
          "is within arm's reach.",
      premadeGoalId: DopamineDetoxIds.w1d4,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d4_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Do one activity from your list for 20 minutes right now',
      description:
          'Pick whichever one appeals to you most and do it for 20 '
          'minutes. This is not a test. It is a reminder that you used to be able '
          'to entertain yourself without a screen and you still can.',
      premadeGoalId: DopamineDetoxIds.w1d4,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d4_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Compare your phone pickup count today to Day 2 - is the number moving?',
      description:
          'Even a rough estimate. Fewer pickups means the environmental '
          'changes are working. Same or more means the emotional triggers are '
          'stronger than the friction you added. Both answers are useful data.',
      premadeGoalId: DopamineDetoxIds.w1d4,
      sortOrder: 4,
    ),

    // Week 1, Day 5 - Dark Mode (5 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w1d5_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Plan your screen-free evening before it starts - decide exactly what you will do',
      description:
          'Implementation intentions with specific time and activity are '
          'two to three times more effective than vague plans. Write down what you '
          'will do between dinner and bed tonight. No screens allowed in the plan.',
      premadeGoalId: DopamineDetoxIds.w1d5,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d5_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'At dinner time, put your phone on the charger outside your main living area',
      description:
          'Not just in another room - on the charger. This adds two '
          'layers of friction: distance and the knowledge that moving it disrupts '
          'the charging. Keep it there until morning.',
      premadeGoalId: DopamineDetoxIds.w1d5,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d5_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Spend the entire evening without screens - follow your plan',
      description:
          'From dinner until you go to bed. Cook, eat, read, talk, walk, '
          'stretch, play, sit. Whatever you planned. When the urge hits, notice it, '
          'let it pass, and return to what you were doing. It gets easier after '
          'the first 20 minutes.',
      premadeGoalId: DopamineDetoxIds.w1d5,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d5_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Notice the quality of your sleep tonight compared to screen-heavy evenings',
      description:
          'Blue light suppresses melatonin and stimulating content keeps '
          'your brain in alert mode. Tonight your brain has been winding down '
          'naturally for hours. Pay attention to how quickly you fall asleep and '
          'how you feel when you wake up.',
      premadeGoalId: DopamineDetoxIds.w1d5,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d5_t5',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'When you wake up tomorrow, do not touch your phone for the first 30 minutes',
      description:
          'Your morning starts when YOU decide, not when notifications '
          'do. Drink water, stretch, look outside. Thirty minutes of your own '
          'thoughts before the world gets a say.',
      premadeGoalId: DopamineDetoxIds.w1d5,
      sortOrder: 4,
    ),

    // Week 1, Day 6 - The Long Quiet (5 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w1d6_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Do a 2-hour screen-free block during your highest-energy part of the day',
      description:
          'Double the time from Day 3. Choose the part of your day when '
          'you feel most alert and productive. Two hours of undistracted time. This '
          'is what your attention is capable of when nothing is fragmenting it.',
      premadeGoalId: DopamineDetoxIds.w1d6,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d6_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'During the block, sit with nothing to do for at least 10 minutes',
      description:
          'No activity, no book, no music. Just sit. This is the hardest '
          'task in the goal so far. Your brain will scream for stimulation. Let it. '
          'The ability to sit with nothing is the foundation that everything else '
          'in this month builds on.',
      premadeGoalId: DopamineDetoxIds.w1d6,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d6_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Write down every thought and urge that surfaced during the 10 minutes of nothing',
      description:
          'Not to analyze. Just to capture. What did your mind reach '
          'for? What did you want to check? What anxiety or restlessness appeared? '
          "This is your brain's dependency map in raw form.",
      premadeGoalId: DopamineDetoxIds.w1d6,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d6_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Check your screen time for this week and compare it to your Day 1 baseline',
      description:
          'Six days in. Has the daily average moved? Even a 30-minute '
          'drop across a full day proves that the friction and replacement strategy '
          'is working. The trend matters more than any single day.',
      premadeGoalId: DopamineDetoxIds.w1d6,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d6_t5',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Do your digital detox habit if you have not already - extend it longer than yesterday',
      description:
          'Your daily screen-free habit is the backbone of this entire '
          'month. Each day, push the window a little further. Today try to beat '
          'your longest screen-free stretch so far. Your Mage soldier gets stronger '
          'with every completion.',
      premadeGoalId: DopamineDetoxIds.w1d6,
      sortOrder: 4,
    ),

    // Week 1, Day 7 - Field Report (3 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w1d7_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Compare your current screen time daily average to your Day 1 number',
      description:
          'Both numbers side by side. Write them down. This is your '
          'first proof point. Any reduction at all in one week - while still having '
          'access to everything - shows that awareness and friction work.',
      premadeGoalId: DopamineDetoxIds.w1d7,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d7_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Write down the single hardest moment of the week and what you did about it',
      description:
          'The moment you most wanted to give in. The strongest urge, '
          'the most uncomfortable silence, the worst boredom. Did you power through '
          'or cave? Both answers are equally useful - one shows strength, the other '
          'shows where to focus next.',
      premadeGoalId: DopamineDetoxIds.w1d7,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w1d7_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Identify one change from this week you will keep permanently regardless of how the month goes',
      description:
          'Phone outside the bedroom, notifications off, grayscale, '
          'the replacement list. Pick the one that felt most impactful and commit '
          'to keeping it. This is your insurance policy - even if you regress on '
          'everything else, this stays. Your soldiers are ready for their first '
          'dungeon.',
      premadeGoalId: DopamineDetoxIds.w1d7,
      sortOrder: 2,
    ),

    // Week 2, Day 1 - Dawn Patrol (5 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w2d1_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Do not touch your phone for the first 60 minutes after waking',
      description:
          'Your phone is on the charger outside your bedroom. Leave it '
          'there. Drink water, stretch, eat breakfast, get ready. Sixty minutes of '
          'morning that belongs entirely to you. Notice how different it feels to '
          'start the day without input.',
      premadeGoalId: DopamineDetoxIds.w2d1,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d1_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Eat breakfast without any screen - just the food and your thoughts',
      description:
          'No phone, no TV, no laptop. Just eat. Taste the food. Look '
          'around. Let your mind wander. Mindful eating is one of the easiest '
          'entry points to being present without stimulation.',
      premadeGoalId: DopamineDetoxIds.w2d1,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d1_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Do your boredom session - 10 minutes of nothing, outside if possible',
      description:
          'Your embrace boredom habit continues. Sit somewhere with no '
          'phone, no book, no music. Just exist for 10 minutes. If the weather '
          'allows, do it outside - fresh air plus stillness is the most restorative '
          'combination available. Your Healer soldier grows stronger with every '
          'session.',
      premadeGoalId: DopamineDetoxIds.w2d1,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d1_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Read for 30 minutes - physical book or e-reader with notifications off',
      description:
          'Your reading habit starts now. Choose any book that genuinely '
          'interests you. No phone within reach. Thirty minutes of single-source '
          'attention. This is what sustained focus feels like when nothing is '
          'competing for it.',
      premadeGoalId: DopamineDetoxIds.w2d1,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d1_t5',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Set a screen curfew for the rest of the week - no screens after 9 PM',
      description:
          'Pick a time that gives you at least one hour of screen-free '
          'wind-down before sleep. Announce it to yourself or someone who will hold '
          'you to it. This becomes your nightly boundary.',
      premadeGoalId: DopamineDetoxIds.w2d1,
      sortOrder: 4,
    ),

    // Week 2, Day 2 - The Sit (4 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w2d2_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Sit for 20 minutes with absolutely nothing - no phone, no book, no music, no activity',
      description:
          'Find a comfortable spot. Set a timer you cannot see. Close '
          'your eyes or look at a wall. Twenty minutes. Your mind will race, then '
          'slow, then possibly arrive somewhere interesting. Do not try to meditate '
          'or think about anything specific. Just exist.',
      premadeGoalId: DopamineDetoxIds.w2d2,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d2_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Write down anything interesting that surfaced during the sit',
      description:
          'A memory, an idea, a connection between things, an emotion. '
          'Something usually emerges when the noise stops long enough. If nothing '
          'did, that is fine too - the practice itself is the point.',
      premadeGoalId: DopamineDetoxIds.w2d2,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d2_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'No-phone morning streak - day 2 of 60 minutes without screens after waking',
      description:
          'Same as yesterday. Sixty minutes, phone on the charger. If '
          'you made it yesterday, it should feel slightly more natural today. If '
          'you caved, try again. Streaks matter more than perfection.',
      premadeGoalId: DopamineDetoxIds.w2d2,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d2_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Read for 30 minutes - notice if focusing on the page is easier than Day 1',
      description:
          'Same setup, same book. Pay attention to how long you can '
          'stay absorbed before your mind wanders. Early signs of attention '
          'restoration show up within days of reduced stimulation.',
      premadeGoalId: DopamineDetoxIds.w2d2,
      sortOrder: 4,
    ),

    // Week 2, Day 3 - No Man's Land (4 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w2d3_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Travel to work or your next destination without using your phone at all',
      description:
          'No music, no podcast, no scrolling, no messages. If you '
          'drive, just drive. If you take transit, just sit. If you walk, just '
          'walk. These in-between moments are where the deepest habits live '
          'because they are so automatic.',
      premadeGoalId: DopamineDetoxIds.w2d3,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d3_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'The next time you wait in a line or a waiting room, do not pull out your phone',
      description:
          'Just wait. Look around. Think. This is one of the hardest '
          'micro-challenges because the urge is entirely automatic. If you manage '
          'even one queue without your phone today, you have broken a pattern that '
          'most people never question.',
      premadeGoalId: DopamineDetoxIds.w2d3,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d3_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'No-phone morning - day 3 of the streak',
      description:
          'Sixty minutes, phone on charger. The mornings should be '
          'starting to feel like yours again.',
      premadeGoalId: DopamineDetoxIds.w2d3,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d3_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Do your boredom session somewhere new - a park bench, a quiet room, anywhere unfamiliar',
      description:
          'Same 10 minutes of nothing, different location. Changing the '
          'environment forces your brain to process new sensory input without '
          'reaching for a screen. Notice what your mind does when it has nothing '
          'familiar to latch onto.',
      premadeGoalId: DopamineDetoxIds.w2d3,
      sortOrder: 3,
    ),

    // Week 2, Day 4 - Locked In (5 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w2d4_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Do a 45-minute deep focus block - one task, no phone, no switching',
      description:
          'Pick something that matters and give it 45 unbroken minutes. '
          'Phone in another room. Browser tabs closed except what you need. Timer '
          'set. This is your new personal record for sustained attention during '
          'this goal. Track what you accomplish.',
      premadeGoalId: DopamineDetoxIds.w2d4,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d4_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Note what you accomplished in 45 minutes of undistracted work',
      description:
          'Write down what you got done. Most people are shocked at '
          'how much output 45 uninterrupted minutes produces compared to 3 hours '
          'of fragmented attention. This is the return on investment of everything '
          'you have been doing.',
      premadeGoalId: DopamineDetoxIds.w2d4,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d4_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'No-phone morning - day 4, notice if you stopped counting the minutes',
      description:
          'When the morning screen-free block stops feeling like '
          'deprivation and starts feeling like preference, something fundamental '
          'has shifted. Are you there yet?',
      premadeGoalId: DopamineDetoxIds.w2d4,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d4_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Read for 30 minutes - try to go longer if the book has momentum',
      description:
          'If you find yourself absorbed and wanting to continue past '
          '30 minutes, that is a sign that your sustained attention is recovering. '
          'Do not force it but do not stop yourself either.',
      premadeGoalId: DopamineDetoxIds.w2d4,
      sortOrder: 4,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d4_t5',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Screen curfew tonight - notice if the evening feels different than Week 1',
      description:
          'Same curfew time. But compare how the screen-free evening '
          'feels now versus your first one on W1 Day 5. Is the restlessness '
          'softer? Is the time easier to fill? Track the shift.',
      premadeGoalId: DopamineDetoxIds.w2d4,
      sortOrder: 5,
    ),

    // Week 2, Day 5 - Open Channel (4 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w2d5_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Meet or call someone and keep your phone completely out of sight for the entire interaction',
      description:
          'Not face-down on the table. Not in your pocket where you '
          'can feel it vibrate. Completely away. If meeting in person, leave it in '
          'a bag or your car. Research shows that even a visible phone reduces the '
          'quality of conversation and the sense of connection between people.',
      premadeGoalId: DopamineDetoxIds.w2d5,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d5_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Notice how the conversation felt compared to phone-present interactions',
      description:
          'More eye contact? Longer pauses? Deeper topics? More '
          'laughter? Most people report that phoneless interactions feel markedly '
          'different - more present, more engaging, sometimes uncomfortably '
          'intimate at first.',
      premadeGoalId: DopamineDetoxIds.w2d5,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d5_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'No-phone morning - day 5, the new default',
      description:
          'Five consecutive mornings without screens. This is officially '
          'a streak. If it has started feeling normal, you have built a new '
          'default. That is the whole mechanism.',
      premadeGoalId: DopamineDetoxIds.w2d5,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d5_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Extended boredom session - 15 minutes today, push past the habit minimum',
      description:
          'Five minutes longer than your daily habit. Sit with nothing '
          'and reflect on how your relationship with your phone has changed. What has shifted '
          'in two weeks? What still feels hard? Let your default mode network '
          'process it.',
      premadeGoalId: DopamineDetoxIds.w2d5,
      sortOrder: 3,
    ),

    // Week 2, Day 6 - Lights Out (5 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w2d6_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          "Plan tonight's screen-free evening with specific activities and times",
      description:
          'You did this in Week 1. This time you know what works and '
          'what does not. Adjust the plan based on experience. Include at least one '
          'social or physical activity.',
      premadeGoalId: DopamineDetoxIds.w2d6,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d6_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Execute the full screen-free evening from dinner to bed',
      description:
          'Phone on charger. No TV. Follow your plan. The second time '
          'should feel easier than the first. If it does, the neural pathways are '
          'genuinely shifting.',
      premadeGoalId: DopamineDetoxIds.w2d6,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d6_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Sit for 20 minutes with nothing - compare the restlessness to your Week 1 sit',
      description:
          'Same exercise as Day 2 of this week. Is it easier? Does your '
          'mind settle faster? Can you tolerate it longer before the urge to do '
          'something kicks in? The difference tells you how much your boredom '
          'tolerance has grown.',
      premadeGoalId: DopamineDetoxIds.w2d6,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d6_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Read before bed instead of any screen - aim for the full hour before sleep',
      description:
          'Replace the entire pre-sleep screen window with reading. '
          'Your sleep quality should be noticeably better by now. Track whether '
          'you fall asleep faster and wake up more rested.',
      premadeGoalId: DopamineDetoxIds.w2d6,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d6_t5',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Check your weekly screen time average - compare to Week 1 and your original baseline',
      description:
          'Three data points now: original baseline, Week 1 average, '
          'Week 2 average. If the trend is downward, you have empirical proof that '
          'you are reclaiming hours of your life.',
      premadeGoalId: DopamineDetoxIds.w2d6,
      sortOrder: 4,
    ),

    // Week 2, Day 7 - The Midpoint (3 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w2d7_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Write three specific things that feel different about your daily life compared to two weeks ago',
      description:
          'Not aspirational. Observable. Maybe you notice more details '
          'on walks. Maybe you sleep better. Maybe conversations feel deeper. Maybe '
          'boredom does not scare you as much. Three specific changes.',
      premadeGoalId: DopamineDetoxIds.w2d7,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d7_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Reread your Day 1 sentence about what you want to be different about your attention',
      description:
          'Fourteen days in. Are you closer to what you wrote? Does '
          'the goal still feel right, or has the experience revealed something '
          'different about what matters? Adjust the sentence if needed.',
      premadeGoalId: DopamineDetoxIds.w2d7,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w2d7_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Commit to one thing for Week 3 that scares you - a full day without your phone, a social media deletion, or something else',
      description:
          'Week 3 is called The Crucible for a reason. It pushes '
          'further than anything so far. Pick the challenge that makes you most '
          'uncomfortable and decide now that you will do it. Your three soldiers '
          'are ready for the next dungeon.',
      premadeGoalId: DopamineDetoxIds.w2d7,
      sortOrder: 2,
    ),

    // Week 3, Day 1 - Severed Line (5 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w3d1_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'No phone for the first 90 minutes after waking - extend the window',
      description:
          'Thirty minutes longer than Week 2. If you have been doing '
          'the 60-minute mornings consistently, this should feel like a modest '
          'stretch rather than a leap. The extra 30 minutes are where new '
          'possibilities open up.',
      premadeGoalId: DopamineDetoxIds.w3d1,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d1_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Try your first meditation - 10 minutes, eyes closed, focus on breathing',
      description:
          'Not complicated. Sit comfortably, close your eyes, breathe '
          'naturally, and notice each breath. When your mind wanders - and it will '
          '- gently bring attention back. The wandering is not failure. Noticing '
          'the wandering is the entire exercise.',
      premadeGoalId: DopamineDetoxIds.w3d1,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d1_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Sensory grounding - spend 10 minutes noticing five things you see, hear, and feel',
      description:
          'Not thinking. Sensing. Active sensory engagement with no screens. '
          'Five things you can see, five you can hear, three you can physically '
          'feel. This is grounding - a technique that anchors attention to the '
          'present moment instead of letting it scatter.',
      premadeGoalId: DopamineDetoxIds.w3d1,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d1_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Read for 30 minutes - notice if you can sustain focus longer than Week 2',
      description:
          'Your reading attention should be measurably better after two '
          'weeks of reduced stimulation. Can you read longer before your mind '
          'wanders? Do you get absorbed faster? Track the difference.',
      premadeGoalId: DopamineDetoxIds.w3d1,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d1_t5',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Set your intention for this week: what is the hardest thing you are willing to do?',
      description:
          'A full day without your phone? Deleting social media? An '
          'entire weekend with minimal screens? Name it. Write it down. This week '
          'is about proving what you are capable of.',
      premadeGoalId: DopamineDetoxIds.w3d1,
      sortOrder: 4,
    ),

    // Week 3, Day 2 - Endurance Test (5 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w3d2_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Do a 60-minute deep focus block - your longest yet',
      description:
          'One meaningful task, no phone in the room, no browser tabs '
          'except what you need. Sixty minutes of genuine deep work. If you hit a '
          'wall before the timer, sit with the discomfort and wait for it to pass. '
          'The second wind usually comes around minute 35 to 40.',
      premadeGoalId: DopamineDetoxIds.w3d2,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d2_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Note what you produced in 60 uninterrupted minutes',
      description:
          'Quantity and quality. Compare it to what you typically '
          'produce in a fragmented 60-minute block at your usual workflow. The '
          'difference is the cost of distraction made visible.',
      premadeGoalId: DopamineDetoxIds.w3d2,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d2_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Meditate for 15 minutes - your full meditation habit goal',
      description:
          'Five minutes longer than yesterday. Sit, breathe, return '
          'attention when it wanders. Your meditation soldier grows stronger '
          'with every session.',
      premadeGoalId: DopamineDetoxIds.w3d2,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d2_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'No-phone morning - 90 minutes, day 2 of the new streak',
      description:
          'Same window. By now the morning routine should be settling '
          'into its own rhythm. Notice what you naturally gravitate toward when '
          'screens are not an option.',
      premadeGoalId: DopamineDetoxIds.w3d2,
      sortOrder: 4,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d2_t5',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Screen curfew - read until you fall asleep naturally',
      description:
          'No phone, no TV. Book until your eyes close. Let your body '
          'decide when it is tired instead of pushing through one more episode or '
          'one more scroll cycle.',
      premadeGoalId: DopamineDetoxIds.w3d2,
      sortOrder: 5,
    ),

    // Week 3, Day 3 - The Monastery Day (4 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w3d3_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Today your phone is for calls and navigation only - nothing else',
      description:
          'No messaging apps. No email. No browsing. No social media. '
          'Just a phone that makes calls and shows you directions. Tell anyone who '
          'needs you urgently to call. Everything else waits until tomorrow.',
      premadeGoalId: DopamineDetoxIds.w3d3,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d3_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Spend at least one hour outdoors doing something physical',
      description:
          'Walk, run, cycle, hike, swim, play a sport. One hour of '
          'your body moving in the real world with no earbuds and no phone to '
          'check. Let the environment be your entertainment.',
      premadeGoalId: DopamineDetoxIds.w3d3,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d3_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Have a face-to-face conversation with someone - no screens present',
      description:
          'A meal, a coffee, a walk together. Real human interaction '
          'without any digital intermediary. If you live alone, call someone and '
          'have a real voice conversation.',
      premadeGoalId: DopamineDetoxIds.w3d3,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d3_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'At the end of the day, describe how it felt to live with minimal technology for a full day',
      description:
          'Honest assessment. What was hard? What was surprisingly '
          'easy? What did you notice about the world or yourself that you normally '
          'miss? This day is a preview of what life can feel like when technology '
          'serves you instead of the other way around.',
      premadeGoalId: DopamineDetoxIds.w3d3,
      sortOrder: 3,
    ),

    // Week 3, Day 4 - Restoration (4 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w3d4_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Spend at least 90 minutes outdoors in a natural setting - park, trail, waterfront, or woods',
      description:
          'No phone. No earbuds. Ninety minutes of being in nature with '
          'only your senses. Walk, sit, explore. Let your attention drift where it '
          'wants. This is active recovery for your entire attention system.',
      premadeGoalId: DopamineDetoxIds.w3d4,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d4_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'During your nature time, sit in one spot for at least 15 minutes and just observe',
      description:
          'Find a spot with a view - a bench, a rock, a patch of grass. '
          'Sit and watch. Birds, clouds, water, other people. Your default mode '
          'network activates in these moments. Let it work.',
      premadeGoalId: DopamineDetoxIds.w3d4,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d4_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Meditate for 15 minutes - outdoors if possible',
      description:
          'Combine the meditation practice with the natural environment. '
          'Sit somewhere comfortable outside, close your eyes, and let the natural '
          'sounds be the background. Outdoor meditation adds the attention '
          'restoration effect on top of the mindfulness practice.',
      premadeGoalId: DopamineDetoxIds.w3d4,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d4_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Describe how your mental state changed over the course of the nature session',
      description:
          'Most people report arriving restless and leaving calm. Track '
          'the arc. How did you feel at the start, at the midpoint, and at the '
          'end? This gives you a personal data point on how nature affects your '
          'specific brain.',
      premadeGoalId: DopamineDetoxIds.w3d4,
      sortOrder: 4,
    ),

    // Week 3, Day 5 - The Forge (5 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w3d5_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Spend 30 minutes doing something creative with no reference material - just your mind',
      description:
          'Write, draw, play music, build something, cook without a '
          'recipe. The constraint is that you cannot look anything up. Work entirely '
          'from what is already in your head. This forces the default mode network '
          'to generate rather than consume.',
      premadeGoalId: DopamineDetoxIds.w3d5,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d5_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Sit for 20 minutes with nothing and capture every idea that surfaces',
      description:
          'Pure boredom sitting, but this time with a notebook. When a '
          'thought, idea, memory, or question surfaces, jot it down and return to '
          'sitting. You should notice more ideas emerging than in Week 2. Your '
          'default mode network has had two weeks to come back online.',
      premadeGoalId: DopamineDetoxIds.w3d5,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d5_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'No-phone morning - 90 minutes, day 5',
      description:
          'Five days in a row. The 90-minute mornings should feel like '
          'the natural way to start a day now, not an exercise.',
      premadeGoalId: DopamineDetoxIds.w3d5,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d5_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Read for 30 minutes - track your longest unbroken stretch of absorption',
      description:
          'Time how long you can read before your first involuntary '
          'mind-wander. This number is your sustained attention metric. Compare '
          'it to Week 2. The improvement is your brain healing in real time.',
      premadeGoalId: DopamineDetoxIds.w3d5,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d5_t5',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Meditate for 15 minutes before bed - your evening anchor',
      description:
          'Replace the pre-sleep scroll with meditation. Breath focus, '
          'eyes closed, let the day go. This plus reading gives you a full '
          'screen-free wind-down that is now backed by three weeks of practice.',
      premadeGoalId: DopamineDetoxIds.w3d5,
      sortOrder: 4,
    ),

    // Week 3, Day 6 - The Long March (4 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w3d6_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Go 12 consecutive hours without using your phone for anything except an emergency call',
      description:
          'Set it up the night before. Tell people who need you to call '
          'if urgent. Put the phone away at your chosen start time and do not '
          'touch it for 12 hours. Plan your activities in advance - you know what '
          'works by now. This is the summit of the detox.',
      premadeGoalId: DopamineDetoxIds.w3d6,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d6_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'During the 12 hours, include at least one hour outdoors and one hour of reading',
      description:
          'Use the tools you have built. Walk, read, meditate, cook, '
          'talk to people, exercise, create. Twelve hours is a lot of time - fill '
          'it with activities you now know you enjoy without screens.',
      premadeGoalId: DopamineDetoxIds.w3d6,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d6_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Meditate for 15 minutes during the 12-hour block',
      description:
          'With no phone to distract you, this meditation should feel '
          'different. Deeper. Quieter. Your brain has had the longest stretch of '
          'uninterrupted low-stimulation time it has had in years.',
      premadeGoalId: DopamineDetoxIds.w3d6,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d6_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'After the 12 hours, write down what the experience was like - what surprised you most',
      description:
          'What was hard? What was easy? What did you do with the time? '
          'Did you think about your phone less as the hours passed? The answers '
          'reveal how far your brain has recalibrated in three weeks.',
      premadeGoalId: DopamineDetoxIds.w3d6,
      sortOrder: 3,
    ),

    // Week 3, Day 7 - After Action (3 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w3d7_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Check your Week 3 screen time average - you should see the biggest drop yet',
      description:
          'Three weeks of data. The trajectory tells the story. If Week '
          '3 is your lowest yet, you are ahead of schedule. Your brain is actively '
          'resetting.',
      premadeGoalId: DopamineDetoxIds.w3d7,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d7_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Write down three things that used to feel boring but now feel satisfying',
      description:
          'Walking, reading, cooking, sitting outside, talking without '
          'phones. Things that two weeks ago required effort to tolerate but now '
          'feel genuinely enjoyable. These are the clearest signs that your '
          'dopamine receptors are recalibrating.',
      premadeGoalId: DopamineDetoxIds.w3d7,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w3d7_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Decide what you want to bring back into your life next week and what you want to leave behind',
      description:
          'Week 4 is about intentional reintroduction. Before it starts, '
          'make two lists: things you missed enough to deliberately re-add, and '
          'things you realized you do not actually need. Be honest about both. '
          'Your soldiers are battle-hardened - one more dungeon to clear.',
      premadeGoalId: DopamineDetoxIds.w3d7,
      sortOrder: 2,
    ),

    // Week 4, Day 1 - Salvage (4 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w4d1_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'List every app you used regularly before the detox and rate each one: essential, useful, or noise',
      description:
          'Go through your app library or think back to your pre-detox '
          'habits. Essential means you need it for work or basic communication. '
          'Useful means it adds genuine value to your life. Noise means it exists '
          'primarily to fill time or trigger dopamine.',
      premadeGoalId: DopamineDetoxIds.w4d1,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d1_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: "For each 'noise' app, ask: did I miss this during the detox?",
      description:
          "Honest answer only. Not 'would it be nice to have' but 'did "
          "I actually miss this.' If the answer is no, it stays deleted. If the "
          'answer is yes, it goes on the reintroduction list with rules.',
      premadeGoalId: DopamineDetoxIds.w4d1,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d1_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Write your reintroduction list - only apps and platforms that pass the three-question test',
      description:
          'For each one: Does it support something I value? Is it the '
          'best tool for that value? Can I constrain how I use it? If it does not '
          'pass all three, it does not come back. Be ruthless. You have three weeks '
          'of proof that you can live without it.',
      premadeGoalId: DopamineDetoxIds.w4d1,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d1_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'No-phone morning - 90 minutes, keep the streak alive',
      description:
          'This habit should be non-negotiable by now. It is one of the '
          'highest-impact changes from the entire month. Keep it regardless of what '
          'else you reintroduce.',
      premadeGoalId: DopamineDetoxIds.w4d1,
      sortOrder: 3,
    ),

    // Week 4, Day 2 - First Contact (5 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w4d2_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Reinstall or re-enable one item from your reintroduction list',
      description:
          'Just one. The most important or most useful one. Before you '
          'open it, write down the rules you will follow - when you will use it, '
          'for how long, and what you will not do with it.',
      premadeGoalId: DopamineDetoxIds.w4d2,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d2_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Use it within your rules for one session and immediately note how it made you feel',
      description:
          'After the session, close it and write one sentence about how '
          'it felt. Did it add value? Did you want to keep going past your limit? '
          'Did it trigger any of the old compulsive patterns? Pure observation.',
      premadeGoalId: DopamineDetoxIds.w4d2,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d2_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Notice your phone pickup count for the rest of the day after reintroducing the app',
      description:
          'Does adding one thing back increase your overall phone usage? '
          'If reopening Instagram leads to checking email, then scrolling news, then '
          'watching videos - that tells you the app is a gateway, not a standalone '
          'tool.',
      premadeGoalId: DopamineDetoxIds.w4d2,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d2_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          "Do a 45-minute deep focus block - test whether today's reintroduction affected your attention",
      description:
          'Same setup as Week 2 and 3. One task, no phone, timer set. '
          'If your focus quality dropped compared to last week, the reintroduced '
          'app is already eroding what you built. Important data.',
      premadeGoalId: DopamineDetoxIds.w4d2,
      sortOrder: 4,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d2_t5',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          "Meditate for 15 minutes - does your mind feel busier after today's reintroduction?",
      description:
          'Meditation is a direct readout of mental noise. If sitting '
          'quietly feels harder today than it did yesterday, the reintroduced '
          'stimulation is already affecting your baseline. Note the difference.',
      premadeGoalId: DopamineDetoxIds.w4d2,
      sortOrder: 5,
    ),

    // Week 4, Day 3 - Terms of Engagement (4 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w4d3_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Write a personal technology usage contract with specific rules for each app you are keeping',
      description:
          'For each app on your reintroduction list, write when you will '
          'use it, for how long per session, and what you will not do. Be specific. '
          "Not 'use Instagram less' but 'Instagram only on desktop, 15 minutes "
          "maximum, only to check direct messages from friends.'",
      premadeGoalId: DopamineDetoxIds.w4d3,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d3_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Set up screen time limits on your phone that match your contract',
      description:
          'Use the built-in tools. Set daily limits for each app that '
          'match what you wrote. Add a passcode to the limits so you cannot dismiss '
          'them mindlessly. Turn on downtime for your no-screen hours.',
      premadeGoalId: DopamineDetoxIds.w4d3,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d3_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Reintroduce one more item from your list - with its rules in place from the start',
      description:
          'Same process as yesterday. Install it, set rules, use it '
          "once within bounds, note how it feels. If yesterday's reintroduction "
          "went well, today's should be similarly controlled.",
      premadeGoalId: DopamineDetoxIds.w4d3,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d3_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Keep your phone in grayscale - decide if this stays permanently',
      description:
          'You have been in grayscale for three weeks. Has it helped? '
          'Does color feel like it would add genuine value, or would it just make '
          'apps more seductive? Make a deliberate choice rather than defaulting '
          'back.',
      premadeGoalId: DopamineDetoxIds.w4d3,
      sortOrder: 3,
    ),

    // Week 4, Day 4 - Trial by Fire (5 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w4d4_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'On your busiest or most stressful day this week, follow all your technology rules exactly',
      description:
          'Stress is when old patterns come roaring back. The contract '
          'you wrote means nothing if it only works on calm days. Today is the test. '
          'No-phone morning, screen curfew, app limits, everything. Note every '
          'moment you were tempted to break a rule.',
      premadeGoalId: DopamineDetoxIds.w4d4,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d4_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'When you feel the strongest urge to break a rule, use your replacement activity instead',
      description:
          'Walk, read, breathe, call someone. The replacement list from '
          'Week 1 is your emergency kit. Pull from it instead of caving to the '
          'urge. If you manage this even once on a hard day, your system is real.',
      premadeGoalId: DopamineDetoxIds.w4d4,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d4_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Do a 60-minute deep focus block despite the busy day',
      description:
          'The hardest day to protect focus time is the day you need it '
          'most. Block 60 minutes, close everything, do your most important work. '
          'If the systems hold under pressure, they will hold anywhere.',
      premadeGoalId: DopamineDetoxIds.w4d4,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d4_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Meditate for 15 minutes - especially important on a stressful day',
      description:
          'Stress is when meditation earns its keep. The contrast '
          'between a chaotic day and 15 minutes of stillness is sharper than on '
          'calm days. This is the practice paying dividends.',
      premadeGoalId: DopamineDetoxIds.w4d4,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d4_t5',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'At the end of the day, assess which rules held and which broke - adjust your contract',
      description:
          'No judgment. Just data. If a rule broke under pressure, it '
          'needs to be redesigned or reinforced. If all rules held, your system is '
          'robust. Either outcome is progress.',
      premadeGoalId: DopamineDetoxIds.w4d4,
      sortOrder: 4,
    ),

    // Week 4, Day 5 - The Verdict (5 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w4d5_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Write down specifically what value each social media platform added to your life before the detox',
      description:
          'Not theoretical value - actual value you experienced. Real '
          'connections made, useful information found, genuine entertainment '
          "enjoyed. Be specific. Vague answers like 'staying connected' do not "
          'count - connected to whom, for what purpose?',
      premadeGoalId: DopamineDetoxIds.w4d5,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d5_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'For each platform, honestly answer: did I miss this during the detox?',
      description:
          "Not 'do I want it back' but 'did I miss it.' If you went "
          'three weeks without it and barely noticed, that tells you everything '
          'about how much actual value it was adding.',
      premadeGoalId: DopamineDetoxIds.w4d5,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d5_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Make a final decision for each social media platform: keep with rules, desktop only, or delete permanently',
      description:
          'Three options. Keep it on your phone with strict rules. '
          'Move it to desktop-only access. Or delete your account entirely. Each '
          'platform gets one of these three. Write it down. This is your social '
          'media architecture going forward.',
      premadeGoalId: DopamineDetoxIds.w4d5,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d5_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Execute your decision - delete, move, or constrain each platform right now',
      description:
          'Do not defer. Open each one, change the settings, delete the '
          'app, or set the limits. Decisions made but not executed are just '
          'intentions. Intentions without action are the reason you needed this '
          'detox.',
      premadeGoalId: DopamineDetoxIds.w4d5,
      sortOrder: 4,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d5_t5',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Spend 30 minutes in silence - let your mind process the last month',
      description:
          'No phone. No book. No music. Sit outside, lie on your bed, '
          'or stare out a window. Let your default mode network process four weeks '
          'of change. Something will crystallize during this stillness that you '
          'cannot force by sitting at a desk trying to think.',
      premadeGoalId: DopamineDetoxIds.w4d5,
      sortOrder: 5,
    ),

    // Week 4, Day 6 - New Order (4 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w4d6_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Write your final technology rules - the permanent version of your usage contract',
      description:
          'Revise your contract based on the stress test and social '
          'media decisions. This is the final version. The rules you plan to follow '
          'indefinitely. Print it or put it somewhere you will see it.',
      premadeGoalId: DopamineDetoxIds.w4d6,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d6_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Identify the three habits from this month you will continue after the goal ends',
      description:
          'No-phone mornings, screen curfew, boredom sessions, reading, '
          'meditation, digital detox blocks. Pick the three that had the biggest '
          'impact and commit to continuing them as standalone habits.',
      premadeGoalId: DopamineDetoxIds.w4d6,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d6_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          "Set up your phone's home screen intentionally - only tools and essentials",
      description:
          'Design your home screen like an architect. Only apps that '
          'serve a clear purpose. No feeds, no entertainment, no social media. '
          'Those live in folders or on a second page. Your home screen should be '
          'boring on purpose.',
      premadeGoalId: DopamineDetoxIds.w4d6,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d6_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Tell someone about your detox experience and what you learned',
      description:
          'Putting the experience into words for another person '
          'consolidates it. Explain what you did, what changed, and what you plan '
          'to keep. Teaching is the highest form of retention.',
      premadeGoalId: DopamineDetoxIds.w4d6,
      sortOrder: 3,
    ),

    // Week 4, Day 7 - The Proving Ground (5 tasks)
    PremadeTasksTableData(
      id: 'pt_dd_w4d7_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          "Check your final week's screen time average and compare it to your Day 1 baseline",
      description:
          'Four data points: original baseline, Week 1 average, Week 2 '
          'average, and this final week. Write all four numbers down. The arc '
          'shows the trajectory. Even if it is not a straight line, the distance '
          'between start and finish is the proof.',
      premadeGoalId: DopamineDetoxIds.w4d7,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d7_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Do a 60-minute deep focus block - your final attention test',
      description:
          'Same setup as your earlier blocks. One task, no phone, no '
          'distractions. Track what you produce. Compare the output and focus '
          'quality to your first focus block in Week 2. This is your '
          'before-and-after proof that your attention has recovered.',
      premadeGoalId: DopamineDetoxIds.w4d7,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d7_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Reread the sentence you wrote on Day 1 about what you wanted to be different about your attention',
      description:
          'Thirty days ago you wrote one sentence about who you wanted '
          'to become. Read it now. How close are you? How has the answer changed? '
          'The gap between Day 1 and Day 30 is the measure of this entire journey.',
      premadeGoalId: DopamineDetoxIds.w4d7,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d7_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Write a message to yourself for 6 months from now about what this month taught you',
      description:
          'Future you will face moments where the old patterns try to '
          'return. Write what you want to remember. The hardest moment, the biggest '
          'surprise, the thing that made it worth it. You will reread this when '
          'you need it most.',
      premadeGoalId: DopamineDetoxIds.w4d7,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_dd_w4d7_t5',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Explore the goal library and choose your next quest - you have earned it',
      description:
          'Thirty days. Four dungeons cleared. Four soldiers '
          'battle-hardened. A brain that works differently than it did a month ago. This '
          'was the hardest goal in the library and you finished it. Pick your next '
          'direction and keep building.',
      premadeGoalId: DopamineDetoxIds.w4d7,
      sortOrder: 4,
    ),
  ];
}
