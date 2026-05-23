using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Migrations.PostgreSql.Migrations
{
    /// <inheritdoc />
    public partial class CleanupSeedStringDashes : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.UpdateData(
                table: "GuidedJournalQuestionSets",
                keyColumn: "Id",
                keyValue: "qs_unmute_w1_voice",
                column: "Questions",
                value: "[\"Which of this week\\u0027s skills - volume, eye contact, pace, or posture - produced the biggest shift in how you felt during conversations? What made that one stand out?\",\"When you greeted strangers, what surprised you about how people responded? Did the reality match what you expected?\",\"What is one social habit you had before this week that you now recognize was avoidance disguised as preference - like wearing headphones everywhere or choosing self-checkout?\"]"
            );

            migrationBuilder.UpdateData(
                table: "GuidedJournalQuestionSets",
                keyColumn: "Id",
                keyValue: "qs_unmute_w2_initiation",
                column: "Questions",
                value: "[\"What was the single hardest initiation you made this week, and what made it feel harder than the others?\",\"How did your prediction of how interactions would go compare to how they actually went? What does that gap tell you about how your brain estimates social risk?\",\"Think about the three-second window - acting before your brain generates objections. Did that get easier with practice, or does it still require conscious effort?\",\"Who is one person you spoke to this week that you would never have spoken to before starting this goal?\"]"
            );

            migrationBuilder.UpdateData(
                table: "GuidedJournalQuestionSets",
                keyColumn: "Id",
                keyValue: "qs_unmute_w3_reflection",
                column: "Questions",
                value: "[\"Which of the three weeks was hardest for you, and why? That answer reveals where your resistance actually lives - in the physical mechanics, the initiation, or the continuation.\",\"What is one specific moment from these three weeks you will remember - a conversation, an interaction, a small win that surprised you?\",\"Who is one person you spoke with during this goal that you would never have spoken to before starting it?\",\"What changed about how you see social situations - not what you do differently, but how you think about them? What shifted in the way you perceive the risk and reward of speaking up?\"]"
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_binge_eat_year_overkill",
                column: "ProjectionDescription",
                value: "Frequent binges sustained. Real risk to metabolic health, mental health, and quality of life - please consider professional support."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_break_things_in_anger_year_overkill",
                column: "ProjectionDescription",
                value: "Frequent outbursts have become routine. Serious damage to relationships, possessions, and self-image - please consider professional support."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_cook_at_home_year_overkill",
                column: "ProjectionDescription",
                value: "Cooking nearly every meal sustained. You've mastered your kitchen - make sure social eating and convenience still have a place."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_alcohol_year_overkill",
                column: "ProjectionDescription",
                value: "Frequent heavy drinking sustained. Serious risk of dependence and lasting health damage - please consider professional support."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_water_month_overkill",
                column: "ProjectionDescription",
                value: "Excessive intake. Can dilute electrolytes - more isn't always better."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_embrace_boredom_month_weak",
                column: "ProjectionDescription",
                value: "A few scattered sessions. Your brain barely registers the change - boredom tolerance needs consistency to build."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gamble_year_overkill",
                column: "ProjectionDescription",
                value: "Frequent gambling sustained. Severe financial and personal consequences - please consider professional support for problem gambling."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_month_overkill",
                column: "ProjectionDescription",
                value: "Intense practice. Solid dedication - watch for tension-related strain in your hands."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_year_overkill",
                column: "ProjectionDescription",
                value: "Intense practice sustained - semi-serious musician territory. Make sure practice stays fun."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_play_games_excessively_year_overkill",
                column: "ProjectionDescription",
                value: "Compulsive gaming sustained. Serious life consequences - career, relationships, and health are paying the price."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_five_years_ideal",
                column: "ProjectionDescription",
                value: "Consistent practice combined with real projects - you're an experienced developer."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_month_overkill",
                column: "ProjectionDescription",
                value: "Intense practice. Solid commitment - but make sure you're building things, not just grinding exercises."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_year_overkill",
                column: "ProjectionDescription",
                value: "Intense practice sustained. Substantial progress - you've either pivoted careers or built serious side projects."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_six_months_overkill",
                column: "ProjectionDescription",
                value: "Constant avoidance sustained. Real consequences - career, relationships, and self-trust - are accumulating."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_year_overkill",
                column: "ProjectionDescription",
                value: "Constant avoidance has become identity. Significant lost ground - consider what's underneath the avoidance."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_read_a_book_five_years_overkill",
                column: "ProjectionDescription",
                value: "Heavy reading sustained. Impressive volume - make sure breadth matches depth."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_month_overkill",
                column: "ProjectionDescription",
                value: "Intense effort - essentially a part-time job on top of your full-time one. Watch for burnout."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_year_overkill",
                column: "ProjectionDescription",
                value: "Full-throttle effort sustained - a serious commitment. Make sure your health and relationships aren't paying the price."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_five_years_overkill",
                column: "ProjectionDescription",
                value: "Heavy smoking sustained over the long haul. Severe, likely irreversible damage - please consider quitting support urgently."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_year_overkill",
                column: "ProjectionDescription",
                value: "Heavy smoking sustained. Severe long-term health consequences - please consider quitting support."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_vape_year_overkill",
                column: "ProjectionDescription",
                value: "Heavy vaping sustained. Strong nicotine dependence and elevated respiratory risk - please consider quitting."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_watch_pornography_year_overkill",
                column: "ProjectionDescription",
                value: "Compulsive use has become identity. Profound impact on relationships, mental health, and sense of self - please consider professional support."
            );

            migrationBuilder.UpdateData(
                table: "PremadeDungeons",
                keyColumn: "Id",
                keyValue: "pd_unmute_wall",
                column: "Description",
                value: "The gap between seeing an opportunity and acting on it - the place where a thousand potential conversations went to die. Every time you saw someone worth talking to and hesitated past three seconds, the wall grew higher. This week you have been putting cracks in it. Time to break through."
            );

            migrationBuilder.UpdateData(
                table: "PremadeGoals",
                keyColumn: "Id",
                keyValue: "pg_unmute_w1",
                column: "Description",
                value: "Before you can start conversations with strangers, you need to stop whispering when you order coffee. This week is voice, eye contact, and physical presence - the foundation that most people skip. By the end of the week you will notice how much of your social hesitation was actually just being quiet enough to be missed."
            );

            migrationBuilder.UpdateData(
                table: "PremadeGoals",
                keyColumn: "Id",
                keyValue: "pg_unmute_w1d5",
                column: "Description",
                value: "Your first stranger interactions. Just greetings - not conversations. Five hellos and one real exchange with a service worker."
            );

            migrationBuilder.UpdateData(
                table: "PremadeGoals",
                keyColumn: "Id",
                keyValue: "pg_unmute_w1d6",
                column: "Description",
                value: "Combine everything from this week into one day. Volume, eye contact, pace, posture, and greeting strangers - all at once."
            );

            migrationBuilder.UpdateData(
                table: "PremadeGoals",
                keyColumn: "Id",
                keyValue: "pg_unmute_w2d1",
                column: "Description",
                value: "Your first stranger initiations. Ask three people a simple question. The ask is the rep - the answer is irrelevant."
            );

            migrationBuilder.UpdateData(
                table: "PremadeGoals",
                keyColumn: "Id",
                keyValue: "pg_unmute_w3",
                column: "Description",
                value: "Starting a conversation is one skill. Playing the long game - keeping it alive past the first exchange - is another. This week you build the continuation muscle. Follow-up questions that are not forced, short stories that make you interesting, graceful exits that leave a good impression. By the end you will have had real conversations with strangers that went somewhere."
            );

            migrationBuilder.UpdateData(
                table: "PremadeInfocards",
                keyColumn: "Id",
                keyValue: "ic_unmute_w1_voice",
                column: "Content",
                value: "Most people who think they are shy are not actually shy. They are quiet. They speak 20 percent softer than the room requires, rush their sentences so they finish sooner, and break eye contact before a greeting is complete. Other people read these signals as uncertainty and respond accordingly, which reinforces the pattern. It becomes a loop that feels like a personality trait but is actually a set of mechanical habits.\n\nResearch in social psychology has consistently shown that paralinguistic cues - voice volume, speaking pace, and tonal variation - account for a large portion of how others judge confidence and competence. A 1979 study by Apple, Streeter, and Krauss found that faster speech and lower volume were associated with perceptions of passivity and lower social status, independent of what was actually being said. Your words matter less than how you deliver them.\n\nThe good news is that voice and presence are mechanical skills. You can change them in days, not years. Speaking at the right volume, holding eye contact through a full greeting, and not rushing your words shifts how you come across before you have said anything interesting. This week is not about what you say. It is about how you deliver the things you are already saying."
            );

            migrationBuilder.UpdateData(
                table: "PremadeInfocards",
                keyColumn: "Id",
                keyValue: "ic_unmute_w1d3_pace",
                column: "Content",
                value: "When people feel socially uncertain, they speed up. They rush through sentences to get to the end faster, trail off mid-thought, and fill pauses with filler words. The instinct is to minimize the time they are exposed to potential judgment. But listeners read speed as anxiety and slowness as composure.\n\nResearch on speech rate and persuasion shows that moderate pacing - not slow, but deliberate - is consistently rated as more confident and credible. The key is not speaking like a movie villain. It is finishing your sentences without rushing, pausing briefly before answering questions, and not trailing off because you assumed the other person lost interest halfway through.\n\nThere is a simple test. Record yourself speaking at your normal pace, then 20 percent slower. Almost everyone finds that the slower version sounds more assured while feeling almost identical to produce. The gap between how rushed speech feels internally and how it sounds externally is larger than most people expect. Today you close that gap."
            );

            migrationBuilder.UpdateData(
                table: "PremadeInfocards",
                keyColumn: "Id",
                keyValue: "ic_unmute_w2_approach",
                column: "Content",
                value: "Nobody is actually afraid of asking someone for the time. What people fear is the moment before they speak - the gap between deciding to do something social and doing it. That gap fills with reasons not to. They look busy. It would be weird. What if they do not respond. Every second of hesitation makes the action feel larger than it actually is.\n\nPsychologist Peter Gollwitzer's research on implementation intentions explains why. When you form a specific if-then plan - if I see someone reading a book I like, then I will say something about it - you bypass the deliberation phase. The decision is already made. Without that pre-commitment, your brain runs a cost-benefit analysis in real time, and the costs always look larger than they are because the social risk feels immediate while the reward feels uncertain.\n\nExperienced socially confident people describe a similar pattern as a three-second window. When you notice a social opportunity, you have about three seconds before your brain generates enough objections to stop you. Act inside that window and the action feels normal. Hesitate and it grows into a wall. This week trains that window. Each daily challenge is designed so the action itself is trivial. The only hard part is not thinking yourself out of it."
            );

            migrationBuilder.UpdateData(
                table: "PremadeInfocards",
                keyColumn: "Id",
                keyValue: "ic_unmute_w2d4_listening",
                column: "Content",
                value: "Most people in conversations are not listening. They are waiting for their turn to speak. While the other person talks, they are assembling their response, scanning for a transition to their own story, or simply enduring the silence between their own contributions. Research on conversational dynamics confirms this - the average person starts formulating their response within the first few seconds of the other person speaking.\n\nThe problem is that people can tell. When someone is genuinely listening versus politely waiting, the difference shows in their follow-up. A person who was waiting responds with something tangentially related or pivots to their own experience. A person who was listening asks about what was actually said. The second person is far rarer and far more valued socially.\n\nActive listening is not a personality trait. It is an attentional skill that improves with practice. The simplest version: when someone finishes a thought, ask one question about what they just said before introducing anything of your own. This single behavior produces better conversations than any amount of wit, charm, or interesting stories. It also happens to be the skill you will practice today."
            );

            migrationBuilder.UpdateData(
                table: "PremadeInfocards",
                keyColumn: "Id",
                keyValue: "ic_unmute_w3_followup",
                column: "Content",
                value: "Most conversations die at the second exchange. Someone shares something, the other person responds with their own version, and then there is a pause and it is over. Almost nobody asks a real follow-up question - and the people who do stand out immediately. Research by Karen Huang and colleagues at Harvard Business School found that people who ask follow-up questions are perceived as significantly more likeable, more attentive, and more worth talking to.\n\nThe mechanics are simple. When someone tells you something, instead of matching with your own version - 'oh yeah, I did that too' - ask one more thing about theirs. How did you get into that. What is the best part. How long have you been doing it. The question costs nothing and produces far more conversation than a matched response would. It also signals something rare: that you are genuinely interested in the other person, not just waiting for your turn to talk.\n\nThis week you train the follow-up question alongside a few other continuation skills - how to share something about yourself without hijacking the conversation, how to tell a short story, and how to end a conversation gracefully instead of letting it trail into awkward silence. Small skills with outsized effects on how people experience talking to you."
            );

            migrationBuilder.UpdateData(
                table: "PremadeInfocards",
                keyColumn: "Id",
                keyValue: "ic_unmute_w3d2_disclosure",
                column: "Content",
                value: "Psychologist Sidney Jourard's research on self-disclosure established one of the most consistent findings in social psychology: disclosure begets disclosure. When you share something genuine about yourself, the other person almost always reciprocates at a similar depth. This creates a feedback loop that naturally deepens a conversation without either person forcing it.\n\nThe key is calibration. Too little sharing keeps conversations at the surface level - you become a good interviewer but remain a stranger. Too much too fast creates discomfort. The sweet spot is one or two sentences of real personal information matched to the context. At a bookstore you might mention a book that changed how you think about something. In a work conversation you might share what you are actually working toward, not just what you are doing.\n\nCollins and Miller's 1994 meta-analysis found that people who disclose are liked more, people disclose more to those they like, and people like others more after disclosing to them. It is a triple-reinforcing loop. The difficult part for many people is overriding the instinct to deflect or minimize when given an opening to share. Today you practice resisting that instinct."
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d1_t3",
                column: "Name",
                value: "Log one word for how speaking louder felt - awkward, fine, surprising, whatever is honest"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d2_t1",
                column: "Description",
                value: "Not staring - just not breaking early. A greeting takes about three seconds. Hold eye contact for the full three. This is the duration research identifies as optimal for signaling engagement without discomfort."
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d2_t2",
                column: "Name",
                value: "Make eye contact through your next full transaction - ordering, paying, saying thanks"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d2_t3",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "Just observe without trying to change it yet. Awareness of a pattern is the first step. Log what you notice - most people have a consistent avoidance direction they have never identified.",
                    "Notice your default gaze pattern - do you look down, to the side, or at your phone when someone talks to you",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d3_t2",
                column: "Name",
                value: "In your next real conversation, finish your sentences - do not trail off or let them die early"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d3_t4",
                column: "Name",
                value: "Log one conversation where you used a slower pace - did you feel more or less confident in it"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d4_t1",
                column: "Name",
                value: "Check your posture right now - shoulders back, chest open, head level"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d4_t2",
                column: "Description",
                value: "Not stiff, not military - just not slumped. Head up, phone in pocket. Research by Nair et al. at the University of Auckland found that upright posture during challenging situations led to higher self-esteem and better mood compared to slouched posture."
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d4_t3",
                column: "Description",
                value: "Confident people take up space without thinking about it. People who have been withdrawing socially tend to physically compress themselves. One conversation with deliberate posture - notice the difference."
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d4_t4",
                column: "Description",
                value: "Doorway chest stretches, shoulder rolls, thoracic extensions - anything that opens up the front of your body. The posture problem is partly a muscle tightness problem. Five minutes makes a noticeable difference."
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d5_t1",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "Five total across the day. Neighbors, people in your building, people on a walk. The greeting itself is the rep - whether they respond is irrelevant. You are training the initiation muscle, not the outcome.",
                    "Say hi, nod, or greet five strangers today - neighbors, people you pass, anyone",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d5_t2",
                column: "Name",
                value: "Make eye contact with a cashier or service worker and say something real - not just a mumbled thanks"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d5_t3",
                column: "Description",
                value: "A store, a park, a busy street. Notice what you see when you are not staring at a screen. This is presence practice - you cannot connect with the world you are not looking at."
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d5_t4",
                column: "Name",
                value: "Log how many of those five strangers responded - smiled, nodded, said hi back"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d6_t1",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "With anyone - a friend, coworker, family member, anyone you interact with. Notice how different you come across when all four elements are active at once. The stack is more than the sum of its parts.",
                    "Have one full conversation today using everything from the week - proper volume, eye contact, unrushed pace, good posture",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d6_t2",
                column: "Name",
                value: "Greet five more strangers today - same as yesterday, keep the rep count up"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d6_t3",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "Work meeting, friend group, family dinner, any multi-person context. Not to say anything profound - just to add your voice to the room. One contribution. That is the rep.",
                    "In a group setting today, speak up at least once - contribute rather than sit silent",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d6_t4",
                column: "Description",
                value: "Volume, eye contact, pace, or posture - rank them. The one that still feels forced is your highest-return practice target going forward. You will carry it into Week 2."
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d7_t1",
                column: "Name",
                value: "Reread your Day 1 volume note - does the louder volume still feel loud, or has it become your new normal"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d7_t3",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "Not a mission statement. A real reason. This is the anchor you will come back to at the end of Week 3. Your soldiers are ready for their first dungeon - the habits you have been tracking are about to fight for you.",
                    "Write one sentence about why you are doing this goal - something honest you can reread on the last day",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d1_t1",
                column: "Description",
                value: "Even if you do not need the answer. The point is the asking. A coffee shop, a grocery store, a sidewalk - anywhere with humans. Three asks, spaced through the day."
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d1_t2",
                column: "Name",
                value: "Use the three-second rule - when you see someone to ask, count to three and act before the count finishes"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d1_t4",
                column: "Name",
                value: "Keep your Week 1 skills active - proper volume, eye contact, measured pace in every interaction today"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d2_t1",
                column: "Name",
                value: "Give one compliment to a stranger about something specific they chose - a jacket, a book, a bag, their dog"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d2_t2",
                column: "Name",
                value: "Make the compliment specific enough to invite a response - where did you get that, how long have you had that"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d2_t3",
                column: "Name",
                value: "Ask two more strangers for the time, directions, or a recommendation - keep yesterday's rep volume going"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d2_t4",
                column: "Description",
                value: "Most people freeze after the compliment lands. If you froze, note it - that is the gap Week 3 will address. If you kept going, note what you said. Both are useful data."
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d3_t1",
                column: "Name",
                value: "Ask one stranger a question that goes beyond logistics - what is good here, have you read that, what breed is your dog"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d3_t2",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "Stacking reps from previous days ensures each skill stays active as new ones are added. One compliment, one real question - that is today's social output.",
                    "Give one compliment to a stranger - same as yesterday, keep the rep going",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d3_t3",
                column: "Name",
                value: "Do one ask-for-something rep from Day 1 - time, directions, or a recommendation from a stranger"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d4_t1",
                column: "Name",
                value: "Start one conversation with a stranger that lasts longer than a single exchange - ask, listen, follow up"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d4_t2",
                column: "Name",
                value: "In a group setting today, speak up at least twice - not once, twice"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d4_t4",
                column: "Name",
                value: "Log one thing you learned from today's conversation - did you actually listen or were you planning your next line"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d5_t1",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "Most people swallow disagreements to avoid social friction. You are training the opposite muscle. A curious disagreement - 'I actually see it differently' - usually produces a more interesting conversation than silent agreement.",
                    "Disagree out loud with something someone says today - politely, curiously, but visibly",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d5_t2",
                column: "Name",
                value: "Do one stranger conversation rep - ask, listen, follow up, same as yesterday"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d5_t3",
                column: "Name",
                value: "Tell a short story in a conversation today - something that happened to you, something you saw, something from your week"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d5_t4",
                column: "Name",
                value: "Log how the disagreement landed - did it create tension or a more interesting conversation"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d6_t1",
                column: "Name",
                value: "Hit a count of 10 interactions with strangers today - greetings, questions, compliments, brief exchanges, any combination"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d6_t2",
                column: "Name",
                value: "Make at least one of today's interactions go past the minimum - a real brief conversation, not just a greeting"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d6_t3",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "The places where you default to silence are exactly the places where initiating has the highest return. These are your regular environments - connections here can become recurring.",
                    "Initiate at least one interaction in a place where you would normally stay silent - your gym, a waiting room, an elevator",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d7_t1",
                column: "Name",
                value: "Estimate your total stranger initiations across this week - asks, compliments, questions, exchanges combined"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d7_t2",
                column: "Name",
                value: "Note the best conversation you had with a stranger this week - what made it work"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d7_t3",
                column: "Description",
                value: "That moment where the greeting landed and then you had nothing - that is the skill gap you are about to close. Week 3 is about keeping conversations alive past the first exchange. Your three soldiers are ready for the next dungeon."
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d1_t2",
                column: "Name",
                value: "Start one conversation with a stranger and ask at least two follow-ups - three exchanges minimum"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d1_t3",
                column: "Name",
                value: "Notice whether anyone asks you follow-up questions today - log whether it happens or not"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d2_t1",
                column: "Name",
                value: "In one conversation today, share something about yourself that was not asked for - something you are working on, thinking about, or experienced recently"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d2_t2",
                column: "Name",
                value: "Do one stranger initiation rep - ask, compliment, or question, your choice"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d2_t3",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "Follow-up questions plus unprompted sharing creates the balance of a real conversation - you are both learning about each other, not just taking turns performing.",
                    "Ask at least one follow-up question in a conversation today - keep yesterday's skill active",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d2_t4",
                column: "Name",
                value: "Notice your instinct to deflect or minimize when someone asks about you - resist it once today"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d3_t1",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "Longer than one sentence, shorter than five minutes. The skill is not length. It is making someone else feel something - surprise, amusement, recognition. Pick a real moment and share it.",
                    "Tell a short story in a conversation today - something that happened to you, something you saw, or something funny",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d3_t3",
                column: "Name",
                value: "In a group conversation today, contribute at least three times - do not fade into the background"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d3_t4",
                column: "Name",
                value: "Log whether the story landed - what made it work or not work"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d4_t1",
                column: "Name",
                value: "Have one conversation today that goes past small talk - what someone is actually working on, excited about, or thinking through"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d4_t2",
                column: "Name",
                value: "Ask someone a question today that you are genuinely curious about the answer to - not performed curiosity, real curiosity"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d4_t4",
                column: "Name",
                value: "Log the difference between your small-talk conversations and your deeper one today - how did the energy change"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d5_t1",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "Something like 'I have to head out - really good talking to you' or 'I should get back to it, but I enjoyed this.' Direct, warm, not apologetic. Clean endings leave better impressions than conversations that trail off into mutual discomfort.",
                    "End at least one conversation today deliberately - a clean exit, not an awkward fade-out",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d5_t2",
                column: "Name",
                value: "In a group setting, join a conversation you are not already in - walk up, listen for 10 seconds, add something relevant"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d6_t1",
                column: "Name",
                value: "Have one complete conversation with a stranger - initiation, follow-ups, self-disclosure, a clean ending"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d6_t3",
                column: "Name",
                value: "Think about the person in your life who you enjoy talking to most - what do they do that makes conversations feel good"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d7_t1",
                column: "Name",
                value: "Go somewhere public today and have at least two real conversations with strangers - full conversations, not just transactions"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d7_t3",
                column: "Name",
                value: "Note the single biggest shift from three weeks ago - volume, eye contact, initiation, continuation, or something else entirely"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d7_t4",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "Not all of it. The one practice that produced the most return. Weekly stranger conversations, daily follow-up questions, deliberate eye contact - whatever moved the needle most. Write it down. Your final dungeon is ready.",
                    "Commit to one ongoing practice from this goal that you will keep doing after it ends - just one, the single most valuable rep",
                }
            );
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.UpdateData(
                table: "GuidedJournalQuestionSets",
                keyColumn: "Id",
                keyValue: "qs_unmute_w1_voice",
                column: "Questions",
                value: "[\"Which of this week\\u0027s skills \\u2014 volume, eye contact, pace, or posture \\u2014 produced the biggest shift in how you felt during conversations? What made that one stand out?\",\"When you greeted strangers, what surprised you about how people responded? Did the reality match what you expected?\",\"What is one social habit you had before this week that you now recognize was avoidance disguised as preference \\u2014 like wearing headphones everywhere or choosing self-checkout?\"]"
            );

            migrationBuilder.UpdateData(
                table: "GuidedJournalQuestionSets",
                keyColumn: "Id",
                keyValue: "qs_unmute_w2_initiation",
                column: "Questions",
                value: "[\"What was the single hardest initiation you made this week, and what made it feel harder than the others?\",\"How did your prediction of how interactions would go compare to how they actually went? What does that gap tell you about how your brain estimates social risk?\",\"Think about the three-second window \\u2014 acting before your brain generates objections. Did that get easier with practice, or does it still require conscious effort?\",\"Who is one person you spoke to this week that you would never have spoken to before starting this goal?\"]"
            );

            migrationBuilder.UpdateData(
                table: "GuidedJournalQuestionSets",
                keyColumn: "Id",
                keyValue: "qs_unmute_w3_reflection",
                column: "Questions",
                value: "[\"Which of the three weeks was hardest for you, and why? That answer reveals where your resistance actually lives \\u2014 in the physical mechanics, the initiation, or the continuation.\",\"What is one specific moment from these three weeks you will remember \\u2014 a conversation, an interaction, a small win that surprised you?\",\"Who is one person you spoke with during this goal that you would never have spoken to before starting it?\",\"What changed about how you see social situations \\u2014 not what you do differently, but how you think about them? What shifted in the way you perceive the risk and reward of speaking up?\"]"
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_binge_eat_year_overkill",
                column: "ProjectionDescription",
                value: "Frequent binges sustained. Real risk to metabolic health, mental health, and quality of life - please consider professional support."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_break_things_in_anger_year_overkill",
                column: "ProjectionDescription",
                value: "Frequent outbursts have become routine. Serious damage to relationships, possessions, and self-image - please consider professional support."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_cook_at_home_year_overkill",
                column: "ProjectionDescription",
                value: "Cooking nearly every meal sustained. You've mastered your kitchen - make sure social eating and convenience still have a place."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_alcohol_year_overkill",
                column: "ProjectionDescription",
                value: "Frequent heavy drinking sustained. Serious risk of dependence and lasting health damage - please consider professional support."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_water_month_overkill",
                column: "ProjectionDescription",
                value: "Excessive intake. Can dilute electrolytes - more isn't always better."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_embrace_boredom_month_weak",
                column: "ProjectionDescription",
                value: "A few scattered sessions. Your brain barely registers the change - boredom tolerance needs consistency to build."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gamble_year_overkill",
                column: "ProjectionDescription",
                value: "Frequent gambling sustained. Severe financial and personal consequences - please consider professional support for problem gambling."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_month_overkill",
                column: "ProjectionDescription",
                value: "Intense practice. Solid dedication - watch for tension-related strain in your hands."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_year_overkill",
                column: "ProjectionDescription",
                value: "Intense practice sustained - semi-serious musician territory. Make sure practice stays fun."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_play_games_excessively_year_overkill",
                column: "ProjectionDescription",
                value: "Compulsive gaming sustained. Serious life consequences - career, relationships, and health are paying the price."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_five_years_ideal",
                column: "ProjectionDescription",
                value: "Consistent practice combined with real projects - you're an experienced developer."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_month_overkill",
                column: "ProjectionDescription",
                value: "Intense practice. Solid commitment - but make sure you're building things, not just grinding exercises."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_year_overkill",
                column: "ProjectionDescription",
                value: "Intense practice sustained. Substantial progress - you've either pivoted careers or built serious side projects."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_six_months_overkill",
                column: "ProjectionDescription",
                value: "Constant avoidance sustained. Real consequences - career, relationships, and self-trust - are accumulating."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_year_overkill",
                column: "ProjectionDescription",
                value: "Constant avoidance has become identity. Significant lost ground - consider what's underneath the avoidance."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_read_a_book_five_years_overkill",
                column: "ProjectionDescription",
                value: "Heavy reading sustained. Impressive volume - make sure breadth matches depth."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_month_overkill",
                column: "ProjectionDescription",
                value: "Intense effort - essentially a part-time job on top of your full-time one. Watch for burnout."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_year_overkill",
                column: "ProjectionDescription",
                value: "Full-throttle effort sustained - a serious commitment. Make sure your health and relationships aren't paying the price."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_five_years_overkill",
                column: "ProjectionDescription",
                value: "Heavy smoking sustained over the long haul. Severe, likely irreversible damage - please consider quitting support urgently."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_year_overkill",
                column: "ProjectionDescription",
                value: "Heavy smoking sustained. Severe long-term health consequences - please consider quitting support."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_vape_year_overkill",
                column: "ProjectionDescription",
                value: "Heavy vaping sustained. Strong nicotine dependence and elevated respiratory risk - please consider quitting."
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_watch_pornography_year_overkill",
                column: "ProjectionDescription",
                value: "Compulsive use has become identity. Profound impact on relationships, mental health, and sense of self - please consider professional support."
            );

            migrationBuilder.UpdateData(
                table: "PremadeDungeons",
                keyColumn: "Id",
                keyValue: "pd_unmute_wall",
                column: "Description",
                value: "The gap between seeing an opportunity and acting on it - the place where a thousand potential conversations went to die. Every time you saw someone worth talking to and hesitated past three seconds, the wall grew higher. This week you have been putting cracks in it. Time to break through."
            );

            migrationBuilder.UpdateData(
                table: "PremadeGoals",
                keyColumn: "Id",
                keyValue: "pg_unmute_w1",
                column: "Description",
                value: "Before you can start conversations with strangers, you need to stop whispering when you order coffee. This week is voice, eye contact, and physical presence - the foundation that most people skip. By the end of the week you will notice how much of your social hesitation was actually just being quiet enough to be missed."
            );

            migrationBuilder.UpdateData(
                table: "PremadeGoals",
                keyColumn: "Id",
                keyValue: "pg_unmute_w1d5",
                column: "Description",
                value: "Your first stranger interactions. Just greetings - not conversations. Five hellos and one real exchange with a service worker."
            );

            migrationBuilder.UpdateData(
                table: "PremadeGoals",
                keyColumn: "Id",
                keyValue: "pg_unmute_w1d6",
                column: "Description",
                value: "Combine everything from this week into one day. Volume, eye contact, pace, posture, and greeting strangers - all at once."
            );

            migrationBuilder.UpdateData(
                table: "PremadeGoals",
                keyColumn: "Id",
                keyValue: "pg_unmute_w2d1",
                column: "Description",
                value: "Your first stranger initiations. Ask three people a simple question. The ask is the rep - the answer is irrelevant."
            );

            migrationBuilder.UpdateData(
                table: "PremadeGoals",
                keyColumn: "Id",
                keyValue: "pg_unmute_w3",
                column: "Description",
                value: "Starting a conversation is one skill. Playing the long game - keeping it alive past the first exchange - is another. This week you build the continuation muscle. Follow-up questions that are not forced, short stories that make you interesting, graceful exits that leave a good impression. By the end you will have had real conversations with strangers that went somewhere."
            );

            migrationBuilder.UpdateData(
                table: "PremadeInfocards",
                keyColumn: "Id",
                keyValue: "ic_unmute_w1_voice",
                column: "Content",
                value: "Most people who think they are shy are not actually shy. They are quiet. They speak 20 percent softer than the room requires, rush their sentences so they finish sooner, and break eye contact before a greeting is complete. Other people read these signals as uncertainty and respond accordingly, which reinforces the pattern. It becomes a loop that feels like a personality trait but is actually a set of mechanical habits.\n\nResearch in social psychology has consistently shown that paralinguistic cues - voice volume, speaking pace, and tonal variation - account for a large portion of how others judge confidence and competence. A 1979 study by Apple, Streeter, and Krauss found that faster speech and lower volume were associated with perceptions of passivity and lower social status, independent of what was actually being said. Your words matter less than how you deliver them.\n\nThe good news is that voice and presence are mechanical skills. You can change them in days, not years. Speaking at the right volume, holding eye contact through a full greeting, and not rushing your words shifts how you come across before you have said anything interesting. This week is not about what you say. It is about how you deliver the things you are already saying."
            );

            migrationBuilder.UpdateData(
                table: "PremadeInfocards",
                keyColumn: "Id",
                keyValue: "ic_unmute_w1d3_pace",
                column: "Content",
                value: "When people feel socially uncertain, they speed up. They rush through sentences to get to the end faster, trail off mid-thought, and fill pauses with filler words. The instinct is to minimize the time they are exposed to potential judgment. But listeners read speed as anxiety and slowness as composure.\n\nResearch on speech rate and persuasion shows that moderate pacing - not slow, but deliberate - is consistently rated as more confident and credible. The key is not speaking like a movie villain. It is finishing your sentences without rushing, pausing briefly before answering questions, and not trailing off because you assumed the other person lost interest halfway through.\n\nThere is a simple test. Record yourself speaking at your normal pace, then 20 percent slower. Almost everyone finds that the slower version sounds more assured while feeling almost identical to produce. The gap between how rushed speech feels internally and how it sounds externally is larger than most people expect. Today you close that gap."
            );

            migrationBuilder.UpdateData(
                table: "PremadeInfocards",
                keyColumn: "Id",
                keyValue: "ic_unmute_w2_approach",
                column: "Content",
                value: "Nobody is actually afraid of asking someone for the time. What people fear is the moment before they speak - the gap between deciding to do something social and doing it. That gap fills with reasons not to. They look busy. It would be weird. What if they do not respond. Every second of hesitation makes the action feel larger than it actually is.\n\nPsychologist Peter Gollwitzer's research on implementation intentions explains why. When you form a specific if-then plan - if I see someone reading a book I like, then I will say something about it - you bypass the deliberation phase. The decision is already made. Without that pre-commitment, your brain runs a cost-benefit analysis in real time, and the costs always look larger than they are because the social risk feels immediate while the reward feels uncertain.\n\nExperienced socially confident people describe a similar pattern as a three-second window. When you notice a social opportunity, you have about three seconds before your brain generates enough objections to stop you. Act inside that window and the action feels normal. Hesitate and it grows into a wall. This week trains that window. Each daily challenge is designed so the action itself is trivial. The only hard part is not thinking yourself out of it."
            );

            migrationBuilder.UpdateData(
                table: "PremadeInfocards",
                keyColumn: "Id",
                keyValue: "ic_unmute_w2d4_listening",
                column: "Content",
                value: "Most people in conversations are not listening. They are waiting for their turn to speak. While the other person talks, they are assembling their response, scanning for a transition to their own story, or simply enduring the silence between their own contributions. Research on conversational dynamics confirms this - the average person starts formulating their response within the first few seconds of the other person speaking.\n\nThe problem is that people can tell. When someone is genuinely listening versus politely waiting, the difference shows in their follow-up. A person who was waiting responds with something tangentially related or pivots to their own experience. A person who was listening asks about what was actually said. The second person is far rarer and far more valued socially.\n\nActive listening is not a personality trait. It is an attentional skill that improves with practice. The simplest version: when someone finishes a thought, ask one question about what they just said before introducing anything of your own. This single behavior produces better conversations than any amount of wit, charm, or interesting stories. It also happens to be the skill you will practice today."
            );

            migrationBuilder.UpdateData(
                table: "PremadeInfocards",
                keyColumn: "Id",
                keyValue: "ic_unmute_w3_followup",
                column: "Content",
                value: "Most conversations die at the second exchange. Someone shares something, the other person responds with their own version, and then there is a pause and it is over. Almost nobody asks a real follow-up question - and the people who do stand out immediately. Research by Karen Huang and colleagues at Harvard Business School found that people who ask follow-up questions are perceived as significantly more likeable, more attentive, and more worth talking to.\n\nThe mechanics are simple. When someone tells you something, instead of matching with your own version - 'oh yeah, I did that too' - ask one more thing about theirs. How did you get into that. What is the best part. How long have you been doing it. The question costs nothing and produces far more conversation than a matched response would. It also signals something rare: that you are genuinely interested in the other person, not just waiting for your turn to talk.\n\nThis week you train the follow-up question alongside a few other continuation skills - how to share something about yourself without hijacking the conversation, how to tell a short story, and how to end a conversation gracefully instead of letting it trail into awkward silence. Small skills with outsized effects on how people experience talking to you."
            );

            migrationBuilder.UpdateData(
                table: "PremadeInfocards",
                keyColumn: "Id",
                keyValue: "ic_unmute_w3d2_disclosure",
                column: "Content",
                value: "Psychologist Sidney Jourard's research on self-disclosure established one of the most consistent findings in social psychology: disclosure begets disclosure. When you share something genuine about yourself, the other person almost always reciprocates at a similar depth. This creates a feedback loop that naturally deepens a conversation without either person forcing it.\n\nThe key is calibration. Too little sharing keeps conversations at the surface level - you become a good interviewer but remain a stranger. Too much too fast creates discomfort. The sweet spot is one or two sentences of real personal information matched to the context. At a bookstore you might mention a book that changed how you think about something. In a work conversation you might share what you are actually working toward, not just what you are doing.\n\nCollins and Miller's 1994 meta-analysis found that people who disclose are liked more, people disclose more to those they like, and people like others more after disclosing to them. It is a triple-reinforcing loop. The difficult part for many people is overriding the instinct to deflect or minimize when given an opening to share. Today you practice resisting that instinct."
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d1_t3",
                column: "Name",
                value: "Log one word for how speaking louder felt - awkward, fine, surprising, whatever is honest"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d2_t1",
                column: "Description",
                value: "Not staring - just not breaking early. A greeting takes about three seconds. Hold eye contact for the full three. This is the duration research identifies as optimal for signaling engagement without discomfort."
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d2_t2",
                column: "Name",
                value: "Make eye contact through your next full transaction - ordering, paying, saying thanks"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d2_t3",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "Just observe without trying to change it yet. Awareness of a pattern is the first step. Log what you notice - most people have a consistent avoidance direction they have never identified.",
                    "Notice your default gaze pattern - do you look down, to the side, or at your phone when someone talks to you",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d3_t2",
                column: "Name",
                value: "In your next real conversation, finish your sentences - do not trail off or let them die early"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d3_t4",
                column: "Name",
                value: "Log one conversation where you used a slower pace - did you feel more or less confident in it"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d4_t1",
                column: "Name",
                value: "Check your posture right now - shoulders back, chest open, head level"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d4_t2",
                column: "Description",
                value: "Not stiff, not military - just not slumped. Head up, phone in pocket. Research by Nair et al. at the University of Auckland found that upright posture during challenging situations led to higher self-esteem and better mood compared to slouched posture."
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d4_t3",
                column: "Description",
                value: "Confident people take up space without thinking about it. People who have been withdrawing socially tend to physically compress themselves. One conversation with deliberate posture - notice the difference."
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d4_t4",
                column: "Description",
                value: "Doorway chest stretches, shoulder rolls, thoracic extensions - anything that opens up the front of your body. The posture problem is partly a muscle tightness problem. Five minutes makes a noticeable difference."
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d5_t1",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "Five total across the day. Neighbors, people in your building, people on a walk. The greeting itself is the rep - whether they respond is irrelevant. You are training the initiation muscle, not the outcome.",
                    "Say hi, nod, or greet five strangers today - neighbors, people you pass, anyone",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d5_t2",
                column: "Name",
                value: "Make eye contact with a cashier or service worker and say something real - not just a mumbled thanks"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d5_t3",
                column: "Description",
                value: "A store, a park, a busy street. Notice what you see when you are not staring at a screen. This is presence practice - you cannot connect with the world you are not looking at."
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d5_t4",
                column: "Name",
                value: "Log how many of those five strangers responded - smiled, nodded, said hi back"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d6_t1",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "With anyone - a friend, coworker, family member, anyone you interact with. Notice how different you come across when all four elements are active at once. The stack is more than the sum of its parts.",
                    "Have one full conversation today using everything from the week - proper volume, eye contact, unrushed pace, good posture",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d6_t2",
                column: "Name",
                value: "Greet five more strangers today - same as yesterday, keep the rep count up"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d6_t3",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "Work meeting, friend group, family dinner, any multi-person context. Not to say anything profound - just to add your voice to the room. One contribution. That is the rep.",
                    "In a group setting today, speak up at least once - contribute rather than sit silent",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d6_t4",
                column: "Description",
                value: "Volume, eye contact, pace, or posture - rank them. The one that still feels forced is your highest-return practice target going forward. You will carry it into Week 2."
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d7_t1",
                column: "Name",
                value: "Reread your Day 1 volume note - does the louder volume still feel loud, or has it become your new normal"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w1d7_t3",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "Not a mission statement. A real reason. This is the anchor you will come back to at the end of Week 3. Your soldiers are ready for their first dungeon - the habits you have been tracking are about to fight for you.",
                    "Write one sentence about why you are doing this goal - something honest you can reread on the last day",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d1_t1",
                column: "Description",
                value: "Even if you do not need the answer. The point is the asking. A coffee shop, a grocery store, a sidewalk - anywhere with humans. Three asks, spaced through the day."
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d1_t2",
                column: "Name",
                value: "Use the three-second rule - when you see someone to ask, count to three and act before the count finishes"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d1_t4",
                column: "Name",
                value: "Keep your Week 1 skills active - proper volume, eye contact, measured pace in every interaction today"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d2_t1",
                column: "Name",
                value: "Give one compliment to a stranger about something specific they chose - a jacket, a book, a bag, their dog"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d2_t2",
                column: "Name",
                value: "Make the compliment specific enough to invite a response - where did you get that, how long have you had that"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d2_t3",
                column: "Name",
                value: "Ask two more strangers for the time, directions, or a recommendation - keep yesterday's rep volume going"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d2_t4",
                column: "Description",
                value: "Most people freeze after the compliment lands. If you froze, note it - that is the gap Week 3 will address. If you kept going, note what you said. Both are useful data."
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d3_t1",
                column: "Name",
                value: "Ask one stranger a question that goes beyond logistics - what is good here, have you read that, what breed is your dog"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d3_t2",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "Stacking reps from previous days ensures each skill stays active as new ones are added. One compliment, one real question - that is today's social output.",
                    "Give one compliment to a stranger - same as yesterday, keep the rep going",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d3_t3",
                column: "Name",
                value: "Do one ask-for-something rep from Day 1 - time, directions, or a recommendation from a stranger"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d4_t1",
                column: "Name",
                value: "Start one conversation with a stranger that lasts longer than a single exchange - ask, listen, follow up"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d4_t2",
                column: "Name",
                value: "In a group setting today, speak up at least twice - not once, twice"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d4_t4",
                column: "Name",
                value: "Log one thing you learned from today's conversation - did you actually listen or were you planning your next line"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d5_t1",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "Most people swallow disagreements to avoid social friction. You are training the opposite muscle. A curious disagreement - 'I actually see it differently' - usually produces a more interesting conversation than silent agreement.",
                    "Disagree out loud with something someone says today - politely, curiously, but visibly",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d5_t2",
                column: "Name",
                value: "Do one stranger conversation rep - ask, listen, follow up, same as yesterday"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d5_t3",
                column: "Name",
                value: "Tell a short story in a conversation today - something that happened to you, something you saw, something from your week"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d5_t4",
                column: "Name",
                value: "Log how the disagreement landed - did it create tension or a more interesting conversation"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d6_t1",
                column: "Name",
                value: "Hit a count of 10 interactions with strangers today - greetings, questions, compliments, brief exchanges, any combination"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d6_t2",
                column: "Name",
                value: "Make at least one of today's interactions go past the minimum - a real brief conversation, not just a greeting"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d6_t3",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "The places where you default to silence are exactly the places where initiating has the highest return. These are your regular environments - connections here can become recurring.",
                    "Initiate at least one interaction in a place where you would normally stay silent - your gym, a waiting room, an elevator",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d7_t1",
                column: "Name",
                value: "Estimate your total stranger initiations across this week - asks, compliments, questions, exchanges combined"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d7_t2",
                column: "Name",
                value: "Note the best conversation you had with a stranger this week - what made it work"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w2d7_t3",
                column: "Description",
                value: "That moment where the greeting landed and then you had nothing - that is the skill gap you are about to close. Week 3 is about keeping conversations alive past the first exchange. Your three soldiers are ready for the next dungeon."
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d1_t2",
                column: "Name",
                value: "Start one conversation with a stranger and ask at least two follow-ups - three exchanges minimum"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d1_t3",
                column: "Name",
                value: "Notice whether anyone asks you follow-up questions today - log whether it happens or not"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d2_t1",
                column: "Name",
                value: "In one conversation today, share something about yourself that was not asked for - something you are working on, thinking about, or experienced recently"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d2_t2",
                column: "Name",
                value: "Do one stranger initiation rep - ask, compliment, or question, your choice"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d2_t3",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "Follow-up questions plus unprompted sharing creates the balance of a real conversation - you are both learning about each other, not just taking turns performing.",
                    "Ask at least one follow-up question in a conversation today - keep yesterday's skill active",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d2_t4",
                column: "Name",
                value: "Notice your instinct to deflect or minimize when someone asks about you - resist it once today"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d3_t1",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "Longer than one sentence, shorter than five minutes. The skill is not length. It is making someone else feel something - surprise, amusement, recognition. Pick a real moment and share it.",
                    "Tell a short story in a conversation today - something that happened to you, something you saw, or something funny",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d3_t3",
                column: "Name",
                value: "In a group conversation today, contribute at least three times - do not fade into the background"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d3_t4",
                column: "Name",
                value: "Log whether the story landed - what made it work or not work"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d4_t1",
                column: "Name",
                value: "Have one conversation today that goes past small talk - what someone is actually working on, excited about, or thinking through"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d4_t2",
                column: "Name",
                value: "Ask someone a question today that you are genuinely curious about the answer to - not performed curiosity, real curiosity"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d4_t4",
                column: "Name",
                value: "Log the difference between your small-talk conversations and your deeper one today - how did the energy change"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d5_t1",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "Something like 'I have to head out - really good talking to you' or 'I should get back to it, but I enjoyed this.' Direct, warm, not apologetic. Clean endings leave better impressions than conversations that trail off into mutual discomfort.",
                    "End at least one conversation today deliberately - a clean exit, not an awkward fade-out",
                }
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d5_t2",
                column: "Name",
                value: "In a group setting, join a conversation you are not already in - walk up, listen for 10 seconds, add something relevant"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d6_t1",
                column: "Name",
                value: "Have one complete conversation with a stranger - initiation, follow-ups, self-disclosure, a clean ending"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d6_t3",
                column: "Name",
                value: "Think about the person in your life who you enjoy talking to most - what do they do that makes conversations feel good"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d7_t1",
                column: "Name",
                value: "Go somewhere public today and have at least two real conversations with strangers - full conversations, not just transactions"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d7_t3",
                column: "Name",
                value: "Note the single biggest shift from three weeks ago - volume, eye contact, initiation, continuation, or something else entirely"
            );

            migrationBuilder.UpdateData(
                table: "PremadeTasks",
                keyColumn: "Id",
                keyValue: "pt_un_w3d7_t4",
                columns: new[] { "Description", "Name" },
                values: new object[]
                {
                    "Not all of it. The one practice that produced the most return. Weekly stranger conversations, daily follow-up questions, deliberate eye contact - whatever moved the needle most. Write it down. Your final dungeon is ready.",
                    "Commit to one ongoing practice from this goal that you will keep doing after it ends - just one, the single most valuable rep",
                }
            );
        }
    }
}
