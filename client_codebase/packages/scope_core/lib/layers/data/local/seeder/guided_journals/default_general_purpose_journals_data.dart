import 'dart:convert';

import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';

class DefaultGeneralPurposeJournalsData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  static String _encodeQuestions(List<String> questions) =>
      jsonEncode(questions);

  static String _encodeTimePeriodTypes(List<String> types) => jsonEncode(types);

  static List<GuidedJournalQuestionSetsTableData> generalPurposeJournals = [
    // Self-Knowledge & Values (4 Journals)
    // 1. Inner Compass
    GuidedJournalQuestionSetsTableData(
      id: 'qs_inner_compass',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Inner Compass',
      questions: _encodeQuestions([
        'Think about a recent moment where you felt truly aligned - like you were doing exactly what you should be doing. What were you doing, and why did it feel right?',
        'What matters most to you right now in this season of your life - not what should matter, but what actually does?',
        'Where in your life do your actions and your values feel out of sync? What does that gap look like day to day?',
        'If you could only pass on three principles to someone you care about, what would they be?',
        'What is one small, concrete thing you could do this week that would bring your life closer to what you actually value?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 2. The Forge
    GuidedJournalQuestionSetsTableData(
      id: 'qs_the_forge',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Forge',
      questions: _encodeQuestions([
        'What roles do you play in your life right now - at work, at home, in relationships, in your own mind?',
        'Which of these roles feels most authentically you, and which feels more like a costume you wear?',
        'Is there a part of your identity you\u2019ve outgrown but haven\u2019t let go of yet? What keeps it in place?',
        'What is something you\u2019ve started to become that excites you, even if it\u2019s not fully formed yet?',
        'If you could introduce yourself to a stranger with complete honesty - no resume, no roles - what would you say?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 3. Root System
    GuidedJournalQuestionSetsTableData(
      id: 'qs_root_system',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Root System',
      questions: _encodeQuestions([
        'Pick something you\u2019ve been spending significant time or energy on lately. Why does it matter to you - what\u2019s the deeper reason beneath the obvious one?',
        'When you imagine giving up on this thing entirely, what feeling comes up? What does that feeling tell you?',
        'Are you pursuing this because you genuinely want to, or because you feel you should? How can you tell the difference?',
        'What would it look like to do this thing from a place of desire rather than obligation?',
        'What is one thing you do regularly that you\u2019ve never questioned the why behind? Take a moment to question it now.',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 4. Spark Map
    GuidedJournalQuestionSetsTableData(
      id: 'qs_spark_map',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Spark Map',
      questions: _encodeQuestions([
        'When was the last time you lost track of time because you were so absorbed in something? What were you doing?',
        'What activities or experiences leave you feeling more energized after than before - even if they require effort?',
        'What did you love doing as a child that you rarely or never do now? What drew you to it then?',
        'Think about the people whose lives you find genuinely inspiring (not envious - inspiring). What specifically about their path resonates with you?',
        'If you had a completely free day with no obligations and no guilt, what would you actually do - not what sounds impressive, but what you\u2019d genuinely choose?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // Emotional processing (6 Journals)

    // 5. Shadow Inventory
    GuidedJournalQuestionSetsTableData(
      id: 'qs_shadow_inventory',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Shadow Inventory',
      questions: _encodeQuestions([
        'What quality in other people irritates or bothers you the most? Be honest - there\u2019s no wrong answer here.',
        'Is there any chance that quality exists in you too, in some form - even a small one? What might it look like?',
        'What emotion do you tend to avoid or push away most often? What do you do instead of feeling it?',
        'Think about a part of yourself you\u2019re not proud of. What would it say if you gave it a voice and actually listened?',
        'What would change in your life if you could accept this part of yourself without needing to fix it first?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 6. The Furnace
    GuidedJournalQuestionSetsTableData(
      id: 'qs_the_furnace',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Furnace',
      questions: _encodeQuestions([
        'What are you angry about right now - or what has made you angry recently that you haven\u2019t fully processed?',
        'Underneath the anger, what other feeling might be hiding? Hurt, fear, helplessness, betrayal - what\u2019s the layer below?',
        'What is this anger trying to protect or defend? What boundary or value has been crossed?',
        'If you expressed this anger in a way you\u2019d feel proud of - directly, clearly, without cruelty - what would you say and to whom?',
        'What do you need right now to let some of this heat release? Not to suppress it - to let it move through you.',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 7. The Hollow
    GuidedJournalQuestionSetsTableData(
      id: 'qs_the_hollow',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Hollow',
      questions: _encodeQuestions([
        'What loss, ending, or absence are you carrying right now - whether recent or old, large or small?',
        'What do you miss most specifically? Not the general thing, but the particular details - sounds, routines, moments, feelings.',
        'What has this loss taught you about what you value? What did it reveal by its absence?',
        'Is there any part of this grief that feels unfinished - something unsaid, undone, or unacknowledged?',
        'What would it look like to honor what you\u2019ve lost while still moving forward? What does carrying it well look like?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 8. Unraveling
    GuidedJournalQuestionSetsTableData(
      id: 'qs_unraveling',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Unraveling',
      questions: _encodeQuestions([
        'What is the strongest emotion you\u2019ve felt in the past few days? Name it as precisely as you can - not just \u201cbad\u201d or \u201cstressed,\u201d but the specific shade.',
        'When did it start? Can you trace it back to a specific moment, interaction, or thought?',
        'Where do you feel this emotion in your body right now as you think about it? Describe the physical sensation - tightness, heat, heaviness, hollowness.',
        'What is this emotion trying to tell you? If it had a message, what would it be?',
        'Now that you\u2019ve sat with it - what do you need? Not what you think you should need, but what would actually help right now.',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 9. Pressure Release
    GuidedJournalQuestionSetsTableData(
      id: 'qs_pressure_release',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Pressure Release',
      questions: _encodeQuestions([
        'What is weighing on you the most right now? Write it out - get it out of your head and onto the page.',
        'How much of this is within your control, and how much is outside it? Try to separate the two honestly.',
        'What is the worst realistic outcome you\u2019re afraid of? Now - how would you actually cope if it happened?',
        'What are you carrying that isn\u2019t yours to carry? Is there something here that belongs to someone else\u2019s responsibility?',
        'What is one thing you can do today - even something very small - to take some pressure off yourself?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 10. After the Storm
    GuidedJournalQuestionSetsTableData(
      id: 'qs_after_the_storm',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'After the Storm',
      questions: _encodeQuestions([
        'Describe a recent conflict or tension you experienced. What happened, from your perspective?',
        'Now try to step into the other person\u2019s shoes. What might they have been feeling, needing, or fearing in that moment?',
        'What was your part in it - not to take all the blame, but to honestly own your contribution?',
        'What was the deeper need or value at stake for you in this conflict? What were you really protecting?',
        'If you could replay this interaction with full wisdom and calm, what would you do differently - and what would you keep the same?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // Self-relationship (5 Journals)

    // 11. The Inner Rival
    GuidedJournalQuestionSetsTableData(
      id: 'qs_the_inner_rival',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Inner Rival',
      questions: _encodeQuestions([
        'What has your inner critic been saying to you lately? Write down its most frequent messages - the actual words it uses.',
        'Whose voice does it sound like? Where did you first learn to talk to yourself this way?',
        'What is this critical voice trying to protect you from? What does it think will happen if you don\u2019t listen?',
        'If your closest friend came to you with the same situation, what would you say to them instead?',
        'Write one sentence to your inner critic - not to silence it, but to let it know you\u2019ve heard it and you\u2019ll take it from here.',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 12. Safe Harbor
    GuidedJournalQuestionSetsTableData(
      id: 'qs_safe_harbor',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Safe Harbor',
      questions: _encodeQuestions([
        'What are you struggling with right now that you haven\u2019t been fully kind to yourself about?',
        'Remind yourself: who else in the world is going through something similar right now? You\u2019re not the only one - this is part of being human.',
        'What would you say to comfort a loved one going through this exact same thing? Write it down - then read it back to yourself.',
        'What do you need to hear right now that no one is saying to you? Say it to yourself now, in writing.',
        'What is one concrete way you could take care of yourself today - not as a reward, but as a basic act of kindness?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 13. Inner Authority
    GuidedJournalQuestionSetsTableData(
      id: 'qs_inner_authority',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Inner Authority',
      questions: _encodeQuestions([
        'In what areas of your life do you trust yourself, and in what areas do you tend to second-guess or seek constant validation?',
        'Think about a time you trusted your gut and it turned out well. What did that instinct feel like before you acted on it?',
        'What would you decide or do differently if you fully trusted yourself right now?',
        'Where did you learn to distrust yourself? Was there a moment, a person, or a pattern that taught you your own judgment wasn\u2019t enough?',
        'What is one area where you\u2019re ready to start trusting yourself more - even if it feels uncomfortable?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 14. Laying Down Arms
    GuidedJournalQuestionSetsTableData(
      id: 'qs_laying_down_arms',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Laying Down Arms',
      questions: _encodeQuestions([
        'Who or what are you holding resentment toward? Describe the situation and what it cost you.',
        'How is carrying this affecting you right now - your energy, your mood, your relationships, your body?',
        'What would you need to hear, understand, or feel in order to begin releasing this? Be honest about what forgiveness would actually require.',
        'Forgiveness doesn\u2019t mean what happened was okay. With that in mind - what would your life look like if you could set this burden down?',
        'Is there anything you need to forgive yourself for in this situation - a choice, a reaction, or something you didn\u2019t do?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 15. Open Gate
    GuidedJournalQuestionSetsTableData(
      id: 'qs_open_gate',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Open Gate',
      questions: _encodeQuestions([
        'What is something you\u2019ve been avoiding being vulnerable about - with others or even with yourself?',
        'What do you fear would happen if you were fully honest about this? What\u2019s the worst-case scenario in your mind?',
        'Has anyone ever been vulnerable with you in a way that brought you closer to them? What did that feel like from the receiving end?',
        'What would it feel like to let someone in on this - not to fix it, just to know about it?',
        'What is one small step toward being more open about this - with yourself, with someone safe, or even just on this page?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // Growth & Challenge (6 Journals)
    // 16. Breaking Chains
    GuidedJournalQuestionSetsTableData(
      id: 'qs_breaking_chains',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Breaking Chains',
      questions: _encodeQuestions([
        'What is a belief about yourself that holds you back - something you treat as fact but might actually be a story? Write it down as a clear statement.',
        'Where did this belief come from? Can you trace it to a specific experience, person, or period in your life?',
        'What evidence supports this belief - and what evidence contradicts it? Try to be fair to both sides.',
        'If you didn\u2019t hold this belief, what would you do differently? What becomes possible?',
        'Write a new, more accurate statement to replace the old one. It doesn\u2019t have to be the opposite - just more true.',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 17. Edge of the Map
    GuidedJournalQuestionSetsTableData(
      id: 'qs_edge_of_the_map',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Edge of the Map',
      questions: _encodeQuestions([
        'What is something you want to do but keep avoiding because it feels scary, uncomfortable, or uncertain?',
        'What specifically are you afraid of? Name the fear precisely - rejection, failure, embarrassment, the unknown?',
        'What is the cost of continuing to avoid this? What are you missing out on by staying safe?',
        'Think about a time you did something that scared you and survived it - maybe even grew from it. What did you learn?',
        'What would the bravest version of you do about this - and what is one small step in that direction you could take?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 18. Good Enough
    GuidedJournalQuestionSetsTableData(
      id: 'qs_good_enough',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Good Enough',
      questions: _encodeQuestions([
        'Where in your life are you holding yourself to a standard that might be unrealistically high? What does that standard look like?',
        'What does perfectionism cost you - in time, in stress, in missed opportunities, in relationships?',
        'What are you afraid would happen if you did something at 80% instead of 100%? Is that fear based on evidence or assumption?',
        'Think about something you did imperfectly that still turned out fine - or even well. What does that tell you?',
        'What is one area where you could practice \u201cgood enough\u201d this week? What would that specifically look like?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 19. Level-Up Log
    GuidedJournalQuestionSetsTableData(
      id: 'qs_level_up_log',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Level-Up Log',
      questions: _encodeQuestions([
        'What is a skill, quality, or area of your life that you\u2019ve genuinely improved in - even if no one else has noticed?',
        'What did that growth require from you? What did you have to push through, give up, or repeatedly practice?',
        'What is something you can do now that you couldn\u2019t do a year ago? Don\u2019t be modest - name it.',
        'Where are you currently in the messy middle of learning something - not yet good, but better than when you started?',
        'What growth are you most proud of - not because it was impressive, but because you know how hard it was?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 20. The Crossroads
    GuidedJournalQuestionSetsTableData(
      id: 'qs_the_crossroads',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Crossroads',
      questions: _encodeQuestions([
        'What decision are you currently wrestling with? Describe the options as you see them.',
        'For each option - what are you most drawn to about it, and what are you most afraid of?',
        'Fast-forward five years. Which choice do you think you\u2019d regret not making? Why?',
        'What would you decide if you weren\u2019t afraid? And what would you decide if fear were the only factor?',
        'What does your gut say - and what\u2019s stopping you from listening to it?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 21. Letter to Tomorrow
    GuidedJournalQuestionSetsTableData(
      id: 'qs_letter_to_tomorrow',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Letter to Tomorrow',
      questions: _encodeQuestions([
        'Imagine yourself one year from now, living the life you\u2019re working toward. Where are you, and what does a typical day look like?',
        'What does that version of you know or believe that you\u2019re still learning right now?',
        'What current habit, choice, or mindset would your future self thank you for? What would they wish you\u2019d changed sooner?',
        'Write a short message from your future self to you right now. What encouragement or advice would they give?',
        'What is one thing you could start doing today that would make your future self\u2019s life meaningfully better?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // Relationships & Connection (3 Journals)
    // 22. The Mirror
    GuidedJournalQuestionSetsTableData(
      id: 'qs_the_mirror',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Mirror',
      questions: _encodeQuestions([
        'Choose one important relationship in your life. How would you describe its current state - honestly, without spin?',
        'What do you appreciate about this person that you might not express often enough?',
        'What tension, distance, or unspoken thing exists between you? What\u2019s your role in it?',
        'What does this person need from you that you might not be giving - and what do you need from them that you\u2019re not getting?',
        'What would this relationship look like if it were at its best? What\u2019s one thing you could do to move it in that direction?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 23. Signal Fire
    GuidedJournalQuestionSetsTableData(
      id: 'qs_signal_fire',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Signal Fire',
      questions: _encodeQuestions([
        'How connected do you feel to the people in your life right now - honestly? Not how connected you should feel, but how connected you actually feel.',
        'What kind of connection are you missing the most - deep conversation, physical presence, shared laughter, being truly seen, something else?',
        'What gets in the way of you reaching out to people? What stops you from initiating connection?',
        'Who comes to mind when you think about someone you\u2019d like to reconnect with or spend more time with?',
        'What is one step you could take this week to create or deepen a moment of real connection with someone?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 24. Drawing the Line
    GuidedJournalQuestionSetsTableData(
      id: 'qs_drawing_the_line',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Drawing the Line',
      questions: _encodeQuestions([
        'Where in your life do you feel overextended, resentful, or taken for granted? What situation or relationship comes to mind first?',
        'What boundary is missing or being crossed? Try to name it specifically - what would you need to say or change?',
        'What makes it hard to set or enforce this boundary? What are you afraid of losing?',
        'Think about a boundary you have successfully set in the past. What happened afterward - was the feared consequence as bad as you expected?',
        'What is one boundary you\u2019re ready to establish or reinforce? How could you communicate it clearly and kindly?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // Meaning & Purpose (4 Journals)
    // 25. Finding Signal
    GuidedJournalQuestionSetsTableData(
      id: 'qs_finding_signal',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Finding Signal',
      questions: _encodeQuestions([
        'Think about a difficult experience you\u2019ve been through - one that you\u2019ve had some distance from. What happened?',
        'Looking back now, did anything good come from it - growth, clarity, changed priorities, deeper relationships? Even something small.',
        'What did you learn about yourself through that experience that you might not have learned otherwise?',
        'How has that experience shaped how you approach similar situations now? Has it made you more cautious, more resilient, or something else?',
        'If you could give meaning to that experience - not justify it, but find something worth keeping from it - what would it be?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 26. Hidden Treasures
    GuidedJournalQuestionSetsTableData(
      id: 'qs_hidden_treasures',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Hidden Treasures',
      questions: _encodeQuestions([
        'What is something in your life right now that you usually take for granted but would deeply miss if it were gone tomorrow?',
        'Think about a person who has positively shaped your life. What specifically did they do, and how did it affect who you\u2019ve become?',
        'What is a difficulty or limitation in your life that has unexpectedly given you something valuable - strength, perspective, creativity, empathy?',
        'What small, ordinary moment from this past week brought you a flash of genuine goodness - even if it passed quickly?',
        'If you wrote a thank-you note to life for one thing you have right now, what would it be for and what would you say?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 27. Mapping the Dark
    GuidedJournalQuestionSetsTableData(
      id: 'qs_mapping_the_dark',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Mapping the Dark',
      questions: _encodeQuestions([
        'What are you most afraid of right now - not phobias, but the deeper fears about your life, your future, or yourself?',
        'Pick the fear that has the most power over your behavior. How does it influence what you do or avoid doing?',
        'Is this fear based on something that has actually happened to you, or on something you\u2019re imagining could happen? Where\u2019s the line?',
        'If this fear came true - the actual worst case - what would you do? How would you cope? You\u2019ve survived difficult things before.',
        'What would you pursue, try, or say if this fear lost its grip on you, even just a little?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // 28. Drop the Weight
    GuidedJournalQuestionSetsTableData(
      id: 'qs_drop_the_weight',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Drop the Weight',
      questions: _encodeQuestions([
        'What are you holding onto that you know, deep down, you need to release - a grudge, a regret, an expectation, an identity, a hope?',
        'What has holding onto this cost you? How has it affected your energy, your peace, your ability to move forward?',
        'What are you afraid will happen if you let go? What do you think you\u2019ll lose?',
        'What might you gain - or what might become possible - if you released this?',
        'You don\u2019t have to let go all at once. But if you could loosen your grip just slightly - what would that first small release look like?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // Body & Presence (1 Journal)
    // 29. Body Scan
    GuidedJournalQuestionSetsTableData(
      id: 'qs_body_scan',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'Body Scan',
      questions: _encodeQuestions([
        'Right now, before thinking about anything - scan your body from head to feet. Where do you notice tension, discomfort, or heaviness? Where do you feel ease?',
        'Pick the area with the strongest sensation. If that part of your body could speak, what would it say? What message is it holding?',
        'How have you been treating your body lately - with care, with neglect, with demands? Be honest without judging yourself.',
        'What is your body asking for that you\u2019ve been ignoring - more rest, movement, nourishment, gentleness, medical attention?',
        'What is one way you could listen to your body today - one small act of physical care or attention?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),

    // Perspective & Wisdom (1 Journal)
    // 30. The Inventory
    GuidedJournalQuestionSetsTableData(
      id: 'qs_the_inventory',
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Inventory',
      questions: _encodeQuestions([
        'What is going well in your life right now that you want to protect and not take for granted?',
        'What isn\u2019t working - where are the friction points, the stagnation, or the slow decline you\u2019ve been ignoring?',
        'What have you been avoiding or procrastinating on, and what is the real reason - not the excuse, but the actual barrier?',
        'What is one thing in your life that needs a decision, a conversation, or an action that you keep deferring?',
        'If you could change one thing about your current situation starting tomorrow, what would it be and what\u2019s the first step?',
      ]),
      targetedTimePeriodTypes: _encodeTimePeriodTypes([]),
      isForPlanning: false,
      isForReflection: false,
    ),
  ];
}
