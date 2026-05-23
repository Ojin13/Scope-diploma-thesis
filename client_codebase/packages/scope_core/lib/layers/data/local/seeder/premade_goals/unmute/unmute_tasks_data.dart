import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/unmute/unmute_ids.dart';

class UnmuteTasksData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  static List<PremadeTasksTableData> tasks = [
    // Week 1, Day 1 - Sound Check (3 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w1d1_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Record yourself saying a greeting at your usual volume, then one '
          'notch louder, then two notches louder',
      description:
          "Use your phone's voice recorder. Say something like 'hey, how "
          "are you' at three different volumes and listen back. Most people "
          'discover that two notches louder is actually the volume everyone '
          'else speaks at.',
      premadeGoalId: UnmuteIds.w1d1,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w1d1_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'The next time you order food, buy something, or greet someone '
          'today, use the louder volume',
      description:
          'One real interaction at the volume you identified. Notice '
          'whether the other person understood you on the first try without '
          'asking you to repeat yourself.',
      premadeGoalId: UnmuteIds.w1d1,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w1d1_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Log one word for how speaking louder felt - awkward, fine, '
          'surprising, whatever is honest',
      description:
          'No analysis needed. Just one honest word. You will look back at '
          'this at the end of the week to see how quickly the discomfort '
          'fades.',
      premadeGoalId: UnmuteIds.w1d1,
      sortOrder: 2,
    ),

    // Week 1, Day 2 - Locked In (4 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w1d2_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Greet three people today while holding eye contact until the '
          'greeting is fully finished',
      description:
          'Not staring - just not breaking early. A greeting takes about '
          'three seconds. Hold eye contact for the full three. This is the '
          'duration research identifies as optimal for signaling engagement '
          'without discomfort.',
      premadeGoalId: UnmuteIds.w1d2,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w1d2_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Make eye contact through your next full transaction - ordering, '
          'paying, saying thanks',
      description:
          "Combine yesterday's volume practice with today's eye contact. "
          'Look the person in the eye from start to finish. Most people '
          'look at the counter, the card reader, or their phone during '
          'transactions.',
      premadeGoalId: UnmuteIds.w1d2,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w1d2_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Notice your default gaze pattern - do you look down, to the '
          'side, or at your phone when someone talks to you',
      description:
          'Just observe without trying to change it yet. Awareness of a '
          'pattern is the first step. Log what you notice - most people '
          'have a consistent avoidance direction they have never '
          'identified.',
      premadeGoalId: UnmuteIds.w1d2,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w1d2_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Have one conversation today where you do not look at your phone '
          'once during it',
      description:
          'Put it in your pocket or face-down. Research shows that a '
          'visible phone on the table reduces perceived conversation '
          'quality even if nobody touches it. Remove the option entirely '
          'for one conversation.',
      premadeGoalId: UnmuteIds.w1d2,
      sortOrder: 3,
    ),

    // Week 1, Day 3 - Steady Signal (4 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w1d3_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Record yourself reading a paragraph aloud at your normal pace, '
          'then again 20 percent slower',
      description:
          'Listen to both recordings back to back. The slower version '
          'almost always sounds more composed while feeling nearly '
          'identical to speak. This is the gap between perception and '
          'reality.',
      premadeGoalId: UnmuteIds.w1d3,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w1d3_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'In your next real conversation, finish your sentences - do not '
          'trail off or let them die early',
      description:
          'Trailing off signals that you do not believe what you are '
          'saying is worth hearing. Land the ending of each sentence like '
          'you mean it. One conversation, deliberate endings.',
      premadeGoalId: UnmuteIds.w1d3,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w1d3_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'When someone asks you a question today, pause for one full '
          'second before answering',
      description:
          'Just one second. It feels longer than you expect. The pause '
          'signals that you are actually considering the question rather '
          'than reflexively filling silence. Try it once and notice how '
          'different it feels.',
      premadeGoalId: UnmuteIds.w1d3,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w1d3_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Log one conversation where you used a slower pace - did you '
          'feel more or less confident in it',
      description:
          'One sentence is enough. This builds your evidence base for '
          'whether pace adjustment changes how you experience a '
          'conversation, not just how others perceive it.',
      premadeGoalId: UnmuteIds.w1d3,
      sortOrder: 4,
    ),

    // Week 1, Day 4 - Full Frame (4 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w1d4_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Check your posture right now - shoulders back, chest open, '
          'head level',
      description:
          'Most people spend their days collapsed forward into their '
          'phones or hunched over a desk. Fix it now and notice the '
          'immediate shift in how your body feels. This is your reference '
          'position for the day.',
      premadeGoalId: UnmuteIds.w1d4,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w1d4_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Walk somewhere today with deliberate upright posture for at '
          'least 10 minutes',
      description:
          'Not stiff, not military - just not slumped. Head up, phone in '
          'pocket. Research by Nair et al. at the University of Auckland '
          'found that upright posture during challenging situations led to '
          'higher self-esteem and better mood compared to slouched '
          'posture.',
      premadeGoalId: UnmuteIds.w1d4,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w1d4_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'In your next conversation, sit or stand upright and notice '
          'whether you are taking up more physical space than usual',
      description:
          'Confident people take up space without thinking about it. '
          'People who have been withdrawing socially tend to physically '
          'compress themselves. One conversation with deliberate posture '
          '- notice the difference.',
      premadeGoalId: UnmuteIds.w1d4,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w1d4_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Do 5 minutes of upper back and chest stretching to counteract '
          'the forward hunch',
      description:
          'Doorway chest stretches, shoulder rolls, thoracic extensions '
          '- anything that opens up the front of your body. The posture '
          'problem is partly a muscle tightness problem. Five minutes '
          'makes a noticeable difference.',
      premadeGoalId: UnmuteIds.w1d4,
      sortOrder: 3,
    ),

    // Week 1, Day 5 - Open Frequency (4 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w1d5_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Say hi, nod, or greet five strangers today - neighbors, people '
          'you pass, anyone',
      description:
          'Five total across the day. Neighbors, people in your building, '
          'people on a walk. The greeting itself is the rep - whether they '
          'respond is irrelevant. You are training the initiation muscle, '
          'not the outcome.',
      premadeGoalId: UnmuteIds.w1d5,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w1d5_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Make eye contact with a cashier or service worker and say '
          'something real - not just a mumbled thanks',
      description:
          "Even 'have a good one' said with eye contact and proper volume "
          'is meaningfully different from a rushed mumble at the counter. '
          'One real human moment in a transaction.',
      premadeGoalId: UnmuteIds.w1d5,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w1d5_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Walk somewhere public for at least 15 minutes with your head '
          'up and phone in your pocket',
      description:
          'A store, a park, a busy street. Notice what you see when you '
          'are not staring at a screen. This is presence practice - you '
          'cannot connect with the world you are not looking at.',
      premadeGoalId: UnmuteIds.w1d5,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w1d5_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Log how many of those five strangers responded - smiled, '
          'nodded, said hi back',
      description:
          'The number usually surprises people. Most strangers respond '
          'positively to a greeting. The world is friendlier than it looks '
          'from behind a phone screen.',
      premadeGoalId: UnmuteIds.w1d5,
      sortOrder: 3,
    ),

    // Week 1, Day 6 - Full Broadcast (4 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w1d6_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Have one full conversation today using everything from the '
          'week - proper volume, eye contact, unrushed pace, good posture',
      description:
          'With anyone - a friend, coworker, family member, anyone you '
          'interact with. Notice how different you come across when all '
          'four elements are active at once. The stack is more than the '
          'sum of its parts.',
      premadeGoalId: UnmuteIds.w1d6,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w1d6_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Greet five more strangers today - same as yesterday, keep the '
          'rep count up',
      description:
          'Consistency matters more than intensity. Yesterday was the '
          'first time. Today proves it was not a fluke. Five greetings, '
          'same rules.',
      premadeGoalId: UnmuteIds.w1d6,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w1d6_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'In a group setting today, speak up at least once - contribute '
          'rather than sit silent',
      description:
          'Work meeting, friend group, family dinner, any multi-person '
          'context. Not to say anything profound - just to add your voice '
          'to the room. One contribution. That is the rep.',
      premadeGoalId: UnmuteIds.w1d6,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w1d6_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          "Log which of this week's skills felt most natural and which "
          'one still feels forced',
      description:
          'Volume, eye contact, pace, or posture - rank them. The one '
          'that still feels forced is your highest-return practice target '
          'going forward. You will carry it into Week 2.',
      premadeGoalId: UnmuteIds.w1d6,
      sortOrder: 3,
    ),

    // Week 1, Day 7 - Transmission Log (3 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w1d7_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Reread your Day 1 volume note - does the louder volume still '
          'feel loud, or has it become your new normal',
      description:
          'If it has normalized in less than a week, that is your proof '
          'that the other skills will normalize too. Discomfort fades with '
          'repetition. It is one of the most reliable patterns in '
          'behavioral psychology.',
      premadeGoalId: UnmuteIds.w1d7,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w1d7_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Note how many total strangers you greeted this week and how '
          'the last greeting felt compared to the first',
      description:
          'Rough estimate is fine. Most users will have greeted 10 to 15 '
          'people. The difference between the first and the last tells '
          'you how quickly your comfort zone expanded.',
      premadeGoalId: UnmuteIds.w1d7,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w1d7_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Write one sentence about why you are doing this goal - '
          'something honest you can reread on the last day',
      description:
          'Not a mission statement. A real reason. This is the anchor you '
          'will come back to at the end of Week 3. Your soldiers are '
          'ready for their first dungeon - the habits you have been '
          'tracking are about to fight for you.',
      premadeGoalId: UnmuteIds.w1d7,
      sortOrder: 2,
    ),

    // Week 2, Day 1 - Ping (4 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w2d1_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Ask three strangers today for the time, directions, or a '
          'simple recommendation',
      description:
          'Even if you do not need the answer. The point is the asking. A '
          'coffee shop, a grocery store, a sidewalk - anywhere with '
          'humans. Three asks, spaced through the day.',
      premadeGoalId: UnmuteIds.w2d1,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w2d1_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Use the three-second rule - when you see someone to ask, '
          'count to three and act before the count finishes',
      description:
          'Do not wait for the right moment. There is no right moment. '
          'There is only the moment before your brain talks you out of '
          'it. Three seconds, then move.',
      premadeGoalId: UnmuteIds.w2d1,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w2d1_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Log one sentence about how the interaction went compared to '
          'how you imagined it would go',
      description:
          'Almost everyone finds that the real interaction was easier '
          'than the imagined one. This gap between prediction and reality '
          'is the core of approach anxiety. Noticing it repeatedly is how '
          'it shrinks.',
      premadeGoalId: UnmuteIds.w2d1,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w2d1_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Keep your Week 1 skills active - proper volume, eye contact, '
          'measured pace in every interaction today',
      description:
          'The foundation carries into everything this week. These are '
          'not separate skills anymore. They are how you interact with '
          'people.',
      premadeGoalId: UnmuteIds.w2d1,
      sortOrder: 3,
    ),

    // Week 2, Day 2 - Signal Flare (4 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w2d2_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Give one compliment to a stranger about something specific '
          'they chose - a jacket, a book, a bag, their dog',
      description:
          'Not appearance generally. Something they picked and put into '
          'the world. Specific compliments prove you actually noticed, '
          'which makes them land differently than generic ones.',
      premadeGoalId: UnmuteIds.w2d2,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w2d2_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Make the compliment specific enough to invite a response - '
          'where did you get that, how long have you had that',
      description:
          'The difference between a compliment that ends a conversation '
          'and one that starts one is whether it includes a question. '
          "Adding 'where is it from' turns a dead-end into an opening.",
      premadeGoalId: UnmuteIds.w2d2,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w2d2_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Ask two more strangers for the time, directions, or a '
          "recommendation - keep yesterday's rep volume going",
      description:
          'Consistency prevents backslide. Two quick asks alongside '
          "today's compliment keeps the initiation muscle active without "
          'overwhelming the day.',
      premadeGoalId: UnmuteIds.w2d2,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w2d2_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Log whether the compliment turned into even a 10-second '
          'conversation and what you said after the compliment',
      description:
          'Most people freeze after the compliment lands. If you froze, '
          'note it - that is the gap Week 3 will address. If you kept '
          'going, note what you said. Both are useful data.',
      premadeGoalId: UnmuteIds.w2d2,
      sortOrder: 3,
    ),

    // Week 2, Day 3 - Open Channel (4 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w2d3_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Ask one stranger a question that goes beyond logistics - what '
          'is good here, have you read that, what breed is your dog',
      description:
          'At a coffee shop, bookstore, dog park, anywhere. The question '
          'should invite a real answer, not just a yes or no. Something '
          'that shows genuine curiosity about their experience.',
      premadeGoalId: UnmuteIds.w2d3,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w2d3_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Give one compliment to a stranger - same as yesterday, keep '
          'the rep going',
      description:
          'Stacking reps from previous days ensures each skill stays '
          'active as new ones are added. One compliment, one real '
          "question - that is today's social output.",
      premadeGoalId: UnmuteIds.w2d3,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w2d3_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Do one ask-for-something rep from Day 1 - time, directions, '
          'or a recommendation from a stranger',
      description:
          'Three types of initiation in one day: an ask, a compliment, '
          'and a real question. Notice whether any of them feel routine '
          'yet. That is the desensitization working.',
      premadeGoalId: UnmuteIds.w2d3,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w2d3_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          "Log how today's real question felt compared to the simple "
          'asks from Day 1',
      description:
          'Usually it feels the same, which is the lesson. The harder '
          'reps are not actually harder to execute. They just feel harder '
          'before you do them. The prediction is worse than the reality.',
      premadeGoalId: UnmuteIds.w2d3,
      sortOrder: 3,
    ),

    // Week 2, Day 4 - Hold the Line (4 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w2d4_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Start one conversation with a stranger that lasts longer than '
          'a single exchange - ask, listen, follow up',
      description:
          'The follow-up is the skill. When they answer your first '
          'question, ask one more thing about their answer. Two exchanges '
          'minimum. This is where conversations go from transactional to '
          'real.',
      premadeGoalId: UnmuteIds.w2d4,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w2d4_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'In a group setting today, speak up at least twice - not once, '
          'twice',
      description:
          'You are building the habit of contributing more than the '
          'minimum. One comment could be a fluke. Two signals that you '
          'are present and participating. Work meeting, friend group, any '
          'multi-person setting.',
      premadeGoalId: UnmuteIds.w2d4,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w2d4_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Greet five strangers as a warm-up before your main '
          'conversation rep',
      description:
          'Same as Week 1. Five greetings to loosen up and prime the '
          'social circuit. These should feel routine by now. If they do, '
          'that is proof the system works.',
      premadeGoalId: UnmuteIds.w2d4,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w2d4_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          "Log one thing you learned from today's conversation - did you "
          'actually listen or were you planning your next line',
      description:
          'If you can recall a specific detail the stranger shared, you '
          'were listening. If you cannot, you were performing. This '
          'distinction becomes the foundation of Week 3.',
      premadeGoalId: UnmuteIds.w2d4,
      sortOrder: 4,
    ),

    // Week 2, Day 5 - Countercurrent (4 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w2d5_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Disagree out loud with something someone says today - '
          'politely, curiously, but visibly',
      description:
          'Most people swallow disagreements to avoid social friction. '
          'You are training the opposite muscle. A curious disagreement '
          "- 'I actually see it differently' - usually produces a more "
          'interesting conversation than silent agreement.',
      premadeGoalId: UnmuteIds.w2d5,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w2d5_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Do one stranger conversation rep - ask, listen, follow up, '
          'same as yesterday',
      description:
          'Keep the longer exchange skill active. One real conversation '
          'with a stranger, at least two exchanges. This is now part of '
          'your daily practice.',
      premadeGoalId: UnmuteIds.w2d5,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w2d5_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Tell a short story in a conversation today - something that '
          'happened to you, something you saw, something from your week',
      description:
          'Longer than one sentence, shorter than a monologue. Most '
          'people default to reactions and one-word answers. Stories are '
          'how you become someone worth listening to. Practice telling '
          'one today.',
      premadeGoalId: UnmuteIds.w2d5,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w2d5_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Log how the disagreement landed - did it create tension or a '
          'more interesting conversation',
      description:
          'Usually the latter. Polite disagreement signals confidence '
          'and intellectual engagement. It tells the other person you are '
          'paying attention, not just nodding along on autopilot.',
      premadeGoalId: UnmuteIds.w2d5,
      sortOrder: 3,
    ),

    // Week 2, Day 6 - Full Sweep (4 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w2d6_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Hit a count of 10 interactions with strangers today - '
          'greetings, questions, compliments, brief exchanges, any '
          'combination',
      description:
          'Go somewhere with people. A cafe, a park, a store, a gym. Ten '
          'interactions total. Count them. This is the highest volume day '
          'so far and it will tell you how far your comfort zone has '
          'expanded.',
      premadeGoalId: UnmuteIds.w2d6,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w2d6_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          "Make at least one of today's interactions go past the minimum "
          '- a real brief conversation, not just a greeting',
      description:
          'One of the ten should become an actual small conversation. '
          'Ask a follow-up, share something, let it breathe for 30 '
          'seconds. The rest can be quick exchanges.',
      premadeGoalId: UnmuteIds.w2d6,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w2d6_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Initiate at least one interaction in a place where you would '
          'normally stay silent - your gym, a waiting room, an elevator',
      description:
          'The places where you default to silence are exactly the '
          'places where initiating has the highest return. These are your '
          'regular environments - connections here can become recurring.',
      premadeGoalId: UnmuteIds.w2d6,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w2d6_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Log how today felt compared to Day 1 of this week when you '
          'were asking strangers for the time',
      description:
          'You have made roughly 20 to 30 initiations this week. The '
          'friction should have dropped noticeably. If it has, that is '
          'graduated exposure working exactly as the research predicts.',
      premadeGoalId: UnmuteIds.w2d6,
      sortOrder: 3,
    ),

    // Week 2, Day 7 - Field Notes (3 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w2d7_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Estimate your total stranger initiations across this week - '
          'asks, compliments, questions, exchanges combined',
      description:
          'Rough count is fine. Most users land somewhere between 20 and '
          '40 depending on circumstances. The raw number is evidence that '
          'you are no longer someone who avoids social initiation.',
      premadeGoalId: UnmuteIds.w2d7,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w2d7_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Note the best conversation you had with a stranger this week '
          '- what made it work',
      description:
          'Was it something you did, something they did, or both? The '
          'ingredients of a good conversation are worth identifying '
          'because they are repeatable. They are not luck.',
      premadeGoalId: UnmuteIds.w2d7,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w2d7_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Note one conversation this week where you started something '
          'and did not know how to continue it',
      description:
          'That moment where the greeting landed and then you had '
          'nothing - that is the skill gap you are about to close. Week '
          '3 is about keeping conversations alive past the first '
          'exchange. Your three soldiers are ready for the next dungeon.',
      premadeGoalId: UnmuteIds.w2d7,
      sortOrder: 2,
    ),

    // Week 3, Day 1 - The Thread (4 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w3d1_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'In every conversation today, ask at least one follow-up '
          'question about what the other person said',
      description:
          'Not a scripted question. A real follow-up on whatever they '
          'just shared. This forces you to listen rather than plan your '
          'next statement while they are talking.',
      premadeGoalId: UnmuteIds.w3d1,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w3d1_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Start one conversation with a stranger and ask at least two '
          'follow-ups - three exchanges minimum',
      description:
          'Week 2 trained the initiation. Now extend it. Ask, listen, '
          'follow up, listen again, follow up again. Three exchanges is '
          'where conversations start feeling real instead of '
          'performative.',
      premadeGoalId: UnmuteIds.w3d1,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w3d1_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Notice whether anyone asks you follow-up questions today - '
          'log whether it happens or not',
      description:
          'Most people do not get asked much about themselves. If you '
          'notice the absence, you now understand why follow-up questions '
          'make you stand out. If someone does ask, notice how it feels.',
      premadeGoalId: UnmuteIds.w3d1,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w3d1_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Log one follow-up question you asked today that opened up the '
          'conversation more than you expected',
      description:
          'The best follow-up questions produce answers that surprise '
          'both people. When that happens, you have found a genuine '
          'thread of connection. Note which question did it and why.',
      premadeGoalId: UnmuteIds.w3d1,
      sortOrder: 3,
    ),

    // Week 3, Day 2 - Open Hand (4 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w3d2_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'In one conversation today, share something about yourself '
          'that was not asked for - something you are working on, '
          'thinking about, or experienced recently',
      description:
          'Not a monologue. One or two sentences of real personal '
          'information. The skill is offering something genuine without '
          'being prompted. Most people wait to be asked and never get '
          'asked.',
      premadeGoalId: UnmuteIds.w3d2,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w3d2_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Do one stranger initiation rep - ask, compliment, or '
          'question, your choice',
      description:
          'Keep the Week 2 muscle active. One initiation per day '
          'minimum. Choose whichever type feels most natural today.',
      premadeGoalId: UnmuteIds.w3d2,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w3d2_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Ask at least one follow-up question in a conversation today '
          "- keep yesterday's skill active",
      description:
          'Follow-up questions plus unprompted sharing creates the '
          'balance of a real conversation - you are both learning about '
          'each other, not just taking turns performing.',
      premadeGoalId: UnmuteIds.w3d2,
      sortOrder: 3,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w3d2_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Notice your instinct to deflect or minimize when someone asks '
          'about you - resist it once today',
      description:
          'When someone asks how you are doing or what you have been up '
          "to, give the real answer instead of 'not much' or 'same old.' "
          'One time today, share the actual honest version.',
      premadeGoalId: UnmuteIds.w3d2,
      sortOrder: 4,
    ),

    // Week 3, Day 3 - Campfire (4 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w3d3_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Tell a short story in a conversation today - something that '
          'happened to you, something you saw, or something funny',
      description:
          'Longer than one sentence, shorter than five minutes. The '
          'skill is not length. It is making someone else feel something '
          '- surprise, amusement, recognition. Pick a real moment and '
          'share it.',
      premadeGoalId: UnmuteIds.w3d3,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w3d3_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Do one stranger initiation rep today',
      description:
          'Any type. The initiation habit should be nearly automatic by '
          'now. If it is, that is three weeks of graduated exposure '
          'producing exactly the result the research predicts.',
      premadeGoalId: UnmuteIds.w3d3,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w3d3_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'In a group conversation today, contribute at least three '
          'times - do not fade into the background',
      description:
          'Not dominating. Contributing. Three comments, questions, or '
          'reactions spread across the conversation. Being present in a '
          'group is a separate skill from one-on-one and it needs its '
          'own practice.',
      premadeGoalId: UnmuteIds.w3d3,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w3d3_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Log whether the story landed - what made it work or not work',
      description:
          'If it landed, was it the content, the delivery, or the '
          'timing? If it did not, was it too long, too vague, or the '
          'wrong audience? Storytelling is a skill that improves through '
          'honest self-assessment.',
      premadeGoalId: UnmuteIds.w3d3,
      sortOrder: 3,
    ),

    // Week 3, Day 4 - Below the Surface (4 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w3d4_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Have one conversation today that goes past small talk - what '
          'someone is actually working on, excited about, or thinking '
          'through',
      description:
          'Does not have to be heavy. Just one level below the surface. '
          "The difference between 'how was your weekend' and 'what are "
          "you working on that you are excited about' is small in effort "
          'and enormous in conversation quality.',
      premadeGoalId: UnmuteIds.w3d4,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w3d4_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Ask someone a question today that you are genuinely curious '
          'about the answer to - not performed curiosity, real curiosity',
      description:
          'Genuine curiosity changes everything about a conversation. '
          'The other person can tell the difference between someone going '
          'through social motions and someone who actually wants to know. '
          'Find the question you actually care about.',
      premadeGoalId: UnmuteIds.w3d4,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w3d4_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Do one stranger initiation rep with at least one follow-up '
          'question',
      description:
          'Combine the initiation skill from Week 2 with the follow-up '
          'skill from this week. One initiation, one follow-up, minimum '
          'two exchanges. This is the full pattern.',
      premadeGoalId: UnmuteIds.w3d4,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w3d4_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Log the difference between your small-talk conversations and '
          'your deeper one today - how did the energy change',
      description:
          'Most people notice that deeper conversations produce more '
          'energy, not less. Surface talk is draining because it gives '
          'nothing back. Real conversation is energizing because it '
          'involves actual connection.',
      premadeGoalId: UnmuteIds.w3d4,
      sortOrder: 3,
    ),

    // Week 3, Day 5 - Clean Exit (4 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w3d5_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'End at least one conversation today deliberately - a clean '
          'exit, not an awkward fade-out',
      description:
          "Something like 'I have to head out - really good talking to "
          "you' or 'I should get back to it, but I enjoyed this.' "
          'Direct, warm, not apologetic. Clean endings leave better '
          'impressions than conversations that trail off into mutual '
          'discomfort.',
      premadeGoalId: UnmuteIds.w3d5,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w3d5_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'In a group setting, join a conversation you are not already '
          'in - walk up, listen for 10 seconds, add something relevant',
      description:
          'Entering an existing group conversation is one of the '
          'higher-difficulty social skills. The technique is simple: '
          'listen first, then contribute. Do not lurk silently waiting '
          'for a gap that never comes. Ten seconds of listening, then '
          'speak.',
      premadeGoalId: UnmuteIds.w3d5,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w3d5_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Do one stranger initiation rep with at least one follow-up '
          'and one piece of self-disclosure',
      description:
          'Full conversation stack: initiate, follow up, share something '
          'about yourself. This is the complete toolkit from the last '
          'three weeks deployed in a single interaction.',
      premadeGoalId: UnmuteIds.w3d5,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w3d5_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Log any conversation today where you stayed longer than you '
          'wanted to because ending felt rude',
      description:
          'Over-staying because ending feels awkward is one of the most '
          'common social friction points. If you noticed it today, that '
          'awareness alone will start changing the behavior.',
      premadeGoalId: UnmuteIds.w3d5,
      sortOrder: 3,
    ),

    // Week 3, Day 6 - Proving Ground (3 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w3d6_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Have one complete conversation with a stranger - initiation, '
          'follow-ups, self-disclosure, a clean ending',
      description:
          'One conversation that uses the full toolkit. Initiate, ask '
          'follow-up questions, share something about yourself, end '
          'deliberately. This is the complete skill set deployed in a '
          'single interaction.',
      premadeGoalId: UnmuteIds.w3d6,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w3d6_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Compare how this conversation felt to your first stranger '
          'interaction on Ping day',
      description:
          'Two weeks ago you were asking strangers for the time. Today '
          'you had a real conversation with a stranger and ended it on '
          'your terms. The distance between those two moments is the '
          'skill you built.',
      premadeGoalId: UnmuteIds.w3d6,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w3d6_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Think about the person in your life who you enjoy talking to '
          'most - what do they do that makes conversations feel good',
      description:
          'You have probably spent three weeks unknowingly learning some '
          'of the same skills that person uses naturally. Follow-up '
          'questions, genuine interest, real sharing, clean transitions. '
          'Worth noticing the overlap.',
      premadeGoalId: UnmuteIds.w3d6,
      sortOrder: 2,
    ),

    // Week 3, Day 7 - Unmuted (4 tasks)
    PremadeTasksTableData(
      id: 'pt_un_w3d7_t1',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Go somewhere public today and have at least two real '
          'conversations with strangers - full conversations, not just '
          'transactions',
      description:
          'A cafe, a bookstore, a park, a gym, anywhere with humans. Two '
          'full conversations using everything from three weeks. This is '
          'the final proof that you are someone who can walk into a room '
          'and connect.',
      premadeGoalId: UnmuteIds.w3d7,
      sortOrder: 0,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w3d7_t2',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Reread the sentence you wrote to yourself on Week 1 Day 7 '
          'about why you are doing this',
      description:
          'Does the person who wrote that sentence match the person you '
          'are now? Three weeks ago you were adjusting your speaking '
          'volume. Today you are having real conversations with strangers '
          'and ending them on your own terms.',
      premadeGoalId: UnmuteIds.w3d7,
      sortOrder: 1,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w3d7_t3',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Note the single biggest shift from three weeks ago - volume, '
          'eye contact, initiation, continuation, or something else '
          'entirely',
      description:
          'Pick the one change that had the largest impact on how you '
          'experience social situations. That is the skill that was '
          'holding everything else back.',
      premadeGoalId: UnmuteIds.w3d7,
      sortOrder: 2,
    ),
    PremadeTasksTableData(
      id: 'pt_un_w3d7_t4',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name:
          'Commit to one ongoing practice from this goal that you will '
          'keep doing after it ends - just one, the single most valuable '
          'rep',
      description:
          'Not all of it. The one practice that produced the most '
          'return. Weekly stranger conversations, daily follow-up '
          'questions, deliberate eye contact - whatever moved the needle '
          'most. Write it down. Your final dungeon is ready.',
      premadeGoalId: UnmuteIds.w3d7,
      sortOrder: 3,
    ),
  ];
}
