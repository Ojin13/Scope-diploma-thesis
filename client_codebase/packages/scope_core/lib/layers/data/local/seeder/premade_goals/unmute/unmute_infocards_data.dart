import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/unmute/unmute_ids.dart';

class UnmuteInfocardsData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  static List<PremadeInfocardsTableData> infocards = [
    // Week 1 - Week-level infocard
    PremadeInfocardsTableData(
      id: UnmuteIds.icW1Voice,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The voice problem under the confidence problem',
      premadeGoalId: UnmuteIds.w1,
      sortOrder: 0,
      content:
          'Most people who think they are shy are not actually shy. They are '
          'quiet. They speak 20 percent softer than the room requires, rush '
          'their sentences so they finish sooner, and break eye contact before '
          'a greeting is complete. Other people read these signals as '
          'uncertainty and respond accordingly, which reinforces the pattern. '
          'It becomes a loop that feels like a personality trait but is '
          'actually a set of mechanical habits.\n\n'
          'Research in social psychology has consistently shown that '
          'paralinguistic cues - voice volume, speaking pace, and tonal '
          'variation - account for a large portion of how others judge '
          'confidence and competence. A 1979 study by Apple, Streeter, and '
          'Krauss found that faster speech and lower volume were associated '
          'with perceptions of passivity and lower social status, independent '
          'of what was actually being said. Your words matter less than how '
          'you deliver them.\n\n'
          'The good news is that voice and presence are mechanical skills. '
          'You can change them in days, not years. Speaking at the right '
          'volume, holding eye contact through a full greeting, and not '
          'rushing your words shifts how you come across before you have said '
          'anything interesting. This week is not about what you say. It is '
          'about how you deliver the things you are already saying.',
    ),

    // Week 1, Day 3 - Pace
    PremadeInfocardsTableData(
      id: UnmuteIds.icW1d3Pace,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Why slowing down makes you sound more confident',
      premadeGoalId: UnmuteIds.w1d3,
      sortOrder: 0,
      content:
          'When people feel socially uncertain, they speed up. They rush '
          'through sentences to get to the end faster, trail off mid-thought, '
          'and fill pauses with filler words. The instinct is to minimize the '
          'time they are exposed to potential judgment. But listeners read '
          'speed as anxiety and slowness as composure.\n\n'
          'Research on speech rate and persuasion shows that moderate pacing '
          '- not slow, but deliberate - is consistently rated as more '
          'confident and credible. The key is not speaking like a movie '
          'villain. It is finishing your sentences without rushing, pausing '
          'briefly before answering questions, and not trailing off because '
          'you assumed the other person lost interest halfway through.\n\n'
          'There is a simple test. Record yourself speaking at your normal '
          'pace, then 20 percent slower. Almost everyone finds that the '
          'slower version sounds more assured while feeling almost identical '
          'to produce. The gap between how rushed speech feels internally and '
          'how it sounds externally is larger than most people expect. Today '
          'you close that gap.',
    ),

    // Week 2 - Week-level infocard
    PremadeInfocardsTableData(
      id: UnmuteIds.icW2Approach,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Why approach anxiety is not about the approach',
      premadeGoalId: UnmuteIds.w2,
      sortOrder: 0,
      content:
          'Nobody is actually afraid of asking someone for the time. What '
          'people fear is the moment before they speak - the gap between '
          'deciding to do something social and doing it. That gap fills with '
          'reasons not to. They look busy. It would be weird. What if they do '
          'not respond. Every second of hesitation makes the action feel '
          'larger than it actually is.\n\n'
          "Psychologist Peter Gollwitzer's research on implementation "
          'intentions explains why. When you form a specific if-then plan - '
          'if I see someone reading a book I like, then I will say something '
          'about it - you bypass the deliberation phase. The decision is '
          'already made. Without that pre-commitment, your brain runs a '
          'cost-benefit analysis in real time, and the costs always look '
          'larger than they are because the social risk feels immediate while '
          'the reward feels uncertain.\n\n'
          'Experienced socially confident people describe a similar pattern '
          'as a three-second window. When you notice a social opportunity, '
          'you have about three seconds before your brain generates enough '
          'objections to stop you. Act inside that window and the action '
          'feels normal. Hesitate and it grows into a wall. This week trains '
          'that window. Each daily challenge is designed so the action itself '
          'is trivial. The only hard part is not thinking yourself out of it.',
    ),

    // Week 2, Day 4 - Listening
    PremadeInfocardsTableData(
      id: UnmuteIds.icW2d4Listening,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The difference between hearing and listening',
      premadeGoalId: UnmuteIds.w2d4,
      sortOrder: 0,
      content:
          'Most people in conversations are not listening. They are waiting '
          'for their turn to speak. While the other person talks, they are '
          'assembling their response, scanning for a transition to their own '
          'story, or simply enduring the silence between their own '
          'contributions. Research on conversational dynamics confirms this - '
          'the average person starts formulating their response within the '
          'first few seconds of the other person speaking.\n\n'
          'The problem is that people can tell. When someone is genuinely '
          'listening versus politely waiting, the difference shows in their '
          'follow-up. A person who was waiting responds with something '
          'tangentially related or pivots to their own experience. A person '
          'who was listening asks about what was actually said. The second '
          'person is far rarer and far more valued socially.\n\n'
          'Active listening is not a personality trait. It is an attentional '
          'skill that improves with practice. The simplest version: when '
          'someone finishes a thought, ask one question about what they just '
          'said before introducing anything of your own. This single behavior '
          'produces better conversations than any amount of wit, charm, or '
          'interesting stories. It also happens to be the skill you will '
          'practice today.',
    ),

    // Week 3 - Week-level infocard
    PremadeInfocardsTableData(
      id: UnmuteIds.icW3Followup,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The follow-up question is the whole skill',
      premadeGoalId: UnmuteIds.w3,
      sortOrder: 0,
      content:
          'Most conversations die at the second exchange. Someone shares '
          'something, the other person responds with their own version, and '
          'then there is a pause and it is over. Almost nobody asks a real '
          'follow-up question - and the people who do stand out immediately. '
          'Research by Karen Huang and colleagues at Harvard Business School '
          'found that people who ask follow-up questions are perceived as '
          'significantly more likeable, more attentive, and more worth '
          'talking to.\n\n'
          'The mechanics are simple. When someone tells you something, '
          "instead of matching with your own version - 'oh yeah, I did that "
          "too' - ask one more thing about theirs. How did you get into "
          'that. What is the best part. How long have you been doing it. The '
          'question costs nothing and produces far more conversation than a '
          'matched response would. It also signals something rare: that you '
          'are genuinely interested in the other person, not just waiting for '
          'your turn to talk.\n\n'
          'This week you train the follow-up question alongside a few other '
          'continuation skills - how to share something about yourself '
          'without hijacking the conversation, how to tell a short story, and '
          'how to end a conversation gracefully instead of letting it trail '
          'into awkward silence. Small skills with outsized effects on how '
          'people experience talking to you.',
    ),

    // Week 3, Day 2 - Disclosure
    PremadeInfocardsTableData(
      id: UnmuteIds.icW3d2Disclosure,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Why sharing something real changes the conversation',
      premadeGoalId: UnmuteIds.w3d2,
      sortOrder: 0,
      content:
          "Psychologist Sidney Jourard's research on self-disclosure "
          'established one of the most consistent findings in social '
          'psychology: disclosure begets disclosure. When you share something '
          'genuine about yourself, the other person almost always reciprocates '
          'at a similar depth. This creates a feedback loop that naturally '
          'deepens a conversation without either person forcing it.\n\n'
          'The key is calibration. Too little sharing keeps conversations at '
          'the surface level - you become a good interviewer but remain a '
          'stranger. Too much too fast creates discomfort. The sweet spot is '
          'one or two sentences of real personal information matched to the '
          'context. At a bookstore you might mention a book that changed how '
          'you think about something. In a work conversation you might share '
          'what you are actually working toward, not just what you are '
          'doing.\n\n'
          "Collins and Miller's 1994 meta-analysis found that people who "
          'disclose are liked more, people disclose more to those they like, '
          'and people like others more after disclosing to them. It is a '
          'triple-reinforcing loop. The difficult part for many people is '
          'overriding the instinct to deflect or minimize when given an '
          'opening to share. Today you practice resisting that instinct.',
    ),
  ];
}
