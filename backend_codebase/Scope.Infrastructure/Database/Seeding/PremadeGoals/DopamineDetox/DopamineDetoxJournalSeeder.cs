using System.Text.Json;
using Microsoft.EntityFrameworkCore;
using Scope.Infrastructure.Entities.Goals;
using Scope.Infrastructure.Entities.Journal;

namespace Scope.Infrastructure.Database.Seeding.PremadeGoals.DopamineDetox;

public static class DopamineDetoxJournalSeeder
{
    private static readonly DateTime Ts = DateTime.UnixEpoch;

    public static void SeedDopamineDetoxJournalQuestionSets(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<GuidedJournalQuestionSetEntity>()
            .HasData(
                new GuidedJournalQuestionSetEntity
                {
                    Id = DopamineDetoxIds.JournalW1Withdrawal,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Withdrawal Check-In",
                    Questions = JsonSerializer.Serialize(
                        new[]
                        {
                            "What surprised you most about tracking your phone usage this week - the numbers, the triggers, or how you felt without it?",
                            "Describe the physical and emotional sensations you experienced during your longest screen-free block. How did they change from start to finish?",
                            "What did you discover about yourself in the moments when you had nothing to do and no screen to reach for?",
                        }
                    ),
                    TargetedTimePeriodTypes = JsonSerializer.Serialize(new[] { "week" }),
                    IsForPlanning = false,
                    IsForReflection = false,
                },
                new GuidedJournalQuestionSetEntity
                {
                    Id = DopamineDetoxIds.JournalW2Boredom,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Boredom Report",
                    Questions = JsonSerializer.Serialize(
                        new[]
                        {
                            "How has your relationship with boredom changed over the past two weeks? What does it feel like now compared to when you started?",
                            "What activity or moment from this week gave you genuine satisfaction that you would not have experienced before the detox?",
                            "What is still pulling you back toward old patterns, and what do you think is driving that pull?",
                            "Halfway through - what do you want the second half of this month to prove to you?",
                        }
                    ),
                    TargetedTimePeriodTypes = JsonSerializer.Serialize(new[] { "week" }),
                    IsForPlanning = false,
                    IsForReflection = false,
                },
                new GuidedJournalQuestionSetEntity
                {
                    Id = DopamineDetoxIds.JournalW3AfterNoise,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "After the Noise",
                    Questions = JsonSerializer.Serialize(
                        new[]
                        {
                            "What was the most difficult moment of this week, and what did you learn from getting through it?",
                            "Has your experience of boredom fundamentally changed? Describe what boredom feels like now versus when you started this goal.",
                            "What activity or experience from this week would have been impossible for you three weeks ago?",
                            "If you could only keep three changes from this month permanently, which three would you choose and why?",
                        }
                    ),
                    TargetedTimePeriodTypes = JsonSerializer.Serialize(new[] { "week" }),
                    IsForPlanning = false,
                    IsForReflection = false,
                },
                new GuidedJournalQuestionSetEntity
                {
                    Id = DopamineDetoxIds.JournalW4NewBaseline,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The New Baseline",
                    Questions = JsonSerializer.Serialize(
                        new[]
                        {
                            "What is the single biggest change in how you experience daily life after this month? Something specific and observable, not just a feeling.",
                            "Which technology decision from this week are you most confident about, and which one still feels uncertain?",
                            "What would you tell someone on Day 1 of this goal who is about to begin?",
                            "How do you want your relationship with technology to look one year from now?",
                        }
                    ),
                    TargetedTimePeriodTypes = JsonSerializer.Serialize(new[] { "week" }),
                    IsForPlanning = false,
                    IsForReflection = false,
                }
            );
    }

    public static void SeedDopamineDetoxJournalConnectors(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeGoalGuidedJournalEntity>()
            .HasData(
                new PremadeGoalGuidedJournalEntity
                {
                    Id = DopamineDetoxIds.JournalConnectorW1,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeGoalId = DopamineDetoxIds.W1,
                    GuidedJournalQuestionSetId = DopamineDetoxIds.JournalW1Withdrawal,
                    IsRequired = false,
                },
                new PremadeGoalGuidedJournalEntity
                {
                    Id = DopamineDetoxIds.JournalConnectorW2,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeGoalId = DopamineDetoxIds.W2,
                    GuidedJournalQuestionSetId = DopamineDetoxIds.JournalW2Boredom,
                    IsRequired = false,
                },
                new PremadeGoalGuidedJournalEntity
                {
                    Id = DopamineDetoxIds.JournalConnectorW3,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeGoalId = DopamineDetoxIds.W3,
                    GuidedJournalQuestionSetId = DopamineDetoxIds.JournalW3AfterNoise,
                    IsRequired = false,
                },
                new PremadeGoalGuidedJournalEntity
                {
                    Id = DopamineDetoxIds.JournalConnectorW4,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeGoalId = DopamineDetoxIds.W4,
                    GuidedJournalQuestionSetId = DopamineDetoxIds.JournalW4NewBaseline,
                    IsRequired = false,
                }
            );
    }
}
