import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/awakening/awakening_ids.dart';

class AwakeningInfocardsData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  static List<PremadeInfocardsTableData> infocards = [
    // Week 1 - Week-level infocard
    PremadeInfocardsTableData(
      id: AwakeningIds.icW1SmallActions,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Why small actions outperform big plans',
      premadeGoalId: AwakeningIds.w1,
      sortOrder: 0,
      content:
          'Every January millions of people write ambitious resolutions. By '
          'February 80 percent have quit. The failure is not about willpower. Big plans '
          'require sustained motivation, and motivation fluctuates daily based on sleep, '
          'stress, mood, and a dozen variables you cannot control.\n\n'
          'Psychologist BJ Fogg spent two decades at Stanford studying behavior change. '
          'His conclusion is counterintuitive: the smaller the action, the more likely '
          'it sticks. Not because small actions matter more, but because they actually '
          'happen. A 10-minute walk happens. A 90-minute gym session gets skipped. Once '
          'the small action happens consistently, your brain updates its self-image. '
          'You stop being someone who wants to get in shape and become someone who moves '
          'every day. That identity shift drives bigger changes naturally.\n\n'
          'This goal is built on that principle. Each day is a mix of quick measurements '
          'and concrete actions. None of it takes more than 20 minutes. All of it '
          'compounds.',
    ),

    // Week 1, Day 3 - Attention economy
    PremadeInfocardsTableData(
      id: AwakeningIds.icW1d3Attention,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'How the attention economy is designed against you',
      premadeGoalId: AwakeningIds.w1d3,
      sortOrder: 0,
      content:
          'Every major social media platform employs engineers whose job is to '
          'maximize the minutes you spend inside their app. They use variable ratio '
          'reinforcement - the same reward schedule behind slot machines - to keep you '
          'scrolling. The pull-to-refresh gesture is literally modeled after a slot '
          'machine lever. This is publicly documented by former employees of these '
          'companies.\n\n'
          'The average person checks their phone 96 times per day and spends over 4 '
          'hours on it. Most of that time is not deliberate. It is a reflexive response '
          'to boredom or the micro-gaps between activities. Understanding this is not '
          'about feeling guilty. It is about recognizing the game so you can play it '
          'on your own terms.\n\n'
          'Today you get your actual number. Once you have real data instead of a vague '
          'sense, you can make informed decisions about where your attention goes. '
          'Knowledge is the starting point.',
    ),

    // Week 1, Day 4 - Friendships
    PremadeInfocardsTableData(
      id: AwakeningIds.icW1d4Connection,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Why friendships need active maintenance',
      premadeGoalId: AwakeningIds.w1d4,
      sortOrder: 0,
      content:
          'The Harvard Study of Adult Development tracked 724 participants for over '
          '80 years. The single strongest predictor of health, happiness, and longevity '
          'was not income, career success, or fitness. It was the quality of close '
          'relationships. Nothing else came close.\n\n'
          'The tricky part is that friendships fade gradually. There is no notification '
          'saying it has been 47 days since you talked to your close friend. There is '
          'no moment where a friendship officially downgrades - it just quietly loses '
          'momentum. Research shows that most adults lose about two close friends every '
          'decade after their mid-twenties. Not through conflict. Through drift. It '
          'happens to everyone.\n\n'
          'The fix is simple. One message, one call, one plan to meet up. That is all '
          'it takes to reset the momentum. Today is about reconnecting with someone '
          'and seeing how it feels.',
    ),

    // Week 1, Day 5 - Emotions
    PremadeInfocardsTableData(
      id: AwakeningIds.icW1d5Emotions,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Why most people are terrible at understanding their own emotions',
      premadeGoalId: AwakeningIds.w1d5,
      sortOrder: 0,
      content:
          'Most people deal with emotions by not dealing with them. Push through, '
          'stay busy, distract yourself. The problem is that suppressed emotions do not '
          'disappear. They come out sideways - as irritability, brain fog, numbness, '
          'avoidance, or that low-level restlessness where everything feels slightly '
          'off but you cannot explain why.\n\n'
          'Neuroscience research shows that simply naming an emotion reduces its '
          'intensity. UCLA researchers found that putting feelings into words - even '
          'just one word - activates the prefrontal cortex and calms the amygdala, '
          "the brain's alarm system. This is not therapy. It is the same mechanism "
          'as debugging code: you cannot fix what you have not identified.\n\n'
          'Today you are going to track energy and mood together. Not to analyze '
          'yourself, just to start noticing patterns that most people never bother '
          'to look at. One word for energy, one word for mood. That is enough to '
          'start seeing the connection between what you do and how you feel.',
    ),

    // Week 2 - Week-level infocard
    PremadeInfocardsTableData(
      id: AwakeningIds.icW2Compound,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'What actually happens in your brain during the first two weeks',
      premadeGoalId: AwakeningIds.w2,
      sortOrder: 0,
      content:
          'Your brain runs on defaults - neural pathways that fire when you are '
          'not consciously directing your attention. These defaults are shaped by '
          'repetition. If you spend most evenings scrolling, that becomes the pattern '
          'your brain reaches for when you are bored. If most mornings are rushed, '
          'that frantic state becomes your morning mode.\n\n'
          'Research by Phillippa Lally at University College London found that forming '
          'a new habit takes an average of 66 days - not the 21 days that gets repeated '
          'everywhere. But here is what matters for you right now: the study also showed '
          'that the first two weeks are where the steepest gains in automaticity happen. '
          'The behavior does not feel automatic yet, but the neural groundwork is being '
          'laid faster now than it will be at any later point. Missing a single day did '
          'not significantly derail progress - what mattered was getting back on track.\n\n'
          'You are in that steep early window right now. The actions from last week '
          'already started shifting your patterns. This week the goal is to repeat what '
          'worked often enough that your brain begins to recognize it as a pattern '
          'worth keeping. Not through white-knuckling it - through consistent, '
          'low-friction repetition.',
    ),

    // Week 2, Day 2 - Movement and brain
    PremadeInfocardsTableData(
      id: AwakeningIds.icW2d2Movement,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'What 15 minutes of movement actually does to your brain',
      premadeGoalId: AwakeningIds.w2d2,
      sortOrder: 0,
      content:
          'When you exercise, your brain releases a chemical cocktail that no '
          'supplement can replicate. BDNF acts like fertilizer for neurons, literally '
          'growing new connections in your hippocampus. Endorphins blunt stress. '
          'Dopamine restores your ability to feel motivated. Serotonin stabilizes mood '
          'for hours after the session.\n\n'
          'The surprising part is the dose. A meta-analysis in the British Journal of '
          'Sports Medicine found that sessions as short as 10 to 15 minutes produced '
          'significant improvements in mood, focus, and cognitive function. You do not '
          'need an hour at the gym. You need 15 minutes of anything that raises your '
          'heart rate.\n\n'
          'The effect is immediate. Within 20 minutes of finishing, your prefrontal '
          'cortex - the area responsible for planning, focus, and impulse control - '
          'shows increased blood flow and activity. This is not a benefit you wait '
          'weeks to feel. It is a same-day upgrade to how your brain performs.',
    ),

    // Week 2, Day 5 - Starting
    PremadeInfocardsTableData(
      id: AwakeningIds.icW2d5Starting,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Why starting is the hardest part of anything',
      premadeGoalId: AwakeningIds.w2d5,
      sortOrder: 0,
      content:
          'In physics there is a concept called static friction. The force '
          'required to start moving an object at rest is significantly higher than the '
          'force needed to keep it moving. Human behavior works the same way. The '
          'barrier to starting something is almost always larger than the difficulty '
          'of doing it.\n\n'
          'Researchers at the University of Chicago found that people consistently '
          'overestimate how unpleasant a task will be before starting and consistently '
          'report it as easier than expected once they begin. Your brain tends to '
          'imagine tasks as harder than they turn out to be, which creates avoidance.\n\n'
          'The fix is to make starting so small your brain cannot generate a credible '
          'objection. Read one page, not a chapter. Code for five minutes, not an hour. '
          'Once you are in motion, continuing is almost always easier than your brain '
          'predicted. Today you prove that to yourself with 20 minutes on something you '
          'have been meaning to start.',
    ),
  ];
}
