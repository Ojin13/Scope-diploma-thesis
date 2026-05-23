using System.Text.Json;
using Microsoft.EntityFrameworkCore;
using Scope.Domain.Entities.Journal;
using Scope.Infrastructure.Entities.Journal;

namespace Scope.Infrastructure.Database.Seeding;

public static class RetrospectionJournalSeeder
{
    private static readonly DateTime Ts = DateTime.UnixEpoch;

    private static string EncodeQuestions(params string[] questions) =>
        JsonSerializer.Serialize(questions);

    private static string EncodeTimePeriodTypes(params string[] types) =>
        JsonSerializer.Serialize(types);

    public static void SeedRetrospectionJournals(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<GuidedJournalQuestionSetEntity>()
            .HasData(
                // DAILY RETROSPECTION (7 Variations)

                // 18. Wins & Closure
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_daily_retrospection",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Wins & Closure",
                    Questions = EncodeQuestions(
                        "What went well today, and what made it possible?",
                        "What was the most challenging part of your day, and how did you handle it?",
                        "Is there anything left unfinished that is on your mind? Write it down to let it go for now."
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("day"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.General,
                },
                // 19. Gratitude & Savoring
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_daily_retrospection_gratitude",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Gratitude & Savoring",
                    Questions = EncodeQuestions(
                        "What are three things from today - big or small - that you are grateful for?",
                        "What was the best moment of your day? Describe it in enough detail to relive it briefly.",
                        "Who made a positive difference in your day, and what did they do?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("day"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.General,
                },
                // 20. Emotional Landscape
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_daily_retrospection_emotions",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Emotional Landscape",
                    Questions = EncodeQuestions(
                        "What emotions showed up most strongly for you today?",
                        "Was there a moment when you felt stressed, frustrated, or overwhelmed? What was happening?",
                        "What is one thing you could do to take care of yourself right now, before the day ends?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("day"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.General,
                },
                // 21. Lessons & Adaptation
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_daily_retrospection_growth",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Lessons & Adaptation",
                    Questions = EncodeQuestions(
                        "What did you try today that was new, difficult, or outside your comfort zone?",
                        "What did today teach you - about your work, your habits, or yourself?",
                        "What is one small adjustment you want to carry into tomorrow?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("day"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.General,
                },
                // 22. Body & Presence
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_daily_retrospection_body",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Body & Presence",
                    Questions = EncodeQuestions(
                        "How does your body feel right now? Where are you holding tension, tiredness, or comfort?",
                        "When were you most present today - fully engaged in what you were doing?",
                        "What does your body need from you before you go to sleep tonight?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("day"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.General,
                },
                // 23. Interactions & Belonging
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_daily_retrospection_connection",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Interactions & Belonging",
                    Questions = EncodeQuestions(
                        "Who did you interact with today, and how did those interactions feel?",
                        "Did you feel seen, heard, or appreciated by anyone today? What happened?",
                        "Was there an interaction that felt difficult or left something unresolved?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("day"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.General,
                },
                // 24. Meaning & Contribution
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_daily_retrospection_meaning",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Meaning & Contribution",
                    Questions = EncodeQuestions(
                        "What felt meaningful about today, even in small or ordinary moments?",
                        "How did you contribute to someone else\u2019s well-being or progress today?",
                        "As you close this day, what is one word or phrase that captures its essence?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("day"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.General,
                },
                // WEEKLY RETROSPECTION (5 Variations)

                // 25. Progress & Alignment
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_weekly_retrospection",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Progress & Alignment",
                    Questions = EncodeQuestions(
                        "What were your biggest wins or moments of progress this week?",
                        "What didn\u2019t go as planned, and what can you take away from it?",
                        "When did you feel most energized this week, and when did you feel most drained?",
                        "How well did your actions this week align with what actually matters to you?",
                        "What is one thing you want to do differently next week?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("week"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.General,
                },
                // 26. Patterns & Habits
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_weekly_retrospection_patterns",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Patterns & Habits",
                    Questions = EncodeQuestions(
                        "What habits or routines served you well this week?",
                        "What patterns did you notice that are not serving you - things you keep doing even though they don\u2019t help?",
                        "What triggered your best and worst moments this week?",
                        "What is one habit you want to strengthen or introduce, and what small step would start it?",
                        "Looking at your week overall, what would you rate your satisfaction and why?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("week"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.General,
                },
                // 27. Emotional Terrain
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_weekly_retrospection_emotional",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Emotional Terrain",
                    Questions = EncodeQuestions(
                        "What was the emotional tone of this week - if it had a color or weather, what would it be?",
                        "When did you feel most like yourself this week?",
                        "What caused you stress or worry, and how did you cope with it?",
                        "What brought you unexpected joy, relief, or comfort?",
                        "What do you need emotionally heading into next week?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("week"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.General,
                },
                // 28. Relationships & Support
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_weekly_retrospection_relationships",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Relationships & Support",
                    Questions = EncodeQuestions(
                        "Which relationships got your best attention this week, and which were neglected?",
                        "What is the most meaningful conversation you had this week?",
                        "Did you ask for or receive help this week? How did that feel?",
                        "Is there any unspoken tension or appreciation you are carrying from this week?",
                        "Who do you want to prioritize connecting with next week?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("week"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.General,
                },
                // 29. Effectiveness & Systems
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_weekly_retrospection_effectiveness",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Effectiveness & Systems",
                    Questions = EncodeQuestions(
                        "What did you accomplish this week that moved your goals meaningfully forward?",
                        "Where did you spend time that, in hindsight, was not worth it?",
                        "What systems, tools, or routines helped you be effective this week?",
                        "What felt harder than it should have been - is there a way to make it easier next time?",
                        "What is the most important lesson from this week that you don\u2019t want to forget?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("week"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.General,
                },
                // MONTHLY RETROSPECTION (3 Variations)

                // 30. Pride & Wisdom
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_monthly_retrospection",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Pride & Wisdom",
                    Questions = EncodeQuestions(
                        "What are you most proud of from this past month?",
                        "What goals or intentions did you set at the start of the month, and how did they play out?",
                        "What surprised you this month - something unexpected that happened or something you learned about yourself?",
                        "What relationships or connections were meaningful to you this month?",
                        "If you could give your beginning-of-the-month self one piece of advice, what would it be?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("month"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.General,
                },
                // 31. Story & Meaning
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_monthly_retrospection_narrative",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Story & Meaning",
                    Questions = EncodeQuestions(
                        "If this month were a chapter in your life story, what would you title it?",
                        "What was the central struggle or tension of this month, and how did you navigate it?",
                        "What moment from this month do you most want to remember?",
                        "How did this month change you, even in small ways?",
                        "What unfinished threads from this month do you want to carry intentionally into the next?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("month"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.General,
                },
                // 32. Needs & Fulfillment
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_monthly_retrospection_needs",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Needs & Fulfillment",
                    Questions = EncodeQuestions(
                        "How fulfilled did you feel this month - and what contributed most to that feeling?",
                        "Which of your needs were well-met this month (connection, achievement, rest, creativity, adventure)?",
                        "Where did you feel depleted, and what was missing?",
                        "What did you do for yourself this month that you\u2019re glad you did?",
                        "Heading into next month, what do you need more of and what do you need less of?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("month"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.General,
                },
                // YEARLY RETROSPECTION (2 Variations)

                // 33. Defining Moments
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_yearly_retrospection",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Defining Moments",
                    Questions = EncodeQuestions(
                        "What were the defining moments of this year - the experiences that shaped who you are now?",
                        "What are you most grateful for from this past year?",
                        "What was the hardest thing you went through, and how did it change you?",
                        "In what ways have you grown as a person this year?",
                        "What do you want to carry forward into next year, and what do you want to leave behind?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("year"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.General,
                },
                // 34. Evolution & Wisdom
                new GuidedJournalQuestionSetEntity
                {
                    Id = "qs_yearly_retrospection_evolution",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Evolution & Wisdom",
                    Questions = EncodeQuestions(
                        "Who were you at the start of this year, and who are you now? What changed?",
                        "What relationships deepened, began, or ended this year - and what did they mean to you?",
                        "What is the most important thing you learned about yourself this year?",
                        "What risks did you take this year, and what came of them?",
                        "What advice would you give someone about to live the year you just lived?"
                    ),
                    TargetedTimePeriodTypes = EncodeTimePeriodTypes("year"),
                    IsForPlanning = false,
                    IsForReflection = true,
                    RetrospectionCategory = RetrospectionCategory.General,
                }
            );
    }
}
