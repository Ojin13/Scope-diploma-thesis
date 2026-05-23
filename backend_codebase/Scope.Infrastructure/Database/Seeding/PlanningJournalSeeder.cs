using System.Text.Json;
using Microsoft.EntityFrameworkCore;
using Scope.Infrastructure.Entities.Journal;

namespace Scope.Infrastructure.Database.Seeding;

public static class PlanningJournalSeeder
{
    private static readonly DateTime Ts = DateTime.UnixEpoch;

    private static string EncodeQuestions(params string[] questions) =>
        JsonSerializer.Serialize(questions);

    private static string EncodeTimePeriodTypes(params string[] types) =>
        JsonSerializer.Serialize(types);

    public static void SeedPlanningJournals(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<GuidedJournalQuestionSetEntity>()
            .HasData(
                // DAILY PLANNING (7 Variations)

                // 1. Focus & Action
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_daily_planning",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Focus & Action",
                    Questions = EncodeQuestions(
                        "What is the single most important thing you want to accomplish today?",
                        "What might get in your way, and how will you handle it if it does?",
                        "How do you want to feel by the end of today?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("day"),
                    IsForPlanning = true,
                    IsForReflection = false,
                },
                // 2. Energy & Vitality
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_daily_planning_energy",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Energy & Vitality",
                    Questions = EncodeQuestions(
                        "How is your energy level right now, and what does that tell you about how to approach today?",
                        "What is the most demanding thing on your plate today - when will you tackle it relative to your energy?",
                        "What will you do today to recharge or take care of yourself, even briefly?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("day"),
                    IsForPlanning = true,
                    IsForReflection = false,
                },
                // 3. Values & Purpose
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_daily_planning_values",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Values & Purpose",
                    Questions = EncodeQuestions(
                        "What matters most to you right now in this season of your life?",
                        "What is one thing you could do today that your future self would thank you for?",
                        "What do you want to bring to the people you interact with today?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("day"),
                    IsForPlanning = true,
                    IsForReflection = false,
                },
                // 4. Learning & Challenge
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_daily_planning_growth",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Learning & Challenge",
                    Questions = EncodeQuestions(
                        "What is something difficult or uncomfortable you are willing to take on today?",
                        "What skill or area of knowledge could you develop today, even slightly?",
                        "What would \u201cgood enough\u201d look like today - where can you release perfectionism?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("day"),
                    IsForPlanning = true,
                    IsForReflection = false,
                },
                // 5. Connection & Contribution
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_daily_planning_connection",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Connection & Contribution",
                    Questions = EncodeQuestions(
                        "Who are the people you will spend time with or interact with today?",
                        "How can you be fully present with someone today, even for a few minutes?",
                        "Is there someone who could use your encouragement, help, or attention today?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("day"),
                    IsForPlanning = true,
                    IsForReflection = false,
                },
                // 6. Mindful Presence
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_daily_planning_presence",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Mindful Presence",
                    Questions = EncodeQuestions(
                        "Before you plan anything - how are you feeling right now, honestly?",
                        "What do you need today that you might not get unless you intentionally make space for it?",
                        "What is one moment today where you want to be fully present rather than rushing through?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("day"),
                    IsForPlanning = true,
                    IsForReflection = false,
                },
                // 7. Strengths & Momentum
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_daily_planning_momentum",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Strengths & Momentum",
                    Questions = EncodeQuestions(
                        "What recent progress, however small, can you build on today?",
                        "What personal strengths will serve you well today?",
                        "What is one small win you can aim for early in the day to build momentum?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("day"),
                    IsForPlanning = true,
                    IsForReflection = false,
                },
                // WEEKLY PLANNING (5 Variations)

                // 8. Outcomes & Balance
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_weekly_planning",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Outcomes & Balance",
                    Questions = EncodeQuestions(
                        "What are the key outcomes you want to achieve this week?",
                        "Which of your ongoing goals or projects will you focus on this week?",
                        "What is one thing you\u2019ve been putting off that you could make progress on this week?",
                        "What does a balanced week look like for you - how will you make room for rest or things you enjoy?",
                        "Is there anyone you want to connect with or support this week?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("week"),
                    IsForPlanning = true,
                    IsForReflection = false,
                },
                // 9. Energy Allocation
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_weekly_planning_energy",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Energy Allocation",
                    Questions = EncodeQuestions(
                        "Looking at the week ahead, which days or blocks feel most demanding?",
                        "Where in the week will you protect time for deep, focused work on what matters most?",
                        "What drains you that you could reduce, delegate, or handle differently this week?",
                        "How will you recover and recharge throughout the week - what does rest look like for you?",
                        "What is one thing you want to do this week purely because you enjoy it?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("week"),
                    IsForPlanning = true,
                    IsForReflection = false,
                },
                // 10. Priorities & Boundaries
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_weekly_planning_boundaries",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Priorities & Boundaries",
                    Questions = EncodeQuestions(
                        "If you could only accomplish three things this week, what would they be?",
                        "What will you say no to or deprioritize this week to protect what matters?",
                        "What boundary do you need to set or reinforce this week - with others or with yourself?",
                        "What would \u201cenough\u201d look like this week? How will you know when to stop?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("week"),
                    IsForPlanning = true,
                    IsForReflection = false,
                },
                // 11. Skills & Stretch
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_weekly_planning_growth",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Skills & Stretch",
                    Questions = EncodeQuestions(
                        "What skill or capability do you want to develop or practice this week?",
                        "Where is the edge of your comfort zone this week - what would stretch you?",
                        "Who could you learn from this week, and how might you create that opportunity?",
                        "What would make this a week of meaningful progress, not just busy activity?",
                        "How will you approach setbacks or frustrations if they arise this week?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("week"),
                    IsForPlanning = true,
                    IsForReflection = false,
                },
                // 12. Holistic Well-being
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_weekly_planning_wellbeing",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Holistic Well-being",
                    Questions = EncodeQuestions(
                        "How are you doing - physically, emotionally, and mentally - heading into this week?",
                        "What does your body need this week that you\u2019ve been neglecting?",
                        "What relationship or connection deserves your attention this week?",
                        "What would bring you a sense of accomplishment this week?",
                        "What would bring you a sense of joy or play this week?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("week"),
                    IsForPlanning = true,
                    IsForReflection = false,
                },
                // MONTHLY PLANNING (3 Variations)

                // 13. Theme & Goals
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_monthly_planning",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Theme & Goals",
                    Questions = EncodeQuestions(
                        "What do you want this month to be about? What theme or focus feels right?",
                        "What are the most important goals or milestones you want to reach by the end of this month?",
                        "What habits or routines do you want to build, maintain, or let go of this month?",
                        "What potential challenges do you foresee, and what is your plan for navigating them?",
                        "What is one area of your life that has been neglected and deserves more attention this month?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("month"),
                    IsForPlanning = true,
                    IsForReflection = false,
                },
                // 14. Identity & Experiments
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_monthly_planning_identity",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Identity & Experiments",
                    Questions = EncodeQuestions(
                        "Who are you becoming? What kind of person do you want to show up as this month?",
                        "What is one new behavior, approach, or mindset you want to experiment with this month?",
                        "What would it look like to take better care of yourself this month than you did last month?",
                        "What will you measure your month by - what does a successful month look like beyond just tasks completed?",
                        "What are you curious about right now, and how could you explore that this month?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("month"),
                    IsForPlanning = true,
                    IsForReflection = false,
                },
                // 15. Renewal & Recalibration
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_monthly_planning_renewal",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Renewal & Recalibration",
                    Questions = EncodeQuestions(
                        "What is working well in your life right now that you want to protect and continue?",
                        "What feels off or out of alignment, and what would it take to adjust?",
                        "What commitments or responsibilities are weighing on you - can any be renegotiated, reduced, or released?",
                        "Where do you need more margin, space, or breathing room this month?",
                        "What is one thing you want to do this month that is just for you - not productive, not for anyone else?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("month"),
                    IsForPlanning = true,
                    IsForReflection = false,
                },
                // YEARLY PLANNING (2 Variations)

                // 16. Vision & Identity
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_yearly_planning",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Vision & Identity",
                    Questions = EncodeQuestions(
                        "When you imagine yourself at the end of this year, what kind of person do you want to have become?",
                        "What are the most meaningful goals you want to pursue this year, and why do they matter to you?",
                        "What areas of your life - career, health, relationships, personal growth - need the most attention this year?",
                        "What beliefs, habits, or patterns from the past do you want to leave behind this year?",
                        "What will you do to stay connected to these intentions as the year unfolds?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("year"),
                    IsForPlanning = true,
                    IsForReflection = false,
                },
                // 17. Legacy & Contribution
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_yearly_planning_legacy",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Legacy & Contribution",
                    Questions = EncodeQuestions(
                        "What do you want this year to mean when you look back on it years from now?",
                        "What impact do you want to have on the people and communities around you this year?",
                        "What is the most important thing you could invest in this year - something that will compound over time?",
                        "What fears or doubts might hold you back this year, and how do you want to relate to them?",
                        "If you wrote a letter to yourself to open next year, what would you want it to say about how you lived this year?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("year"),
                    IsForPlanning = true,
                    IsForReflection = false,
                }
            );
    }
}
