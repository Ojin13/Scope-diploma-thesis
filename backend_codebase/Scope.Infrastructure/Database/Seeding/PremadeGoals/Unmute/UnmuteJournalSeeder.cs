using System.Text.Json;
using Microsoft.EntityFrameworkCore;
using Scope.Infrastructure.Entities.Goals;
using Scope.Infrastructure.Entities.Journal;

namespace Scope.Infrastructure.Database.Seeding.PremadeGoals.Unmute;

public static class UnmuteJournalSeeder
{
    private static readonly DateTime Ts = DateTime.UnixEpoch;

    public static void SeedUnmuteJournalQuestionSets(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<GuidedJournalQuestionSetEntity>()
            .HasData(
                new GuidedJournalQuestionSetEntity
                {
                    Id = UnmuteIds.JournalW1Voice,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Finding Your Voice",
                    Questions = JsonSerializer.Serialize(
                        new[]
                        {
                            "Which of this week's skills - volume, eye contact, pace, or posture - produced the biggest shift in how you felt during conversations? What made that one stand out?",
                            "When you greeted strangers, what surprised you about how people responded? Did the reality match what you expected?",
                            "What is one social habit you had before this week that you now recognize was avoidance disguised as preference - like wearing headphones everywhere or choosing self-checkout?",
                        }
                    ),
                    TargetedTimePeriodTypes = JsonSerializer.Serialize(new[] { "week" }),
                    IsForPlanning = false,
                    IsForReflection = false,
                },
                new GuidedJournalQuestionSetEntity
                {
                    Id = UnmuteIds.JournalW2Initiation,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Initiation Check-In",
                    Questions = JsonSerializer.Serialize(
                        new[]
                        {
                            "What was the single hardest initiation you made this week, and what made it feel harder than the others?",
                            "How did your prediction of how interactions would go compare to how they actually went? What does that gap tell you about how your brain estimates social risk?",
                            "Think about the three-second window - acting before your brain generates objections. Did that get easier with practice, or does it still require conscious effort?",
                            "Who is one person you spoke to this week that you would never have spoken to before starting this goal?",
                        }
                    ),
                    TargetedTimePeriodTypes = JsonSerializer.Serialize(new[] { "week" }),
                    IsForPlanning = false,
                    IsForReflection = false,
                },
                new GuidedJournalQuestionSetEntity
                {
                    Id = UnmuteIds.JournalW3Reflection,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "What Changed",
                    Questions = JsonSerializer.Serialize(
                        new[]
                        {
                            "Which of the three weeks was hardest for you, and why? That answer reveals where your resistance actually lives - in the physical mechanics, the initiation, or the continuation.",
                            "What is one specific moment from these three weeks you will remember - a conversation, an interaction, a small win that surprised you?",
                            "Who is one person you spoke with during this goal that you would never have spoken to before starting it?",
                            "What changed about how you see social situations - not what you do differently, but how you think about them? What shifted in the way you perceive the risk and reward of speaking up?",
                        }
                    ),
                    TargetedTimePeriodTypes = JsonSerializer.Serialize(new[] { "week" }),
                    IsForPlanning = false,
                    IsForReflection = false,
                }
            );
    }

    public static void SeedUnmuteJournalConnectors(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeGoalGuidedJournalEntity>()
            .HasData(
                new PremadeGoalGuidedJournalEntity
                {
                    Id = UnmuteIds.JournalConnectorW1,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeGoalId = UnmuteIds.W1,
                    GuidedJournalQuestionSetId = UnmuteIds.JournalW1Voice,
                    IsRequired = false,
                },
                new PremadeGoalGuidedJournalEntity
                {
                    Id = UnmuteIds.JournalConnectorW2,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeGoalId = UnmuteIds.W2,
                    GuidedJournalQuestionSetId = UnmuteIds.JournalW2Initiation,
                    IsRequired = false,
                },
                new PremadeGoalGuidedJournalEntity
                {
                    Id = UnmuteIds.JournalConnectorW3,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeGoalId = UnmuteIds.W3,
                    GuidedJournalQuestionSetId = UnmuteIds.JournalW3Reflection,
                    IsRequired = false,
                }
            );
    }
}
