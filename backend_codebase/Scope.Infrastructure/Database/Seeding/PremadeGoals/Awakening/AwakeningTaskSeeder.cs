using Microsoft.EntityFrameworkCore;
using Scope.Infrastructure.Entities.Goals;

namespace Scope.Infrastructure.Database.Seeding.PremadeGoals.Awakening;

public static class AwakeningTaskSeeder
{
    private static readonly DateTime Ts = DateTime.UnixEpoch;

    public static void SeedAwakeningTasks(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeTaskEntity>()
            .HasData(
                // ════════════════════════════════════════════════════
                // WEEK 1, DAY 1 - First Light
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d1_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Write a message to yourself 6 months from now",
                    Description =
                        "Describe the version of you that exists half a year from now. "
                        + "What does a normal day look like? What have you stopped doing "
                        + "and what have you started? Be specific - vague goals produce "
                        + "vague results. You will reread this on the last day of the "
                        + "goal. Use the journal in this app to keep everything in one "
                        + "place.",
                    PremadeGoalId = AwakeningIds.W1D1,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d1_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Write down three specific things about your daily life you want to change",
                    Description =
                        "Zoom in from the big picture. Not 'be healthier' but 'stop "
                        + "feeling exhausted by 3pm' or 'see my friends more than once "
                        + "a month.' The more concrete, the easier it is to act on.",
                    PremadeGoalId = AwakeningIds.W1D1,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d1_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Identify one concrete first step you can take this week toward the most important change",
                    Description =
                        "Not a plan to overhaul your life. One step. Something small "
                        + "and specific you could actually do in the next few days. This "
                        + "is your anchor for the next two weeks.",
                    PremadeGoalId = AwakeningIds.W1D1,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d1_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Do as many push-ups as you can in one set and log the number",
                    Description =
                        "Drop and go until you physically cannot do another one. If "
                        + "push-ups are not an option, substitute squats, planks, or any "
                        + "bodyweight exercise. Log the number - this is your baseline. "
                        + "You will retest on the last day.",
                    PremadeGoalId = AwakeningIds.W1D1,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d1_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Set a wake-up alarm for tomorrow at a time you can realistically hit",
                    Description =
                        "Not heroically early. A time you will actually get out of bed "
                        + "for. Consistency beats ambition. This is the first piece of "
                        + "structure you are putting in place.",
                    PremadeGoalId = AwakeningIds.W1D1,
                    SortOrder = 4,
                },
                // ════════════════════════════════════════════════════
                // WEEK 1, DAY 2 - Breaking Static
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d2_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Notice your current energy level - pick one word for it",
                    Description =
                        "Sharp, sluggish, wired, calm, tired - whatever is honest. "
                        + "This is the 'before' snapshot. You will check again after you "
                        + "move.",
                    PremadeGoalId = AwakeningIds.W1D2,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d2_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Do 15 minutes of any exercise - whatever sounds least terrible right now",
                    Description =
                        "Push-ups, a run, stretching, a bike ride, a sport, bodyweight "
                        + "circuits. The only rule is 15 minutes and your body moves. "
                        + "This is about finding what you enjoy, not optimizing a program.",
                    PremadeGoalId = AwakeningIds.W1D2,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d2_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Notice your energy level after exercising - compare it to your before word",
                    Description =
                        "Most people are genuinely surprised by how consistent this "
                        + "shift is. This before-and-after is your personal proof that "
                        + "movement changes how your brain works.",
                    PremadeGoalId = AwakeningIds.W1D2,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d2_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Set up one physical cue in your environment to make moving easier tomorrow",
                    Description =
                        "Put shoes by the door, a mat next to your bed, or workout "
                        + "clothes on a chair. Making the right action visible is more "
                        + "effective than relying on motivation to remember.",
                    PremadeGoalId = AwakeningIds.W1D2,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d2_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Log what type of movement you did and whether you would do it again",
                    Description =
                        "One line: what you did and thumbs up or thumbs down. Over the "
                        + "next two weeks you are building a list of movement you "
                        + "actually enjoy. That list is worth more than any fitness plan.",
                    PremadeGoalId = AwakeningIds.W1D2,
                    SortOrder = 4,
                },
                // ════════════════════════════════════════════════════
                // WEEK 1, DAY 3 - Signal and Noise
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d3_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Check your screen time report and note your daily average and top 3 apps",
                    Description =
                        "Every phone tracks this. Find the report and log the daily "
                        + "average plus which three apps take the most time. Just the "
                        + "raw numbers - data first, decisions later.",
                    PremadeGoalId = AwakeningIds.W1D3,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d3_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Calculate your annual screen time: daily average times 365, divided by 24",
                    Description =
                        "This puts the number in perspective. Four hours a day is 61 "
                        + "full days per year - two entire months. Seeing the annual "
                        + "number makes the daily number feel more real.",
                    PremadeGoalId = AwakeningIds.W1D3,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d3_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Move your biggest time-sink app off your home screen into a folder",
                    Description =
                        "Pick the app that gives you the least return for the time it "
                        + "takes. Move it - do not delete it. One second of added "
                        + "friction cuts mindless usage by 20 to 30 percent.",
                    PremadeGoalId = AwakeningIds.W1D3,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d3_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Do a 15-minute focus block - one task, phone in another room",
                    Description =
                        "Pick something that matters and work on it for 15 minutes "
                        + "with your phone out of reach. This is your focus baseline. "
                        + "Notice how it feels to work without background noise.",
                    PremadeGoalId = AwakeningIds.W1D3,
                    SortOrder = 4,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d3_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "List the distractions that pulled at your attention during the focus block",
                    Description =
                        "Phone urges, random thoughts, impulse to switch tabs. List "
                        + "them all. This is your distraction profile - you will use it "
                        + "later to design better focus sessions.",
                    PremadeGoalId = AwakeningIds.W1D3,
                    SortOrder = 5,
                },
                // ════════════════════════════════════════════════════
                // WEEK 1, DAY 4 - Open Channel
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d4_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Send a real message to someone you have not talked to in over a month",
                    Description =
                        "Not a meme or a reaction. Something like 'Hey, been a while, "
                        + "how are you doing?' takes 10 seconds and can reopen a "
                        + "connection that went quiet.",
                    PremadeGoalId = AwakeningIds.W1D4,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d4_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Have one conversation today that goes deeper than small talk",
                    Description =
                        "With anyone - a friend, coworker, family member. Ask what "
                        + "they are working on or what is on their mind. Go one level "
                        + "below the surface and notice how different it feels. Bonus: "
                        + "do something small for someone today without being asked - "
                        + "hold a door, buy a coffee, offer help.",
                    PremadeGoalId = AwakeningIds.W1D4,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d4_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Notice how today\u2019s interactions felt compared to a normal day",
                    Description =
                        "Did reaching out feel awkward, easy, rewarding? Did the deeper "
                        + "conversation change your energy? This tells you whether social "
                        + "investment is a high-return area for you.",
                    PremadeGoalId = AwakeningIds.W1D4,
                    SortOrder = 3,
                },
                // ════════════════════════════════════════════════════
                // WEEK 1, DAY 5 - Inner Compass
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d5_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Track your energy and mood at three points today - one word each, morning, midday, evening",
                    Description =
                        "Two words per checkpoint: one for energy (sharp, flat, crashed) "
                        + "and one for mood (calm, anxious, irritable, good). Six words "
                        + "across the whole day. This reveals patterns between what you "
                        + "do and how you feel.",
                    PremadeGoalId = AwakeningIds.W1D5,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d5_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Try a different type of exercise than Day 2 - 15 minutes",
                    Description =
                        "If you ran on Day 2, try bodyweight. If you did bodyweight, "
                        + "try stretching or a sport. You are sampling the menu to find "
                        + "what sticks.",
                    PremadeGoalId = AwakeningIds.W1D5,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d5_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Notice one emotion you felt strongly today and identify what triggered it",
                    Description =
                        "Not just 'I was stressed.' What specifically triggered it? A "
                        + "message, a thought, a situation, boredom? Connecting emotions "
                        + "to triggers is the first step to responding instead of "
                        + "reacting.",
                    PremadeGoalId = AwakeningIds.W1D5,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d5_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Set a bedtime alarm for 30 minutes before you want to be asleep tonight",
                    Description =
                        "When it goes off, start winding down - screens away, lights "
                        + "dim. Sleep is the single highest-impact variable for energy, "
                        + "focus, and mood. This one alarm is the easiest possible entry "
                        + "point.",
                    PremadeGoalId = AwakeningIds.W1D5,
                    SortOrder = 4,
                },
                // ════════════════════════════════════════════════════
                // WEEK 1, DAY 6 - Lock In
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d6_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Review your distraction list from Day 3 and identify the single biggest trigger",
                    Description =
                        "Look at what pulled your attention last time. Pick the one "
                        + "that hit hardest or most often. Decide on one specific thing "
                        + "you will do today to block it before your focus session.",
                    PremadeGoalId = AwakeningIds.W1D6,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d6_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Do a 20-minute focus block with your trigger countermeasure in place",
                    Description =
                        "One task, phone out of reach, but this time you have a plan "
                        + "for your biggest distraction. Five minutes longer than last "
                        + "time. Notice whether the countermeasure made a difference.",
                    PremadeGoalId = AwakeningIds.W1D6,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d6_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Compare your focus quality to Day 3 - better, worse, or the same",
                    Description =
                        "One line on what you accomplished, one line on quality. You "
                        + "are tracking your focus like a skill that levels up with "
                        + "practice - because it does.",
                    PremadeGoalId = AwakeningIds.W1D6,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d6_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Estimate how you spent today in three buckets - productive, maintenance, and idle",
                    Description =
                        "Rough hours for each. Productive means you chose it and it "
                        + "moved something forward. Maintenance is eating, commuting, "
                        + "chores. Idle is everything else. No judgment - just a "
                        + "snapshot.",
                    PremadeGoalId = AwakeningIds.W1D6,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d6_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Pick one idle block to reclaim tomorrow and decide what to use it for",
                    Description =
                        "Choose a chunk of idle time from today and decide what you "
                        + "would rather do with it tomorrow. Not a vague intention - a "
                        + "specific plan for a specific time window.",
                    PremadeGoalId = AwakeningIds.W1D6,
                    SortOrder = 4,
                },
                // ════════════════════════════════════════════════════
                // WEEK 1, DAY 7 - Field Report
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d7_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Reread everything you logged this week - commitments, numbers, energy patterns, focus notes",
                    Description =
                        "Go through all the data you collected. Reread your Day 1 "
                        + "vision. Look at the push-up number, the screen time, the "
                        + "energy patterns. This is the most honest picture of your "
                        + "starting point you have ever put together.",
                    PremadeGoalId = AwakeningIds.W1D7,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d7_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Note the most surprising thing you learned about yourself this week",
                    Description =
                        "Something you did not expect to see in the data or did not "
                        + "realize until you measured it. The stuff that surprises you "
                        + "is usually where the biggest opportunity for change lives.",
                    PremadeGoalId = AwakeningIds.W1D7,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w1d7_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Identify the single area where small consistent effort would create the biggest result",
                    Description =
                        "Based on everything this week - was it movement, focus, "
                        + "social, digital, sleep, emotional awareness? Pick the one "
                        + "lever with the highest return. This becomes your focus "
                        + "heading into Week 2. Your soldiers are also ready for their "
                        + "first dungeon - the habits you have been tracking are about "
                        + "to pay off.",
                    PremadeGoalId = AwakeningIds.W1D7,
                    SortOrder = 2,
                },
                // ════════════════════════════════════════════════════
                // WEEK 2, DAY 1 - Base Camp
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d1_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Set a consistent wake-up alarm for every day this week including the weekend",
                    Description =
                        "Not heroically early - the same time every day. Your "
                        + "circadian rhythm syncs to wake time more than bedtime. "
                        + "Consistency is the unlock here.",
                    PremadeGoalId = AwakeningIds.W2D1,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d1_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Design a 3-step morning sequence for the first 15 minutes after waking",
                    Description =
                        "Three steps, nothing more. Example: get up, drink water, "
                        + "stretch for 5 minutes. A predictable sequence removes "
                        + "decisions from your groggy morning brain. Put it where you "
                        + "will see it.",
                    PremadeGoalId = AwakeningIds.W2D1,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d1_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Note your single highest-priority task for tomorrow",
                    Description =
                        "One thing. The one task that would make tomorrow feel like it "
                        + "counted. Note it tonight so you wake up with a target instead "
                        + "of a blank slate.",
                    PremadeGoalId = AwakeningIds.W2D1,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d1_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Turn off all non-essential notifications on your phone",
                    Description =
                        "Keep calls, messages from real people, and calendar alerts. "
                        + "Disable everything else. Every notification is someone else "
                        + "deciding what you pay attention to right now.",
                    PremadeGoalId = AwakeningIds.W2D1,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d1_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Do your stretching routine - try it out for the first time",
                    Description =
                        "Your new stretching habit starts today. Take 15 minutes to "
                        + "work through whatever feels tight - hips, shoulders, back, "
                        + "hamstrings. Find a routine online if you need one. This also "
                        + "trains your third soldier - a Knight - for the final dungeon.",
                    PremadeGoalId = AwakeningIds.W2D1,
                    SortOrder = 4,
                },
                // ════════════════════════════════════════════════════
                // WEEK 2, DAY 2 - Raise the Bar
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d2_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Run your morning sequence - first real test",
                    Description =
                        "Follow all 3 steps as designed. If something felt off, note "
                        + "what you would change - you can tweak it tomorrow.",
                    PremadeGoalId = AwakeningIds.W2D2,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d2_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Do 15 minutes of exercise - push yourself slightly harder than last week",
                    Description =
                        "Same type or different, but add one notch of intensity. A "
                        + "longer run, more reps, less rest between sets. Progress does "
                        + "not need to be big. It just needs to be real.",
                    PremadeGoalId = AwakeningIds.W2D2,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d2_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Notice your before and after energy shift - is the pattern holding?",
                    Description =
                        "Same check as Week 1. By now you should have multiple data "
                        + "points showing the same thing. When the pattern becomes "
                        + "undeniable, your brain stops needing motivation to move.",
                    PremadeGoalId = AwakeningIds.W2D2,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d2_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Work on your highest-priority task from last night\u2019s plan",
                    Description =
                        "The one thing you noted yesterday. Do it, or make meaningful "
                        + "progress on it. This is the system in action - plan at night, "
                        + "execute during the day.",
                    PremadeGoalId = AwakeningIds.W2D2,
                    SortOrder = 4,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d2_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Note tomorrow\u2019s single highest-priority task before bed",
                    Description =
                        "Same as yesterday. One task, noted before you sleep. You are "
                        + "turning this into a nightly ritual that takes 30 seconds and "
                        + "sets up your entire next day.",
                    PremadeGoalId = AwakeningIds.W2D2,
                    SortOrder = 5,
                },
                // ════════════════════════════════════════════════════
                // WEEK 2, DAY 3 - Signal Boost
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d3_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Set a daily time limit on the app you identified as your biggest time sink",
                    Description =
                        "Use your phone\u2019s built-in screen time controls. Set it "
                        + "noticeably below your current average. The reminder when you "
                        + "hit the limit breaks the autopilot scroll cycle.",
                    PremadeGoalId = AwakeningIds.W2D3,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d3_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Morning sequence - day 2 of the streak",
                    Description =
                        "If you adjusted anything after yesterday, test the new "
                        + "version. The routine is taking shape.",
                    PremadeGoalId = AwakeningIds.W2D3,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d3_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Do a 15-minute focus block using your distraction countermeasure from Week 1",
                    Description =
                        "Same setup as your Week 1 sessions but with the specific "
                        + "trigger blocked. Phone in another room, one task, timer "
                        + "running. Notice whether your focus improved.",
                    PremadeGoalId = AwakeningIds.W2D3,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d3_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Check today\u2019s screen time and compare it to your Week 1 daily average",
                    Description =
                        "Both numbers side by side. Even a small drop after the changes "
                        + "you made proves you can steer this - it is not something that "
                        + "just happens to you.",
                    PremadeGoalId = AwakeningIds.W2D3,
                    SortOrder = 3,
                },
                // ════════════════════════════════════════════════════
                // WEEK 2, DAY 4 - The Long Focus
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d4_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Morning sequence - is it getting easier?",
                    Description =
                        "Day 3 of the streak. It should start feeling slightly more "
                        + "automatic. If it does, that is your brain building a new "
                        + "default.",
                    PremadeGoalId = AwakeningIds.W2D4,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d4_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Plan your focus block: what task, what time, where you will sit",
                    Description =
                        "Decide before you start. An implementation intention with time "
                        + "and place is 2 to 3 times more likely to happen than a vague "
                        + "plan.",
                    PremadeGoalId = AwakeningIds.W2D4,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d4_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Do a 25-minute focus block - your longest yet",
                    Description =
                        "Same rules, but five minutes longer than any previous session. "
                        + "Your focus is a skill. Like any skill, it grows by being "
                        + "pushed slightly past its current limit.",
                    PremadeGoalId = AwakeningIds.W2D4,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d4_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Compare your focus quality to your first session on W1 Day 3",
                    Description =
                        "One line on output, one line on quality. Better, worse, or the "
                        + "same? If you have been doing these consistently, you should "
                        + "notice a real difference by now.",
                    PremadeGoalId = AwakeningIds.W2D4,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d4_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Do your stretching routine - notice how your body feels after a long focus session",
                    Description =
                        "Sitting for 25 minutes of intense focus tightens everything "
                        + "up. Stretching right after is the perfect contrast. Pay "
                        + "attention to where you hold tension - that tells you "
                        + "something about how you work.",
                    PremadeGoalId = AwakeningIds.W2D4,
                    SortOrder = 4,
                },
                // ════════════════════════════════════════════════════
                // WEEK 2, DAY 5 - New Terrain
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d5_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Morning sequence - day 4, almost autopilot",
                    Description =
                        "By now you should be able to do it without thinking about it. "
                        + "That is the whole point.",
                    PremadeGoalId = AwakeningIds.W2D5,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d5_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Spend 20 minutes learning or working on something you have been putting off",
                    Description =
                        "A book, a tutorial, a project, a skill. The thing you keep "
                        + "saying you will start someday. Twenty minutes is too short to "
                        + "fail at and long enough to prove your brain was overestimating "
                        + "the difficulty.",
                    PremadeGoalId = AwakeningIds.W2D5,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d5_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Capture one insight or question that came up during those 20 minutes",
                    Description =
                        "Something you learned or want to explore further. This single "
                        + "line turns a one-off session into a thread you can pull on "
                        + "later.",
                    PremadeGoalId = AwakeningIds.W2D5,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d5_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Set your bedtime alarm again - same time as last week",
                    Description =
                        "If you used it in Week 1, you know whether it helped your next "
                        + "morning. If you skipped it, give it a real try tonight. Sleep "
                        + "is the multiplier behind everything else you are building.",
                    PremadeGoalId = AwakeningIds.W2D5,
                    SortOrder = 4,
                },
                // ════════════════════════════════════════════════════
                // WEEK 2, DAY 6 - Rally Point
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d6_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Morning sequence - day 5, full week almost done",
                    Description =
                        "Almost a full week of consistent mornings. Notice how different "
                        + "this feels compared to your mornings before the goal.",
                    PremadeGoalId = AwakeningIds.W2D6,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d6_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Follow up on the message you sent in Week 1 - if they replied, have a real conversation",
                    Description =
                        "Check whether the person you reached out to responded. If they "
                        + "did, take it further - ask a real question, share something, "
                        + "make it a conversation. If they did not reply, send one more "
                        + "message to someone else.",
                    PremadeGoalId = AwakeningIds.W2D6,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d6_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Make a concrete plan to see someone in person within the next 7 days",
                    Description =
                        "A specific day, time, and activity. Coffee, a walk, watching a "
                        + "game - does not matter. A real plan beats ten 'we should hang "
                        + "out' messages. Send the invite now.",
                    PremadeGoalId = AwakeningIds.W2D6,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d6_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Do something for someone else today without being asked",
                    Description =
                        "Help a coworker, bring someone a coffee, send a useful link, "
                        + "carry something for a stranger. Research on prosocial behavior "
                        + "shows this reliably improves your own mood more than doing "
                        + "something for yourself. It also builds the kind of social "
                        + "reputation that compounds over months.",
                    PremadeGoalId = AwakeningIds.W2D6,
                    SortOrder = 3,
                },
                // ════════════════════════════════════════════════════
                // WEEK 2, DAY 7 - The Proving Ground
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d7_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Redo your Day 1 exercise test - same exercise, max reps, one set",
                    Description =
                        "Whatever you did on Day 1 - push-ups, squats, planks - do the "
                        + "same one again. Max reps, honest count. Put both numbers side "
                        + "by side. Even a small improvement is measurable proof that two "
                        + "weeks of showing up works.",
                    PremadeGoalId = AwakeningIds.W2D7,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d7_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Check your screen time average for this week and compare to your Week 1 number",
                    Description =
                        "Both weekly averages side by side. If the number dropped, you "
                        + "know the system works. If it did not, you know that area "
                        + "needs a different approach - still useful data.",
                    PremadeGoalId = AwakeningIds.W2D7,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d7_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Reread the message you wrote to your future self on Day 1",
                    Description =
                        "Read the whole thing - the future version of yourself you "
                        + "described, the three changes, the first step. Two weeks ago "
                        + "that was a wish. Now you have data, systems, and proof that "
                        + "you can move the needle. How much closer are you to the "
                        + "person in that message?",
                    PremadeGoalId = AwakeningIds.W2D7,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d7_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Note what worked and what did not across the full two weeks",
                    Description =
                        "Two columns. Actions that made a noticeable difference on one "
                        + "side, things that felt forced or that you skipped on the "
                        + "other. This is your personal field report.",
                    PremadeGoalId = AwakeningIds.W2D7,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_aw_w2d7_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Pick one area to focus on next and explore the goals available in the library",
                    Description =
                        "Movement, focus, social, digital, learning - pick the area "
                        + "where you saw the biggest return. Browse the goal library and "
                        + "find what fits. You have cleared two dungeons, trained three "
                        + "soldiers, and built systems that work. This was the starting "
                        + "zone. Time to pick your first real quest.",
                    PremadeGoalId = AwakeningIds.W2D7,
                    SortOrder = 4,
                }
            );
    }
}
