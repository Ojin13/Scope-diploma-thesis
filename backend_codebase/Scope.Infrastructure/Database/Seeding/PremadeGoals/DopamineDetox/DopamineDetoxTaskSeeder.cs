using Microsoft.EntityFrameworkCore;
using Scope.Infrastructure.Entities.Goals;

namespace Scope.Infrastructure.Database.Seeding.PremadeGoals.DopamineDetox;

public static class DopamineDetoxTaskSeeder
{
    private static readonly DateTime Ts = DateTime.UnixEpoch;

    public static void SeedDopamineDetoxTasks(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeTaskEntity>()
            .HasData(
                // ════════════════════════════════════════════════════
                // WEEK 1, DAY 1 - Ground Zero (5 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d1_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Check your screen time report and write down your daily average and top 3 apps",
                    Description =
                        "Every phone tracks this. Open the report right now and note "
                        + "the daily average plus which three apps consume the most time. Do not "
                        + "round down. The honest number is the only one that matters. This is your "
                        + "baseline - the number you will measure everything against.",
                    PremadeGoalId = DopamineDetoxIds.W1D1,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d1_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Delete your biggest time-sink app right now",
                    Description =
                        "Not your messaging apps or tools you need for work. The one "
                        + "you open reflexively when you have three seconds of downtime. Delete it "
                        + "from your phone. Not move it, not hide it - delete it. You can always "
                        + "reinstall it in 30 days if you decide you actually want it back.",
                    PremadeGoalId = DopamineDetoxIds.W1D1,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d1_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Turn off all non-essential notifications",
                    Description =
                        "Keep calls, direct messages from real people, and calendar "
                        + "reminders. Disable everything else - every app alert, every news ping, "
                        + "every promotional notification. This takes 2 minutes and immediately "
                        + "changes how your phone interacts with your brain.",
                    PremadeGoalId = DopamineDetoxIds.W1D1,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d1_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Set up a charging station outside your bedroom - your phone sleeps somewhere else tonight",
                    Description =
                        "From tonight onward, your phone does not enter your bedroom. "
                        + "This single change eliminates the two highest-dependency moments - "
                        + "scrolling before sleep and checking your phone the instant you wake up. "
                        + "Find a spot, plug in a cable, and move your phone there now.",
                    PremadeGoalId = DopamineDetoxIds.W1D1,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d1_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Write one sentence: what you want to be different about your attention in 30 days",
                    Description =
                        "Not a paragraph. One clear sentence. This is your north star "
                        + "for the month. You will reread it at the halfway mark and again on the "
                        + "last day. Make it specific enough that future you can measure whether "
                        + "you got there.",
                    PremadeGoalId = DopamineDetoxIds.W1D1,
                    SortOrder = 4,
                },
                // ════════════════════════════════════════════════════
                // WEEK 1, DAY 2 - Recon (4 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d2_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Track every time you reach for your phone today and note why",
                    Description =
                        "Keep a tally. Every single pickup - whether you follow "
                        + "through or not. Next to each mark, write one word for why. Bored. "
                        + "Anxious. Habit. Notification. By tonight you will have a map of your "
                        + "triggers.",
                    PremadeGoalId = DopamineDetoxIds.W1D2,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d2_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Categorize your pickups into three buckets - environmental, emotional, and habitual",
                    Description =
                        "Look at your tally from today. Which pickups were triggered "
                        + "by a sound or visual cue? Which were driven by an emotion? Which happened "
                        + "at a specific moment you always check your phone? This tells you where "
                        + "the biggest leaks are.",
                    PremadeGoalId = DopamineDetoxIds.W1D2,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d2_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Move all social media and entertainment apps off your home screen into a folder",
                    Description =
                        "Not deleting them yet - just adding one layer of friction. "
                        + "Research shows that even one second of added effort before opening an app "
                        + "cuts mindless usage by 20 to 30 percent. Make the default screen boring "
                        + "on purpose.",
                    PremadeGoalId = DopamineDetoxIds.W1D2,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d2_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Calculate your annual screen time: daily average times 365 divided by 24",
                    Description =
                        "This puts the number in perspective. Four hours a day is 61 "
                        + "full days per year - two entire months of your life staring at a screen. "
                        + "Write the number down next to your daily average. Let it sink in.",
                    PremadeGoalId = DopamineDetoxIds.W1D2,
                    SortOrder = 4,
                },
                // ════════════════════════════════════════════════════
                // WEEK 1, DAY 3 - First Silence (5 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d3_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Do a 1-hour screen-free block - no phone, no laptop, no TV",
                    Description =
                        "Set a timer and put every screen out of reach. Not in your "
                        + "pocket on silent - physically in another room. One hour. Do whatever you "
                        + "want except use a screen. Notice the urges as they come and let them "
                        + "pass.",
                    PremadeGoalId = DopamineDetoxIds.W1D3,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d3_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Write down every urge to check your phone that hit during the hour",
                    Description =
                        "How many times did you reach for something that was not there? "
                        + "What triggered each urge? This list is objective proof of how automatic "
                        + "the behavior has become.",
                    PremadeGoalId = DopamineDetoxIds.W1D3,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d3_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Notice how you feel at the end of the hour compared to the start",
                    Description =
                        "Most people report initial restlessness that peaks around "
                        + "15 to 20 minutes and then gradually fades. By the end of the hour, "
                        + "something shifts. Describe what you felt in one or two words.",
                    PremadeGoalId = DopamineDetoxIds.W1D3,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d3_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Set your phone to grayscale mode",
                    Description =
                        "Go into your accessibility or display settings and switch "
                        + "to grayscale. Color is one of the primary tools apps use to grab your "
                        + "attention - red notification badges, vibrant thumbnails, bright icons. "
                        + "Removing color makes your phone functional but boring. Leave it on for "
                        + "the rest of the month.",
                    PremadeGoalId = DopamineDetoxIds.W1D3,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d3_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "When you wake up tomorrow, do not touch your phone for the first 30 minutes",
                    Description =
                        "Your phone is already outside the bedroom. Tomorrow morning, "
                        + "leave it there. Drink water, stretch, look outside. Thirty minutes of "
                        + "your own thoughts before the world gets a say. This is the seed of a "
                        + "habit that will grow across the entire month.",
                    PremadeGoalId = DopamineDetoxIds.W1D3,
                    SortOrder = 4,
                },
                // ════════════════════════════════════════════════════
                // WEEK 1, DAY 4 - The Arsenal (4 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d4_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Write a list of 10 things you can do without a screen that you actually enjoy",
                    Description =
                        "Not things you think you should enjoy. Things you actually "
                        + "enjoy or used to enjoy before screens took over. Walking, cooking, "
                        + "drawing, playing an instrument, reading, stretching, talking to someone, "
                        + "building something, playing a sport, sitting outside. Get to 10.",
                    PremadeGoalId = DopamineDetoxIds.W1D4,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d4_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Pick three items from your list and make them physically accessible right now",
                    Description =
                        "Put the book on your couch. Leave the sketch pad on the "
                        + "table. Set the guitar next to your chair. Place the deck of cards where "
                        + "you sit. The goal is that when the urge to scroll hits, an alternative "
                        + "is within arm's reach.",
                    PremadeGoalId = DopamineDetoxIds.W1D4,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d4_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Do one activity from your list for 20 minutes right now",
                    Description =
                        "Pick whichever one appeals to you most and do it for 20 "
                        + "minutes. This is not a test. It is a reminder that you used to be able "
                        + "to entertain yourself without a screen and you still can.",
                    PremadeGoalId = DopamineDetoxIds.W1D4,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d4_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Compare your phone pickup count today to Day 2 - is the number moving?",
                    Description =
                        "Even a rough estimate. Fewer pickups means the environmental "
                        + "changes are working. Same or more means the emotional triggers are "
                        + "stronger than the friction you added. Both answers are useful data.",
                    PremadeGoalId = DopamineDetoxIds.W1D4,
                    SortOrder = 4,
                },
                // ════════════════════════════════════════════════════
                // WEEK 1, DAY 5 - Dark Mode (5 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d5_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Plan your screen-free evening before it starts - decide exactly what you will do",
                    Description =
                        "Implementation intentions with specific time and activity are "
                        + "two to three times more effective than vague plans. Write down what you "
                        + "will do between dinner and bed tonight. No screens allowed in the plan.",
                    PremadeGoalId = DopamineDetoxIds.W1D5,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d5_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "At dinner time, put your phone on the charger outside your main living area",
                    Description =
                        "Not just in another room - on the charger. This adds two "
                        + "layers of friction: distance and the knowledge that moving it disrupts "
                        + "the charging. Keep it there until morning.",
                    PremadeGoalId = DopamineDetoxIds.W1D5,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d5_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Spend the entire evening without screens - follow your plan",
                    Description =
                        "From dinner until you go to bed. Cook, eat, read, talk, walk, "
                        + "stretch, play, sit. Whatever you planned. When the urge hits, notice it, "
                        + "let it pass, and return to what you were doing. It gets easier after "
                        + "the first 20 minutes.",
                    PremadeGoalId = DopamineDetoxIds.W1D5,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d5_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Notice the quality of your sleep tonight compared to screen-heavy evenings",
                    Description =
                        "Blue light suppresses melatonin and stimulating content keeps "
                        + "your brain in alert mode. Tonight your brain has been winding down "
                        + "naturally for hours. Pay attention to how quickly you fall asleep and "
                        + "how you feel when you wake up.",
                    PremadeGoalId = DopamineDetoxIds.W1D5,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d5_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "When you wake up tomorrow, do not touch your phone for the first 30 minutes",
                    Description =
                        "Your morning starts when YOU decide, not when notifications "
                        + "do. Drink water, stretch, look outside. Thirty minutes of your own "
                        + "thoughts before the world gets a say.",
                    PremadeGoalId = DopamineDetoxIds.W1D5,
                    SortOrder = 4,
                },
                // ════════════════════════════════════════════════════
                // WEEK 1, DAY 6 - The Long Quiet (5 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d6_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Do a 2-hour screen-free block during your highest-energy part of the day",
                    Description =
                        "Double the time from Day 3. Choose the part of your day when "
                        + "you feel most alert and productive. Two hours of undistracted time. This "
                        + "is what your attention is capable of when nothing is fragmenting it.",
                    PremadeGoalId = DopamineDetoxIds.W1D6,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d6_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "During the block, sit with nothing to do for at least 10 minutes",
                    Description =
                        "No activity, no book, no music. Just sit. This is the hardest "
                        + "task in the goal so far. Your brain will scream for stimulation. Let it. "
                        + "The ability to sit with nothing is the foundation that everything else "
                        + "in this month builds on.",
                    PremadeGoalId = DopamineDetoxIds.W1D6,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d6_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Write down every thought and urge that surfaced during the 10 minutes of nothing",
                    Description =
                        "Not to analyze. Just to capture. What did your mind reach "
                        + "for? What did you want to check? What anxiety or restlessness appeared? "
                        + "This is your brain's dependency map in raw form.",
                    PremadeGoalId = DopamineDetoxIds.W1D6,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d6_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Check your screen time for this week and compare it to your Day 1 baseline",
                    Description =
                        "Six days in. Has the daily average moved? Even a 30-minute "
                        + "drop across a full day proves that the friction and replacement strategy "
                        + "is working. The trend matters more than any single day.",
                    PremadeGoalId = DopamineDetoxIds.W1D6,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d6_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Do your digital detox habit if you have not already - extend it longer than yesterday",
                    Description =
                        "Your daily screen-free habit is the backbone of this entire "
                        + "month. Each day, push the window a little further. Today try to beat "
                        + "your longest screen-free stretch so far. Your Mage soldier gets stronger "
                        + "with every completion.",
                    PremadeGoalId = DopamineDetoxIds.W1D6,
                    SortOrder = 4,
                },
                // ════════════════════════════════════════════════════
                // WEEK 1, DAY 7 - Field Report (3 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d7_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Compare your current screen time daily average to your Day 1 number",
                    Description =
                        "Both numbers side by side. Write them down. This is your "
                        + "first proof point. Any reduction at all in one week - while still having "
                        + "access to everything - shows that awareness and friction work.",
                    PremadeGoalId = DopamineDetoxIds.W1D7,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d7_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Write down the single hardest moment of the week and what you did about it",
                    Description =
                        "The moment you most wanted to give in. The strongest urge, "
                        + "the most uncomfortable silence, the worst boredom. Did you power through "
                        + "or cave? Both answers are equally useful - one shows strength, the other "
                        + "shows where to focus next.",
                    PremadeGoalId = DopamineDetoxIds.W1D7,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w1d7_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Identify one change from this week you will keep permanently regardless of how the month goes",
                    Description =
                        "Phone outside the bedroom, notifications off, grayscale, "
                        + "the replacement list. Pick the one that felt most impactful and commit "
                        + "to keeping it. This is your insurance policy - even if you regress on "
                        + "everything else, this stays. Your soldiers are ready for their first "
                        + "dungeon.",
                    PremadeGoalId = DopamineDetoxIds.W1D7,
                    SortOrder = 2,
                },
                // ════════════════════════════════════════════════════
                // WEEK 2, DAY 1 - Dawn Patrol (5 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d1_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Do not touch your phone for the first 60 minutes after waking",
                    Description =
                        "Your phone is on the charger outside your bedroom. Leave it "
                        + "there. Drink water, stretch, eat breakfast, get ready. Sixty minutes of "
                        + "morning that belongs entirely to you. Notice how different it feels to "
                        + "start the day without input.",
                    PremadeGoalId = DopamineDetoxIds.W2D1,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d1_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Eat breakfast without any screen - just the food and your thoughts",
                    Description =
                        "No phone, no TV, no laptop. Just eat. Taste the food. Look "
                        + "around. Let your mind wander. Mindful eating is one of the easiest "
                        + "entry points to being present without stimulation.",
                    PremadeGoalId = DopamineDetoxIds.W2D1,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d1_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Do your boredom session - 10 minutes of nothing, outside if possible",
                    Description =
                        "Your embrace boredom habit continues. Sit somewhere with no "
                        + "phone, no book, no music. Just exist for 10 minutes. If the weather "
                        + "allows, do it outside - fresh air plus stillness is the most restorative "
                        + "combination available. Your Healer soldier grows stronger with every "
                        + "session.",
                    PremadeGoalId = DopamineDetoxIds.W2D1,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d1_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Read for 30 minutes - physical book or e-reader with notifications off",
                    Description =
                        "Your reading habit starts now. Choose any book that genuinely "
                        + "interests you. No phone within reach. Thirty minutes of single-source "
                        + "attention. This is what sustained focus feels like when nothing is "
                        + "competing for it.",
                    PremadeGoalId = DopamineDetoxIds.W2D1,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d1_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Set a screen curfew for the rest of the week - no screens after 9 PM",
                    Description =
                        "Pick a time that gives you at least one hour of screen-free "
                        + "wind-down before sleep. Announce it to yourself or someone who will hold "
                        + "you to it. This becomes your nightly boundary.",
                    PremadeGoalId = DopamineDetoxIds.W2D1,
                    SortOrder = 4,
                },
                // ════════════════════════════════════════════════════
                // WEEK 2, DAY 2 - The Sit (4 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d2_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Sit for 20 minutes with absolutely nothing - no phone, no book, no music, no activity",
                    Description =
                        "Find a comfortable spot. Set a timer you cannot see. Close "
                        + "your eyes or look at a wall. Twenty minutes. Your mind will race, then "
                        + "slow, then possibly arrive somewhere interesting. Do not try to meditate "
                        + "or think about anything specific. Just exist.",
                    PremadeGoalId = DopamineDetoxIds.W2D2,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d2_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Write down anything interesting that surfaced during the sit",
                    Description =
                        "A memory, an idea, a connection between things, an emotion. "
                        + "Something usually emerges when the noise stops long enough. If nothing "
                        + "did, that is fine too - the practice itself is the point.",
                    PremadeGoalId = DopamineDetoxIds.W2D2,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d2_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "No-phone morning streak - day 2 of 60 minutes without screens after waking",
                    Description =
                        "Same as yesterday. Sixty minutes, phone on the charger. If "
                        + "you made it yesterday, it should feel slightly more natural today. If "
                        + "you caved, try again. Streaks matter more than perfection.",
                    PremadeGoalId = DopamineDetoxIds.W2D2,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d2_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Read for 30 minutes - notice if focusing on the page is easier than Day 1",
                    Description =
                        "Same setup, same book. Pay attention to how long you can "
                        + "stay absorbed before your mind wanders. Early signs of attention "
                        + "restoration show up within days of reduced stimulation.",
                    PremadeGoalId = DopamineDetoxIds.W2D2,
                    SortOrder = 4,
                },
                // ════════════════════════════════════════════════════
                // WEEK 2, DAY 3 - No Man's Land (4 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d3_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Travel to work or your next destination without using your phone at all",
                    Description =
                        "No music, no podcast, no scrolling, no messages. If you "
                        + "drive, just drive. If you take transit, just sit. If you walk, just "
                        + "walk. These in-between moments are where the deepest habits live "
                        + "because they are so automatic.",
                    PremadeGoalId = DopamineDetoxIds.W2D3,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d3_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "The next time you wait in a line or a waiting room, do not pull out your phone",
                    Description =
                        "Just wait. Look around. Think. This is one of the hardest "
                        + "micro-challenges because the urge is entirely automatic. If you manage "
                        + "even one queue without your phone today, you have broken a pattern that "
                        + "most people never question.",
                    PremadeGoalId = DopamineDetoxIds.W2D3,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d3_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "No-phone morning - day 3 of the streak",
                    Description =
                        "Sixty minutes, phone on charger. The mornings should be "
                        + "starting to feel like yours again.",
                    PremadeGoalId = DopamineDetoxIds.W2D3,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d3_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Do your boredom session somewhere new - a park bench, a quiet room, anywhere unfamiliar",
                    Description =
                        "Same 10 minutes of nothing, different location. Changing the "
                        + "environment forces your brain to process new sensory input without "
                        + "reaching for a screen. Notice what your mind does when it has nothing "
                        + "familiar to latch onto.",
                    PremadeGoalId = DopamineDetoxIds.W2D3,
                    SortOrder = 3,
                },
                // ════════════════════════════════════════════════════
                // WEEK 2, DAY 4 - Locked In (5 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d4_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Do a 45-minute deep focus block - one task, no phone, no switching",
                    Description =
                        "Pick something that matters and give it 45 unbroken minutes. "
                        + "Phone in another room. Browser tabs closed except what you need. Timer "
                        + "set. This is your new personal record for sustained attention during "
                        + "this goal. Track what you accomplish.",
                    PremadeGoalId = DopamineDetoxIds.W2D4,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d4_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Note what you accomplished in 45 minutes of undistracted work",
                    Description =
                        "Write down what you got done. Most people are shocked at "
                        + "how much output 45 uninterrupted minutes produces compared to 3 hours "
                        + "of fragmented attention. This is the return on investment of everything "
                        + "you have been doing.",
                    PremadeGoalId = DopamineDetoxIds.W2D4,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d4_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "No-phone morning - day 4, notice if you stopped counting the minutes",
                    Description =
                        "When the morning screen-free block stops feeling like "
                        + "deprivation and starts feeling like preference, something fundamental "
                        + "has shifted. Are you there yet?",
                    PremadeGoalId = DopamineDetoxIds.W2D4,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d4_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Read for 30 minutes - try to go longer if the book has momentum",
                    Description =
                        "If you find yourself absorbed and wanting to continue past "
                        + "30 minutes, that is a sign that your sustained attention is recovering. "
                        + "Do not force it but do not stop yourself either.",
                    PremadeGoalId = DopamineDetoxIds.W2D4,
                    SortOrder = 4,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d4_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Screen curfew tonight - notice if the evening feels different than Week 1",
                    Description =
                        "Same curfew time. But compare how the screen-free evening "
                        + "feels now versus your first one on W1 Day 5. Is the restlessness "
                        + "softer? Is the time easier to fill? Track the shift.",
                    PremadeGoalId = DopamineDetoxIds.W2D4,
                    SortOrder = 5,
                },
                // ════════════════════════════════════════════════════
                // WEEK 2, DAY 5 - Open Channel (4 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d5_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Meet or call someone and keep your phone completely out of sight for the entire interaction",
                    Description =
                        "Not face-down on the table. Not in your pocket where you "
                        + "can feel it vibrate. Completely away. If meeting in person, leave it in "
                        + "a bag or your car. Research shows that even a visible phone reduces the "
                        + "quality of conversation and the sense of connection between people.",
                    PremadeGoalId = DopamineDetoxIds.W2D5,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d5_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Notice how the conversation felt compared to phone-present interactions",
                    Description =
                        "More eye contact? Longer pauses? Deeper topics? More "
                        + "laughter? Most people report that phoneless interactions feel markedly "
                        + "different - more present, more engaging, sometimes uncomfortably "
                        + "intimate at first.",
                    PremadeGoalId = DopamineDetoxIds.W2D5,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d5_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "No-phone morning - day 5, the new default",
                    Description =
                        "Five consecutive mornings without screens. This is officially "
                        + "a streak. If it has started feeling normal, you have built a new "
                        + "default. That is the whole mechanism.",
                    PremadeGoalId = DopamineDetoxIds.W2D5,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d5_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Extended boredom session - 15 minutes today, push past the habit minimum",
                    Description =
                        "Five minutes longer than your daily habit. Sit with nothing "
                        + "and reflect on how your relationship with your phone has changed. What has shifted "
                        + "in two weeks? What still feels hard? Let your default mode network "
                        + "process it.",
                    PremadeGoalId = DopamineDetoxIds.W2D5,
                    SortOrder = 3,
                },
                // ════════════════════════════════════════════════════
                // WEEK 2, DAY 6 - Lights Out (5 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d6_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Plan tonight's screen-free evening with specific activities and times",
                    Description =
                        "You did this in Week 1. This time you know what works and "
                        + "what does not. Adjust the plan based on experience. Include at least one "
                        + "social or physical activity.",
                    PremadeGoalId = DopamineDetoxIds.W2D6,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d6_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Execute the full screen-free evening from dinner to bed",
                    Description =
                        "Phone on charger. No TV. Follow your plan. The second time "
                        + "should feel easier than the first. If it does, the neural pathways are "
                        + "genuinely shifting.",
                    PremadeGoalId = DopamineDetoxIds.W2D6,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d6_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Sit for 20 minutes with nothing - compare the restlessness to your Week 1 sit",
                    Description =
                        "Same exercise as Day 2 of this week. Is it easier? Does your "
                        + "mind settle faster? Can you tolerate it longer before the urge to do "
                        + "something kicks in? The difference tells you how much your boredom "
                        + "tolerance has grown.",
                    PremadeGoalId = DopamineDetoxIds.W2D6,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d6_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Read before bed instead of any screen - aim for the full hour before sleep",
                    Description =
                        "Replace the entire pre-sleep screen window with reading. "
                        + "Your sleep quality should be noticeably better by now. Track whether "
                        + "you fall asleep faster and wake up more rested.",
                    PremadeGoalId = DopamineDetoxIds.W2D6,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d6_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Check your weekly screen time average - compare to Week 1 and your original baseline",
                    Description =
                        "Three data points now: original baseline, Week 1 average, "
                        + "Week 2 average. If the trend is downward, you have empirical proof that "
                        + "you are reclaiming hours of your life.",
                    PremadeGoalId = DopamineDetoxIds.W2D6,
                    SortOrder = 4,
                },
                // ════════════════════════════════════════════════════
                // WEEK 2, DAY 7 - The Midpoint (3 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d7_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Write three specific things that feel different about your daily life compared to two weeks ago",
                    Description =
                        "Not aspirational. Observable. Maybe you notice more details "
                        + "on walks. Maybe you sleep better. Maybe conversations feel deeper. Maybe "
                        + "boredom does not scare you as much. Three specific changes.",
                    PremadeGoalId = DopamineDetoxIds.W2D7,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d7_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Reread your Day 1 sentence about what you want to be different about your attention",
                    Description =
                        "Fourteen days in. Are you closer to what you wrote? Does "
                        + "the goal still feel right, or has the experience revealed something "
                        + "different about what matters? Adjust the sentence if needed.",
                    PremadeGoalId = DopamineDetoxIds.W2D7,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w2d7_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Commit to one thing for Week 3 that scares you - a full day without your phone, a social media deletion, or something else",
                    Description =
                        "Week 3 is called The Crucible for a reason. It pushes "
                        + "further than anything so far. Pick the challenge that makes you most "
                        + "uncomfortable and decide now that you will do it. Your three soldiers "
                        + "are ready for the next dungeon.",
                    PremadeGoalId = DopamineDetoxIds.W2D7,
                    SortOrder = 2,
                },
                // ════════════════════════════════════════════════════
                // WEEK 3, DAY 1 - Severed Line (5 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d1_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "No phone for the first 90 minutes after waking - extend the window",
                    Description =
                        "Thirty minutes longer than Week 2. If you have been doing "
                        + "the 60-minute mornings consistently, this should feel like a modest "
                        + "stretch rather than a leap. The extra 30 minutes are where new "
                        + "possibilities open up.",
                    PremadeGoalId = DopamineDetoxIds.W3D1,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d1_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Try your first meditation - 10 minutes, eyes closed, focus on breathing",
                    Description =
                        "Not complicated. Sit comfortably, close your eyes, breathe "
                        + "naturally, and notice each breath. When your mind wanders - and it will "
                        + "- gently bring attention back. The wandering is not failure. Noticing "
                        + "the wandering is the entire exercise.",
                    PremadeGoalId = DopamineDetoxIds.W3D1,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d1_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Sensory grounding - spend 10 minutes noticing five things you see, hear, and feel",
                    Description =
                        "Not thinking. Sensing. Active sensory engagement with no screens. "
                        + "Five things you can see, five you can hear, three you can physically "
                        + "feel. This is grounding - a technique that anchors attention to the "
                        + "present moment instead of letting it scatter.",
                    PremadeGoalId = DopamineDetoxIds.W3D1,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d1_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Read for 30 minutes - notice if you can sustain focus longer than Week 2",
                    Description =
                        "Your reading attention should be measurably better after two "
                        + "weeks of reduced stimulation. Can you read longer before your mind "
                        + "wanders? Do you get absorbed faster? Track the difference.",
                    PremadeGoalId = DopamineDetoxIds.W3D1,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d1_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Set your intention for this week: what is the hardest thing you are willing to do?",
                    Description =
                        "A full day without your phone? Deleting social media? An "
                        + "entire weekend with minimal screens? Name it. Write it down. This week "
                        + "is about proving what you are capable of.",
                    PremadeGoalId = DopamineDetoxIds.W3D1,
                    SortOrder = 4,
                },
                // ════════════════════════════════════════════════════
                // WEEK 3, DAY 2 - Endurance Test (5 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d2_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Do a 60-minute deep focus block - your longest yet",
                    Description =
                        "One meaningful task, no phone in the room, no browser tabs "
                        + "except what you need. Sixty minutes of genuine deep work. If you hit a "
                        + "wall before the timer, sit with the discomfort and wait for it to pass. "
                        + "The second wind usually comes around minute 35 to 40.",
                    PremadeGoalId = DopamineDetoxIds.W3D2,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d2_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Note what you produced in 60 uninterrupted minutes",
                    Description =
                        "Quantity and quality. Compare it to what you typically "
                        + "produce in a fragmented 60-minute block at your usual workflow. The "
                        + "difference is the cost of distraction made visible.",
                    PremadeGoalId = DopamineDetoxIds.W3D2,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d2_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Meditate for 15 minutes - your full meditation habit goal",
                    Description =
                        "Five minutes longer than yesterday. Sit, breathe, return "
                        + "attention when it wanders. Your meditation soldier grows stronger "
                        + "with every session.",
                    PremadeGoalId = DopamineDetoxIds.W3D2,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d2_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "No-phone morning - 90 minutes, day 2 of the new streak",
                    Description =
                        "Same window. By now the morning routine should be settling "
                        + "into its own rhythm. Notice what you naturally gravitate toward when "
                        + "screens are not an option.",
                    PremadeGoalId = DopamineDetoxIds.W3D2,
                    SortOrder = 4,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d2_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Screen curfew - read until you fall asleep naturally",
                    Description =
                        "No phone, no TV. Book until your eyes close. Let your body "
                        + "decide when it is tired instead of pushing through one more episode or "
                        + "one more scroll cycle.",
                    PremadeGoalId = DopamineDetoxIds.W3D2,
                    SortOrder = 5,
                },
                // ════════════════════════════════════════════════════
                // WEEK 3, DAY 3 - The Monastery Day (4 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d3_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Today your phone is for calls and navigation only - nothing else",
                    Description =
                        "No messaging apps. No email. No browsing. No social media. "
                        + "Just a phone that makes calls and shows you directions. Tell anyone who "
                        + "needs you urgently to call. Everything else waits until tomorrow.",
                    PremadeGoalId = DopamineDetoxIds.W3D3,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d3_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Spend at least one hour outdoors doing something physical",
                    Description =
                        "Walk, run, cycle, hike, swim, play a sport. One hour of "
                        + "your body moving in the real world with no earbuds and no phone to "
                        + "check. Let the environment be your entertainment.",
                    PremadeGoalId = DopamineDetoxIds.W3D3,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d3_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Have a face-to-face conversation with someone - no screens present",
                    Description =
                        "A meal, a coffee, a walk together. Real human interaction "
                        + "without any digital intermediary. If you live alone, call someone and "
                        + "have a real voice conversation.",
                    PremadeGoalId = DopamineDetoxIds.W3D3,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d3_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "At the end of the day, describe how it felt to live with minimal technology for a full day",
                    Description =
                        "Honest assessment. What was hard? What was surprisingly "
                        + "easy? What did you notice about the world or yourself that you normally "
                        + "miss? This day is a preview of what life can feel like when technology "
                        + "serves you instead of the other way around.",
                    PremadeGoalId = DopamineDetoxIds.W3D3,
                    SortOrder = 3,
                },
                // ════════════════════════════════════════════════════
                // WEEK 3, DAY 4 - Restoration (4 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d4_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Spend at least 90 minutes outdoors in a natural setting - park, trail, waterfront, or woods",
                    Description =
                        "No phone. No earbuds. Ninety minutes of being in nature with "
                        + "only your senses. Walk, sit, explore. Let your attention drift where it "
                        + "wants. This is active recovery for your entire attention system.",
                    PremadeGoalId = DopamineDetoxIds.W3D4,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d4_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "During your nature time, sit in one spot for at least 15 minutes and just observe",
                    Description =
                        "Find a spot with a view - a bench, a rock, a patch of grass. "
                        + "Sit and watch. Birds, clouds, water, other people. Your default mode "
                        + "network activates in these moments. Let it work.",
                    PremadeGoalId = DopamineDetoxIds.W3D4,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d4_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Meditate for 15 minutes - outdoors if possible",
                    Description =
                        "Combine the meditation practice with the natural environment. "
                        + "Sit somewhere comfortable outside, close your eyes, and let the natural "
                        + "sounds be the background. Outdoor meditation adds the attention "
                        + "restoration effect on top of the mindfulness practice.",
                    PremadeGoalId = DopamineDetoxIds.W3D4,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d4_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Describe how your mental state changed over the course of the nature session",
                    Description =
                        "Most people report arriving restless and leaving calm. Track "
                        + "the arc. How did you feel at the start, at the midpoint, and at the "
                        + "end? This gives you a personal data point on how nature affects your "
                        + "specific brain.",
                    PremadeGoalId = DopamineDetoxIds.W3D4,
                    SortOrder = 4,
                },
                // ════════════════════════════════════════════════════
                // WEEK 3, DAY 5 - The Forge (5 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d5_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Spend 30 minutes doing something creative with no reference material - just your mind",
                    Description =
                        "Write, draw, play music, build something, cook without a "
                        + "recipe. The constraint is that you cannot look anything up. Work entirely "
                        + "from what is already in your head. This forces the default mode network "
                        + "to generate rather than consume.",
                    PremadeGoalId = DopamineDetoxIds.W3D5,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d5_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Sit for 20 minutes with nothing and capture every idea that surfaces",
                    Description =
                        "Pure boredom sitting, but this time with a notebook. When a "
                        + "thought, idea, memory, or question surfaces, jot it down and return to "
                        + "sitting. You should notice more ideas emerging than in Week 2. Your "
                        + "default mode network has had two weeks to come back online.",
                    PremadeGoalId = DopamineDetoxIds.W3D5,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d5_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "No-phone morning - 90 minutes, day 5",
                    Description =
                        "Five days in a row. The 90-minute mornings should feel like "
                        + "the natural way to start a day now, not an exercise.",
                    PremadeGoalId = DopamineDetoxIds.W3D5,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d5_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Read for 30 minutes - track your longest unbroken stretch of absorption",
                    Description =
                        "Time how long you can read before your first involuntary "
                        + "mind-wander. This number is your sustained attention metric. Compare "
                        + "it to Week 2. The improvement is your brain healing in real time.",
                    PremadeGoalId = DopamineDetoxIds.W3D5,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d5_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Meditate for 15 minutes before bed - your evening anchor",
                    Description =
                        "Replace the pre-sleep scroll with meditation. Breath focus, "
                        + "eyes closed, let the day go. This plus reading gives you a full screen-"
                        + "free wind-down that is now backed by three weeks of practice.",
                    PremadeGoalId = DopamineDetoxIds.W3D5,
                    SortOrder = 4,
                },
                // ════════════════════════════════════════════════════
                // WEEK 3, DAY 6 - The Long March (4 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d6_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Go 12 consecutive hours without using your phone for anything except an emergency call",
                    Description =
                        "Set it up the night before. Tell people who need you to call "
                        + "if urgent. Put the phone away at your chosen start time and do not "
                        + "touch it for 12 hours. Plan your activities in advance - you know what "
                        + "works by now. This is the summit of the detox.",
                    PremadeGoalId = DopamineDetoxIds.W3D6,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d6_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "During the 12 hours, include at least one hour outdoors and one hour of reading",
                    Description =
                        "Use the tools you have built. Walk, read, meditate, cook, "
                        + "talk to people, exercise, create. Twelve hours is a lot of time - fill "
                        + "it with activities you now know you enjoy without screens.",
                    PremadeGoalId = DopamineDetoxIds.W3D6,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d6_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Meditate for 15 minutes during the 12-hour block",
                    Description =
                        "With no phone to distract you, this meditation should feel "
                        + "different. Deeper. Quieter. Your brain has had the longest stretch of "
                        + "uninterrupted low-stimulation time it has had in years.",
                    PremadeGoalId = DopamineDetoxIds.W3D6,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d6_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "After the 12 hours, write down what the experience was like - what surprised you most",
                    Description =
                        "What was hard? What was easy? What did you do with the time? "
                        + "Did you think about your phone less as the hours passed? The answers "
                        + "reveal how far your brain has recalibrated in three weeks.",
                    PremadeGoalId = DopamineDetoxIds.W3D6,
                    SortOrder = 3,
                },
                // ════════════════════════════════════════════════════
                // WEEK 3, DAY 7 - After Action (3 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d7_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Check your Week 3 screen time average - you should see the biggest drop yet",
                    Description =
                        "Three weeks of data. The trajectory tells the story. If Week "
                        + "3 is your lowest yet, you are ahead of schedule. Your brain is actively "
                        + "resetting.",
                    PremadeGoalId = DopamineDetoxIds.W3D7,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d7_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Write down three things that used to feel boring but now feel satisfying",
                    Description =
                        "Walking, reading, cooking, sitting outside, talking without "
                        + "phones. Things that two weeks ago required effort to tolerate but now "
                        + "feel genuinely enjoyable. These are the clearest signs that your "
                        + "dopamine receptors are recalibrating.",
                    PremadeGoalId = DopamineDetoxIds.W3D7,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w3d7_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Decide what you want to bring back into your life next week and what you want to leave behind",
                    Description =
                        "Week 4 is about intentional reintroduction. Before it starts, "
                        + "make two lists: things you missed enough to deliberately re-add, and "
                        + "things you realized you do not actually need. Be honest about both. "
                        + "Your soldiers are battle-hardened - one more dungeon to clear.",
                    PremadeGoalId = DopamineDetoxIds.W3D7,
                    SortOrder = 2,
                },
                // ════════════════════════════════════════════════════
                // WEEK 4, DAY 1 - Salvage (4 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d1_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "List every app you used regularly before the detox and rate each one: essential, useful, or noise",
                    Description =
                        "Go through your app library or think back to your pre-detox "
                        + "habits. Essential means you need it for work or basic communication. "
                        + "Useful means it adds genuine value to your life. Noise means it exists "
                        + "primarily to fill time or trigger dopamine.",
                    PremadeGoalId = DopamineDetoxIds.W4D1,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d1_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "For each 'noise' app, ask: did I miss this during the detox?",
                    Description =
                        "Honest answer only. Not 'would it be nice to have' but 'did "
                        + "I actually miss this.' If the answer is no, it stays deleted. If the "
                        + "answer is yes, it goes on the reintroduction list with rules.",
                    PremadeGoalId = DopamineDetoxIds.W4D1,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d1_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Write your reintroduction list - only apps and platforms that pass the three-question test",
                    Description =
                        "For each one: Does it support something I value? Is it the "
                        + "best tool for that value? Can I constrain how I use it? If it does not "
                        + "pass all three, it does not come back. Be ruthless. You have three weeks "
                        + "of proof that you can live without it.",
                    PremadeGoalId = DopamineDetoxIds.W4D1,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d1_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "No-phone morning - 90 minutes, keep the streak alive",
                    Description =
                        "This habit should be non-negotiable by now. It is one of the "
                        + "highest-impact changes from the entire month. Keep it regardless of what "
                        + "else you reintroduce.",
                    PremadeGoalId = DopamineDetoxIds.W4D1,
                    SortOrder = 3,
                },
                // ════════════════════════════════════════════════════
                // WEEK 4, DAY 2 - First Contact (5 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d2_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Reinstall or re-enable one item from your reintroduction list",
                    Description =
                        "Just one. The most important or most useful one. Before you "
                        + "open it, write down the rules you will follow - when you will use it, "
                        + "for how long, and what you will not do with it.",
                    PremadeGoalId = DopamineDetoxIds.W4D2,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d2_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Use it within your rules for one session and immediately note how it made you feel",
                    Description =
                        "After the session, close it and write one sentence about how "
                        + "it felt. Did it add value? Did you want to keep going past your limit? "
                        + "Did it trigger any of the old compulsive patterns? Pure observation.",
                    PremadeGoalId = DopamineDetoxIds.W4D2,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d2_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Notice your phone pickup count for the rest of the day after reintroducing the app",
                    Description =
                        "Does adding one thing back increase your overall phone usage? "
                        + "If reopening Instagram leads to checking email, then scrolling news, then "
                        + "watching videos - that tells you the app is a gateway, not a standalone "
                        + "tool.",
                    PremadeGoalId = DopamineDetoxIds.W4D2,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d2_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Do a 45-minute deep focus block - test whether today's reintroduction affected your attention",
                    Description =
                        "Same setup as Week 2 and 3. One task, no phone, timer set. "
                        + "If your focus quality dropped compared to last week, the reintroduced "
                        + "app is already eroding what you built. Important data.",
                    PremadeGoalId = DopamineDetoxIds.W4D2,
                    SortOrder = 4,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d2_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Meditate for 15 minutes - does your mind feel busier after today's reintroduction?",
                    Description =
                        "Meditation is a direct readout of mental noise. If sitting "
                        + "quietly feels harder today than it did yesterday, the reintroduced "
                        + "stimulation is already affecting your baseline. Note the difference.",
                    PremadeGoalId = DopamineDetoxIds.W4D2,
                    SortOrder = 5,
                },
                // ════════════════════════════════════════════════════
                // WEEK 4, DAY 3 - Terms of Engagement (4 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d3_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Write a personal technology usage contract with specific rules for each app you are keeping",
                    Description =
                        "For each app on your reintroduction list, write when you will "
                        + "use it, for how long per session, and what you will not do. Be specific. "
                        + "Not 'use Instagram less' but 'Instagram only on desktop, 15 minutes "
                        + "maximum, only to check direct messages from friends.'",
                    PremadeGoalId = DopamineDetoxIds.W4D3,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d3_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Set up screen time limits on your phone that match your contract",
                    Description =
                        "Use the built-in tools. Set daily limits for each app that "
                        + "match what you wrote. Add a passcode to the limits so you cannot dismiss "
                        + "them mindlessly. Turn on downtime for your no-screen hours.",
                    PremadeGoalId = DopamineDetoxIds.W4D3,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d3_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Reintroduce one more item from your list - with its rules in place from the start",
                    Description =
                        "Same process as yesterday. Install it, set rules, use it "
                        + "once within bounds, note how it feels. If yesterday's reintroduction "
                        + "went well, today's should be similarly controlled.",
                    PremadeGoalId = DopamineDetoxIds.W4D3,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d3_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Keep your phone in grayscale - decide if this stays permanently",
                    Description =
                        "You have been in grayscale for three weeks. Has it helped? "
                        + "Does color feel like it would add genuine value, or would it just make "
                        + "apps more seductive? Make a deliberate choice rather than defaulting "
                        + "back.",
                    PremadeGoalId = DopamineDetoxIds.W4D3,
                    SortOrder = 3,
                },
                // ════════════════════════════════════════════════════
                // WEEK 4, DAY 4 - Trial by Fire (5 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d4_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "On your busiest or most stressful day this week, follow all your technology rules exactly",
                    Description =
                        "Stress is when old patterns come roaring back. The contract "
                        + "you wrote means nothing if it only works on calm days. Today is the test. "
                        + "No-phone morning, screen curfew, app limits, everything. Note every "
                        + "moment you were tempted to break a rule.",
                    PremadeGoalId = DopamineDetoxIds.W4D4,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d4_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "When you feel the strongest urge to break a rule, use your replacement activity instead",
                    Description =
                        "Walk, read, breathe, call someone. The replacement list from "
                        + "Week 1 is your emergency kit. Pull from it instead of caving to the "
                        + "urge. If you manage this even once on a hard day, your system is real.",
                    PremadeGoalId = DopamineDetoxIds.W4D4,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d4_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Do a 60-minute deep focus block despite the busy day",
                    Description =
                        "The hardest day to protect focus time is the day you need it "
                        + "most. Block 60 minutes, close everything, do your most important work. "
                        + "If the systems hold under pressure, they will hold anywhere.",
                    PremadeGoalId = DopamineDetoxIds.W4D4,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d4_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Meditate for 15 minutes - especially important on a stressful day",
                    Description =
                        "Stress is when meditation earns its keep. The contrast "
                        + "between a chaotic day and 15 minutes of stillness is sharper than on "
                        + "calm days. This is the practice paying dividends.",
                    PremadeGoalId = DopamineDetoxIds.W4D4,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d4_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "At the end of the day, assess which rules held and which broke - adjust your contract",
                    Description =
                        "No judgment. Just data. If a rule broke under pressure, it "
                        + "needs to be redesigned or reinforced. If all rules held, your system is "
                        + "robust. Either outcome is progress.",
                    PremadeGoalId = DopamineDetoxIds.W4D4,
                    SortOrder = 4,
                },
                // ════════════════════════════════════════════════════
                // WEEK 4, DAY 5 - The Verdict (5 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d5_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Write down specifically what value each social media platform added to your life before the detox",
                    Description =
                        "Not theoretical value - actual value you experienced. Real "
                        + "connections made, useful information found, genuine entertainment "
                        + "enjoyed. Be specific. Vague answers like 'staying connected' do not "
                        + "count - connected to whom, for what purpose?",
                    PremadeGoalId = DopamineDetoxIds.W4D5,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d5_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "For each platform, honestly answer: did I miss this during the detox?",
                    Description =
                        "Not 'do I want it back' but 'did I miss it.' If you went "
                        + "three weeks without it and barely noticed, that tells you everything "
                        + "about how much actual value it was adding.",
                    PremadeGoalId = DopamineDetoxIds.W4D5,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d5_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Make a final decision for each social media platform: keep with rules, desktop only, or delete permanently",
                    Description =
                        "Three options. Keep it on your phone with strict rules. "
                        + "Move it to desktop-only access. Or delete your account entirely. Each "
                        + "platform gets one of these three. Write it down. This is your social "
                        + "media architecture going forward.",
                    PremadeGoalId = DopamineDetoxIds.W4D5,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d5_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Execute your decision - delete, move, or constrain each platform right now",
                    Description =
                        "Do not defer. Open each one, change the settings, delete the "
                        + "app, or set the limits. Decisions made but not executed are just "
                        + "intentions. Intentions without action are the reason you needed this "
                        + "detox.",
                    PremadeGoalId = DopamineDetoxIds.W4D5,
                    SortOrder = 4,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d5_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Spend 30 minutes in silence - let your mind process the last month",
                    Description =
                        "No phone. No book. No music. Sit outside, lie on your bed, "
                        + "or stare out a window. Let your default mode network process four weeks "
                        + "of change. Something will crystallize during this stillness that you "
                        + "cannot force by sitting at a desk trying to think.",
                    PremadeGoalId = DopamineDetoxIds.W4D5,
                    SortOrder = 5,
                },
                // ════════════════════════════════════════════════════
                // WEEK 4, DAY 6 - New Order (4 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d6_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Write your final technology rules - the permanent version of your usage contract",
                    Description =
                        "Revise your contract based on the stress test and social "
                        + "media decisions. This is the final version. The rules you plan to follow "
                        + "indefinitely. Print it or put it somewhere you will see it.",
                    PremadeGoalId = DopamineDetoxIds.W4D6,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d6_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Identify the three habits from this month you will continue after the goal ends",
                    Description =
                        "No-phone mornings, screen curfew, boredom sessions, reading, "
                        + "meditation, digital detox blocks. Pick the three that had the biggest "
                        + "impact and commit to continuing them as standalone habits.",
                    PremadeGoalId = DopamineDetoxIds.W4D6,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d6_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Set up your phone's home screen intentionally - only tools and essentials",
                    Description =
                        "Design your home screen like an architect. Only apps that "
                        + "serve a clear purpose. No feeds, no entertainment, no social media. "
                        + "Those live in folders or on a second page. Your home screen should be "
                        + "boring on purpose.",
                    PremadeGoalId = DopamineDetoxIds.W4D6,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d6_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Tell someone about your detox experience and what you learned",
                    Description =
                        "Putting the experience into words for another person "
                        + "consolidates it. Explain what you did, what changed, and what you plan "
                        + "to keep. Teaching is the highest form of retention.",
                    PremadeGoalId = DopamineDetoxIds.W4D6,
                    SortOrder = 3,
                },
                // ════════════════════════════════════════════════════
                // WEEK 4, DAY 7 - The Proving Ground (5 tasks)
                // ════════════════════════════════════════════════════
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d7_t1",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Check your final week's screen time average and compare it to your Day 1 baseline",
                    Description =
                        "Four data points: original baseline, Week 1 average, Week 2 "
                        + "average, and this final week. Write all four numbers down. The arc "
                        + "shows the trajectory. Even if it is not a straight line, the distance "
                        + "between start and finish is the proof.",
                    PremadeGoalId = DopamineDetoxIds.W4D7,
                    SortOrder = 0,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d7_t2",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Do a 60-minute deep focus block - your final attention test",
                    Description =
                        "Same setup as your earlier blocks. One task, no phone, no "
                        + "distractions. Track what you produce. Compare the output and focus "
                        + "quality to your first focus block in Week 2. This is your before-and-"
                        + "after proof that your attention has recovered.",
                    PremadeGoalId = DopamineDetoxIds.W4D7,
                    SortOrder = 1,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d7_t3",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Reread the sentence you wrote on Day 1 about what you wanted to be different about your attention",
                    Description =
                        "Thirty days ago you wrote one sentence about who you wanted "
                        + "to become. Read it now. How close are you? How has the answer changed? "
                        + "The gap between Day 1 and Day 30 is the measure of this entire journey.",
                    PremadeGoalId = DopamineDetoxIds.W4D7,
                    SortOrder = 2,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d7_t4",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Write a message to yourself for 6 months from now about what this month taught you",
                    Description =
                        "Future you will face moments where the old patterns try to "
                        + "return. Write what you want to remember. The hardest moment, the biggest "
                        + "surprise, the thing that made it worth it. You will reread this when "
                        + "you need it most.",
                    PremadeGoalId = DopamineDetoxIds.W4D7,
                    SortOrder = 3,
                },
                new PremadeTaskEntity
                {
                    Id = "pt_dd_w4d7_t5",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "Explore the goal library and choose your next quest - you have earned it",
                    Description =
                        "Thirty days. Four dungeons cleared. Four soldiers battle-"
                        + "hardened. A brain that works differently than it did a month ago. This "
                        + "was the hardest goal in the library and you finished it. Pick your next "
                        + "direction and keep building.",
                    PremadeGoalId = DopamineDetoxIds.W4D7,
                    SortOrder = 4,
                }
            );
    }
}
