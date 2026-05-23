using System.Text.Json;
using Microsoft.EntityFrameworkCore;
using Scope.Infrastructure.Entities.Goals;
using Scope.Infrastructure.Entities.Journal;

namespace Scope.Infrastructure.Database.Seeding.PremadeGoals.Awakening;

public static class AwakeningJournalSeeder
{
    private static readonly DateTime Ts = DateTime.UnixEpoch;

    public static void SeedAwakeningJournalQuestionSets(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<GuidedJournalQuestionSetEntity>()
            .HasData(
                new GuidedJournalQuestionSetEntity
                {
                    Id = AwakeningIds.JournalW1CheckIn,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Week 1 Check-In",
                    Questions = JsonSerializer.Serialize(
                        new[]
                        {
                            "Which number from this week surprised you the most - screen time, energy patterns, push-up count, or something else? Why?",
                            "What is one thing you discovered about yourself that you did not expect?",
                            "Looking at your Day 1 commitments - do they still feel right, or would you rewrite them now that you have more data?",
                        }
                    ),
                    TargetedTimePeriodTypes = JsonSerializer.Serialize(new[] { "week" }),
                    IsForPlanning = false,
                    IsForReflection = false,
                },
                new GuidedJournalQuestionSetEntity
                {
                    Id = AwakeningIds.JournalW2RoadAhead,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Road Ahead",
                    Questions = JsonSerializer.Serialize(
                        new[]
                        {
                            "What is the biggest difference between how you saw your life two weeks ago and how you see it now?",
                            "Which system or habit from these two weeks are you most likely to keep doing on your own?",
                            "If you could only change one thing about your daily routine permanently, what would have the biggest compounding effect over a year?",
                        }
                    ),
                    TargetedTimePeriodTypes = JsonSerializer.Serialize(new[] { "week" }),
                    IsForPlanning = false,
                    IsForReflection = false,
                }
            );
    }

    public static void SeedAwakeningJournalConnectors(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeGoalGuidedJournalEntity>()
            .HasData(
                new PremadeGoalGuidedJournalEntity
                {
                    Id = AwakeningIds.JournalConnectorW1,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeGoalId = AwakeningIds.W1,
                    GuidedJournalQuestionSetId = AwakeningIds.JournalW1CheckIn,
                    IsRequired = false,
                },
                new PremadeGoalGuidedJournalEntity
                {
                    Id = AwakeningIds.JournalConnectorW2,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeGoalId = AwakeningIds.W2,
                    GuidedJournalQuestionSetId = AwakeningIds.JournalW2RoadAhead,
                    IsRequired = false,
                }
            );
    }
}
