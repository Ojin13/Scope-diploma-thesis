using Microsoft.EntityFrameworkCore;
using Scope.Domain.Entities.Goals;
using Scope.Domain.Entities.TimePeriods;
using Scope.Infrastructure.Entities.Goals;

namespace Scope.Infrastructure.Database.Seeding.PremadeGoals.Awakening;

public static class AwakeningGoalSeeder
{
    private static readonly DateTime Ts = DateTime.UnixEpoch;

    public static void SeedAwakeningGoals(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeGoalEntity>()
            .HasData(
                // ════════════════════════════════════════════════════
                // ROOT CONTAINER
                // ════════════════════════════════════════════════════
                new PremadeGoalEntity
                {
                    Id = AwakeningIds.Root,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Awakening",
                    Description =
                        "Two weeks to get a clear read on where you stand and start "
                        + "building from there. Every day mixes measuring and doing - you collect "
                        + "real data on your time, body, focus, and connections, then immediately "
                        + "act on it. Think of this as your starting zone. By the end you will "
                        + "have hard numbers, real progress, and a clear direction for what to "
                        + "level up next.",
                    Difficulty = 2,
                    TimePeriodType = TimePeriodType.Week,
                    CategoryType = GoalCategoryType.Health,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ImagePath = "lib/app/assets/images/goals/goal_awakening.png",
                    TimePeriodOffset = 0,
                    SortOrder = 0,
                    NumberOfUsers = 0,
                },
                // ═══════════════════════════════════════════════���════
                // WEEK 1: RECON
                // ════════════════════════════════════════════════════
                new PremadeGoalEntity
                {
                    Id = AwakeningIds.W1,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Recon",
                    Description =
                        "This week you check your stats. Screen time, physical capacity, "
                        + "time allocation, focus, social connections - measured honestly for the first "
                        + "time. But this is not just an audit. Every day you measure something and "
                        + "then take action on it. Your habits are also training soldiers that will "
                        + "fight for you in this week\u2019s dungeon. By the end you will have a full "
                        + "baseline, real progress, and your first battle behind you.",
                    Difficulty = 2,
                    TimePeriodType = TimePeriodType.Week,
                    CategoryType = GoalCategoryType.Health,
                    AllowUnorderedCompletion = false,
                    IsContainer = false,
                    ImagePath = "lib/app/assets/images/goals/goal_recon.png",
                    ParentPremadeGoalId = AwakeningIds.Root,
                    TimePeriodOffset = 0,
                    SortOrder = 0,
                    PremadeDungeonId = AwakeningIds.DungeonFog,
                    NumberOfUsers = 0,
                },
                // Week 1 Day Containers
                new PremadeGoalEntity
                {
                    Id = AwakeningIds.W1D1,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "First Light",
                    Description =
                        "Define where you are headed, set your commitments, and establish "
                        + "your first baseline. Everything starts here.",
                    Difficulty = 2,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Health,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = AwakeningIds.W1,
                    TimePeriodOffset = 0,
                    SortOrder = 0,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = AwakeningIds.W1D2,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Breaking Static",
                    Description =
                        "Get your body moving and notice how it changes your energy. "
                        + "Start building your movement preference list.",
                    Difficulty = 2,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Health,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = AwakeningIds.W1,
                    TimePeriodOffset = 1,
                    SortOrder = 1,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = AwakeningIds.W1D3,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Signal and Noise",
                    Description =
                        "Audit your screen time, take your first action to reclaim "
                        + "attention, and test your focus baseline.",
                    Difficulty = 2,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Health,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = AwakeningIds.W1,
                    TimePeriodOffset = 2,
                    SortOrder = 2,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = AwakeningIds.W1D4,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Open Channel",
                    Description =
                        "Reach out to someone and have a real conversation. Small "
                        + "social actions have outsized effects.",
                    Difficulty = 2,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Health,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = AwakeningIds.W1,
                    TimePeriodOffset = 3,
                    SortOrder = 3,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = AwakeningIds.W1D5,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Inner Compass",
                    Description =
                        "Track your energy and mood throughout the day. Start noticing "
                        + "the connection between what you do and how you feel.",
                    Difficulty = 2,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Health,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = AwakeningIds.W1,
                    TimePeriodOffset = 4,
                    SortOrder = 4,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = AwakeningIds.W1D6,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Lock In",
                    Description =
                        "Push your focus further with a longer session and your "
                        + "distraction countermeasure. Audit how you spend your time.",
                    Difficulty = 2,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Health,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = AwakeningIds.W1,
                    TimePeriodOffset = 5,
                    SortOrder = 5,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = AwakeningIds.W1D7,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Field Report",
                    Description =
                        "Review everything you collected this week. Identify your "
                        + "biggest lever for change heading into Week 2.",
                    Difficulty = 2,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Health,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = AwakeningIds.W1,
                    TimePeriodOffset = 6,
                    SortOrder = 6,
                    NumberOfUsers = 0,
                },
                // ════════════════════════════��═══════════════════════
                // WEEK 2: THE BUILD
                // ════════════════════════════════════════════════════
                new PremadeGoalEntity
                {
                    Id = AwakeningIds.W2,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Build",
                    Description =
                        "You have the data. Now you build systems. Each day takes "
                        + "something you measured last week and turns it into a repeatable action. "
                        + "Morning structure, focus blocks, digital boundaries, stretching, social "
                        + "commitments. Think of this as assembling your first real toolkit - both "
                        + "for your daily routine and for your full soldier formation heading into "
                        + "the final dungeon.",
                    Difficulty = 3,
                    TimePeriodType = TimePeriodType.Week,
                    CategoryType = GoalCategoryType.Health,
                    AllowUnorderedCompletion = false,
                    IsContainer = false,
                    ImagePath = "lib/app/assets/images/goals/goal_the_build.png",
                    ParentPremadeGoalId = AwakeningIds.Root,
                    TimePeriodOffset = 1,
                    SortOrder = 1,
                    PremadeDungeonId = AwakeningIds.DungeonHaze,
                    NumberOfUsers = 0,
                },
                // Week 2 Day Containers
                new PremadeGoalEntity
                {
                    Id = AwakeningIds.W2D1,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Base Camp",
                    Description =
                        "Build your morning routine, set your first priority, and "
                        + "reclaim your notifications. Your daily system starts here.",
                    Difficulty = 3,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Health,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = AwakeningIds.W2,
                    TimePeriodOffset = 0,
                    SortOrder = 0,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = AwakeningIds.W2D2,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Raise the Bar",
                    Description =
                        "Test your morning sequence, push harder on exercise, and "
                        + "run the plan-execute cycle for the first time.",
                    Difficulty = 3,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Health,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = AwakeningIds.W2,
                    TimePeriodOffset = 1,
                    SortOrder = 1,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = AwakeningIds.W2D3,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Signal Boost",
                    Description =
                        "Set hard limits on your time-sink apps and compare your "
                        + "screen time to Week 1. See if the changes are working.",
                    Difficulty = 3,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Health,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = AwakeningIds.W2,
                    TimePeriodOffset = 2,
                    SortOrder = 2,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = AwakeningIds.W2D4,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Long Focus",
                    Description =
                        "Your longest focus block yet. Plan it, execute it, and "
                        + "compare your focus growth since Day 3 of Week 1.",
                    Difficulty = 3,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Health,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = AwakeningIds.W2,
                    TimePeriodOffset = 3,
                    SortOrder = 3,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = AwakeningIds.W2D5,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "New Terrain",
                    Description =
                        "Spend 20 minutes on something you have been putting off. "
                        + "Prove that starting is the actual hard part.",
                    Difficulty = 3,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Health,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = AwakeningIds.W2,
                    TimePeriodOffset = 4,
                    SortOrder = 4,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = AwakeningIds.W2D6,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Rally Point",
                    Description =
                        "Follow up on your Week 1 outreach, make real plans to see "
                        + "someone, and do something for someone else.",
                    Difficulty = 3,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Health,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = AwakeningIds.W2,
                    TimePeriodOffset = 5,
                    SortOrder = 5,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = AwakeningIds.W2D7,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Proving Ground",
                    Description =
                        "Retest your push-ups, compare your screen time, reread your "
                        + "Day 1 commitments, and choose what comes next.",
                    Difficulty = 3,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Health,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = AwakeningIds.W2,
                    TimePeriodOffset = 6,
                    SortOrder = 6,
                    NumberOfUsers = 0,
                }
            );
    }
}
