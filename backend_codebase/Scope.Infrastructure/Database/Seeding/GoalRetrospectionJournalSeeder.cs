using System.Text.Json;
using Microsoft.EntityFrameworkCore;
using Scope.Domain.Entities.Journal;
using Scope.Infrastructure.Entities.Journal;

namespace Scope.Infrastructure.Database.Seeding;

public static class GoalRetrospectionJournalSeeder
{
    private static readonly DateTime Ts = DateTime.UnixEpoch;

    private static string EncodeQuestions(params string[] questions) =>
        JsonSerializer.Serialize(questions);

    private static string EncodeTimePeriodTypes(params string[] types) =>
        JsonSerializer.Serialize(types);

    public static void SeedGoalRetrospectionJournals(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<GuidedJournalQuestionSetEntity>()
            .HasData(
                // GOAL-SPECIFIC WEEKLY RETROSPECTION (3 Variations)
                // Placeholder questions - real content to be designed later.

                // 35. Goal Progress Check-in
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_goal_weekly_progress",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Goal Progress Check-in",
                    Questions = EncodeQuestions(
                        "What specific actions did you take toward this goal this week?",
                        "How much progress did you make compared to what you planned?",
                        "What is one thing that went better than expected in pursuing this goal?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("week"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.GoalProgress,
                },
                // 36. Goal Obstacle Analysis
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_goal_weekly_obstacles",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Goal Obstacle Analysis",
                    Questions = EncodeQuestions(
                        "What obstacles or challenges did you face with this goal this week?",
                        "What prevented you from making more progress, and what could you do differently?",
                        "Did you need any resources, support, or knowledge that you did not have?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("week"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.GoalProgress,
                },
                // 37. Goal Momentum & Motivation
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_goal_weekly_momentum",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Goal Momentum & Motivation",
                    Questions = EncodeQuestions(
                        "On a scale of 1 to 10, how motivated do you feel about this goal right now? What is driving that number?",
                        "What keeps you going when working toward this goal feels hard?",
                        "What is one small win from this week that you can build on next week?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("week"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.GoalProgress,
                },
                // GOAL-SPECIFIC MONTHLY RETROSPECTION (2 Variations)
                // Placeholder questions - real content to be designed later.

                // 38. Goal Milestone Review
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_goal_monthly_milestones",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Goal Milestone Review",
                    Questions = EncodeQuestions(
                        "Looking back at this month, what milestones or key results did you achieve toward this goal?",
                        "How does your current progress compare to where you expected to be?",
                        "What has been your biggest accomplishment related to this goal this month?",
                        "What have you learned about yourself through pursuing this goal?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("month"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.GoalProgress,
                },
                // 39. Goal Strategy & Adaptation
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_goal_monthly_strategy",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Goal Strategy & Adaptation",
                    Questions = EncodeQuestions(
                        "Is your current approach to this goal working? What evidence supports your answer?",
                        "What adjustments to your strategy, habits, or routines would accelerate your progress?",
                        "Are there any aspects of this goal that need to be redefined or broken down differently?",
                        "What will you commit to doing differently next month to move closer to this goal?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("month"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.GoalProgress,
                }
            );
    }
}
