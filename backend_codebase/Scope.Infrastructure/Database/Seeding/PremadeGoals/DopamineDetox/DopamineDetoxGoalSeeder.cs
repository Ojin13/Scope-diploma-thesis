using Microsoft.EntityFrameworkCore;
using Scope.Domain.Entities.Goals;
using Scope.Domain.Entities.TimePeriods;
using Scope.Infrastructure.Entities.Goals;

namespace Scope.Infrastructure.Database.Seeding.PremadeGoals.DopamineDetox;

public static class DopamineDetoxGoalSeeder
{
    private static readonly DateTime Ts = DateTime.UnixEpoch;

    public static void SeedDopamineDetoxGoals(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeGoalEntity>()
            .HasData(
                // ════════════════════════════════════════════════════
                // ROOT CONTAINER
                // ════════════════════════════════════════════════════
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.Root,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Dopamine Detox",
                    Description =
                        "Thirty days to reclaim your attention from the pull of constant "
                        + "stimulation. This is not about willpower - it is about systematically "
                        + "rewiring how your brain responds to boredom, discomfort, and idle time. "
                        + "Each week strips away another layer of compulsive behavior and replaces "
                        + "it with something real. By the end you will have hard proof that your "
                        + "focus, mood, and sense of control have fundamentally changed. This is "
                        + "the hardest goal in the library. It is also the one with the highest "
                        + "return.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Week,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ImagePath = "lib/app/assets/images/goals/goal_dopamine.png",
                    TimePeriodOffset = 0,
                    SortOrder = 0,
                    NumberOfUsers = 0,
                },
                // ════════════════════════════════════════════════════
                // WEEK 1: DETACHMENT
                // ════════════════════════════════════════════════════
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W1,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Detachment",
                    Description =
                        "This week you measure the damage and take your first real actions "
                        + "to interrupt the cycle. You will track every compulsive phone pickup, "
                        + "identify your specific triggers, and start replacing automatic "
                        + "stimulation with deliberate alternatives. It will feel uncomfortable "
                        + "almost immediately - that discomfort is the signal that the "
                        + "intervention is working. Your habits this week train soldiers that will "
                        + "fight for you in the first dungeon.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Week,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = false,
                    ImagePath = "lib/app/assets/images/goals/goal_detachment.png",
                    ParentPremadeGoalId = DopamineDetoxIds.Root,
                    TimePeriodOffset = 0,
                    SortOrder = 0,
                    PremadeDungeonId = DopamineDetoxIds.DungeonScrollPit,
                    NumberOfUsers = 0,
                },
                // Week 1 Day Containers
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W1D1,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Ground Zero",
                    Description =
                        "Measure the damage, strip the first layer, and declare the terms. "
                        + "By the end of today your phone will already be different.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W1,
                    TimePeriodOffset = 0,
                    SortOrder = 0,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W1D2,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Recon",
                    Description =
                        "Identify the specific moments and emotions that trigger compulsive "
                        + "phone use. You cannot change what you cannot see.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W1,
                    TimePeriodOffset = 1,
                    SortOrder = 1,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W1D3,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "First Silence",
                    Description =
                        "Your first extended screen-free block. Face the discomfort directly "
                        + "and notice what happens on the other side of it.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W1,
                    TimePeriodOffset = 2,
                    SortOrder = 2,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W1D4,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Arsenal",
                    Description =
                        "Build your list of screen-free alternatives. You cannot remove a "
                        + "behavior without replacing it.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W1,
                    TimePeriodOffset = 3,
                    SortOrder = 3,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W1D5,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Dark Mode",
                    Description =
                        "Your first fully screen-free evening. Replace the entire "
                        + "post-dinner window with analog alternatives.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W1,
                    TimePeriodOffset = 4,
                    SortOrder = 4,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W1D6,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Long Quiet",
                    Description =
                        "Extend your screen-free window. Push into the discomfort zone and "
                        + "practice sitting with nothing to do.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W1,
                    TimePeriodOffset = 5,
                    SortOrder = 5,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W1D7,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Field Report",
                    Description =
                        "Review everything from this week. Identify what is working and "
                        + "what your brain is still fighting.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W1,
                    TimePeriodOffset = 6,
                    SortOrder = 6,
                    NumberOfUsers = 0,
                },
                // ════════════════════════════════════════════════════
                // WEEK 2: THE WASTELAND
                // ════════════════════════════════════════════════════
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W2,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Wasteland",
                    Description =
                        "You stripped away the easy defaults last week. Now you train the "
                        + "skill that makes everything else possible - the ability to be bored "
                        + "without reaching for stimulation. Each day extends your tolerance. "
                        + "Morning routines go screen-free. Focus blocks get longer. Social time "
                        + "goes phoneless. By the end of this week, you should be able to sit with "
                        + "nothing for 20 minutes without crawling out of your skin. That is a "
                        + "superpower most people will never develop.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Week,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = false,
                    ImagePath = "lib/app/assets/images/goals/goal_wasteland.png",
                    ParentPremadeGoalId = DopamineDetoxIds.Root,
                    TimePeriodOffset = 1,
                    SortOrder = 1,
                    PremadeDungeonId = DopamineDetoxIds.DungeonFeed,
                    NumberOfUsers = 0,
                },
                // Week 2 Day Containers
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W2D1,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Dawn Patrol",
                    Description =
                        "Start the day on your own terms. No screens for the first 60 "
                        + "minutes after waking.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W2,
                    TimePeriodOffset = 0,
                    SortOrder = 0,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W2D2,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Sit",
                    Description =
                        "Extend your ability to sit with nothing. Twenty minutes with no "
                        + "input, no activity, no escape.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W2,
                    TimePeriodOffset = 1,
                    SortOrder = 1,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W2D3,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "No Man's Land",
                    Description =
                        "Take back the in-between moments. Commutes, waiting rooms, and "
                        + "queues become practice grounds.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W2,
                    TimePeriodOffset = 2,
                    SortOrder = 2,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W2D4,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Locked In",
                    Description =
                        "Your longest focus block yet. Test what your attention can do now "
                        + "that it has been recovering for almost two weeks.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W2,
                    TimePeriodOffset = 3,
                    SortOrder = 3,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W2D5,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Open Channel",
                    Description =
                        "Have a real conversation without any device present. Reconnect "
                        + "with what undistracted human interaction feels like.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W2,
                    TimePeriodOffset = 4,
                    SortOrder = 4,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W2D6,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Lights Out",
                    Description =
                        "Second full screen-free evening. This time you know the playbook "
                        + "- execute it and extend it.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W2,
                    TimePeriodOffset = 5,
                    SortOrder = 5,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W2D7,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Midpoint",
                    Description =
                        "You are halfway through the hardest goal in the library. Take "
                        + "stock of what has changed and prepare for the crucible.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W2,
                    TimePeriodOffset = 6,
                    SortOrder = 6,
                    NumberOfUsers = 0,
                },
                // ════════════════════════════════════════════════════
                // WEEK 3: THE CRUCIBLE
                // ════════════════════════════════════════════════════
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W3,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Crucible",
                    Description =
                        "This is the hardest week. You have spent two weeks building "
                        + "tolerance. Now you push into genuinely uncomfortable territory. Extended "
                        + "periods of minimal stimulation. Full mornings and evenings without "
                        + "screens. A day designed to simulate monastic simplicity. This is where "
                        + "most people would quit. It is also where the deepest neurological "
                        + "recalibration happens. Anna Lembke\u2019s research shows that the third and "
                        + "fourth weeks of abstinence are when the brain\u2019s reward system completes "
                        + "its reset. Push through and you will come out the other side with a "
                        + "fundamentally different baseline.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Week,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = false,
                    ImagePath = "lib/app/assets/images/goals/goal_crucible.png",
                    ParentPremadeGoalId = DopamineDetoxIds.Root,
                    TimePeriodOffset = 2,
                    SortOrder = 2,
                    PremadeDungeonId = DopamineDetoxIds.DungeonVoid,
                    NumberOfUsers = 0,
                },
                // Week 3 Day Containers
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W3D1,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Severed Line",
                    Description =
                        "Extend the morning screen-free window to 90 minutes. Add "
                        + "meditation to the routine.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W3,
                    TimePeriodOffset = 0,
                    SortOrder = 0,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W3D2,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Endurance Test",
                    Description =
                        "Push your sustained attention to a new personal record. Test what "
                        + "your recalibrating brain can do.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W3,
                    TimePeriodOffset = 1,
                    SortOrder = 1,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W3D3,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Monastery Day",
                    Description =
                        "A day of deliberate simplicity. Use your phone only for calls and "
                        + "navigation. Everything else is analog.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W3,
                    TimePeriodOffset = 2,
                    SortOrder = 2,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W3D4,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Restoration",
                    Description =
                        "Use nature as an attention restoration tool. Extended time "
                        + "outdoors without any technology.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W3,
                    TimePeriodOffset = 3,
                    SortOrder = 3,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W3D5,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Forge",
                    Description =
                        "Channel the empty space into something creative. Discover what "
                        + "your mind produces when there is nothing to consume.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W3,
                    TimePeriodOffset = 4,
                    SortOrder = 4,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W3D6,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Long March",
                    Description =
                        "Twelve consecutive hours without your phone. The peak challenge "
                        + "of the entire goal.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W3,
                    TimePeriodOffset = 5,
                    SortOrder = 5,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W3D7,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "After Action",
                    Description =
                        "The hardest week is behind you. Assess what changed and prepare "
                        + "for the final phase - intentional reintroduction.",
                    Difficulty = 5,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W3,
                    TimePeriodOffset = 6,
                    SortOrder = 6,
                    NumberOfUsers = 0,
                },
                // ════════════════════════════════════════════════════
                // WEEK 4: RECLAMATION
                // ════════════════════════════════════════════════════
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W4,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Reclamation",
                    Description =
                        "The reset is nearly complete. This week you rebuild your digital "
                        + "life intentionally - bringing back only what genuinely serves you and "
                        + "leaving the rest behind. This is not about going back to how things were "
                        + "with a few tweaks. It is about designing a new relationship with "
                        + "technology from scratch, using everything you learned about yourself "
                        + "over the past three weeks. You decide what earns a place in your life. "
                        + "Everything else stays deleted.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Week,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = false,
                    ImagePath = "lib/app/assets/images/goals/goal_reclamation.png",
                    ParentPremadeGoalId = DopamineDetoxIds.Root,
                    TimePeriodOffset = 3,
                    SortOrder = 3,
                    PremadeDungeonId = DopamineDetoxIds.DungeonAlgorithm,
                    NumberOfUsers = 0,
                },
                // Week 4 Day Containers
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W4D1,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Salvage",
                    Description =
                        "Audit every app, platform, and digital habit you had before the "
                        + "detox. Decide what earns its way back.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W4,
                    TimePeriodOffset = 0,
                    SortOrder = 0,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W4D2,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "First Contact",
                    Description =
                        "Bring back one tool from your list. Use it with rules and notice "
                        + "how it feels with a reset brain.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W4,
                    TimePeriodOffset = 1,
                    SortOrder = 1,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W4D3,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Terms of Engagement",
                    Description =
                        "Formalize the rules for your new digital life. Write a contract "
                        + "with yourself that defines how technology fits in.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W4,
                    TimePeriodOffset = 2,
                    SortOrder = 2,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W4D4,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Trial by Fire",
                    Description =
                        "Test your new rules under pressure. A busy, stressful day "
                        + "reveals whether your systems hold.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W4,
                    TimePeriodOffset = 3,
                    SortOrder = 3,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W4D5,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Verdict",
                    Description =
                        "The biggest decision of the detox: what role does social media "
                        + "play in your life going forward?",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W4,
                    TimePeriodOffset = 4,
                    SortOrder = 4,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W4D6,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "New Order",
                    Description =
                        "Solidify the permanent changes. Lock in the rules, habits, and "
                        + "systems that will outlast this goal.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W4,
                    TimePeriodOffset = 5,
                    SortOrder = 5,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = DopamineDetoxIds.W4D7,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Proving Ground",
                    Description =
                        "Thirty days complete. Compare everything, measure the change, "
                        + "and choose what comes next.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Mindfulness,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = DopamineDetoxIds.W4,
                    TimePeriodOffset = 6,
                    SortOrder = 6,
                    NumberOfUsers = 0,
                }
            );
    }
}
