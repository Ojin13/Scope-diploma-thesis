using Microsoft.EntityFrameworkCore;
using Scope.Infrastructure.Entities.Goals;

namespace Scope.Infrastructure.Database.Seeding.PremadeGoals.Unmute;

public static class UnmuteConnectorSeeder
{
    private static readonly DateTime Ts = DateTime.UnixEpoch;

    public static void SeedUnmuteHabitConnectors(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeGoalHabitConnectorEntity>()
            .HasData(
                new PremadeGoalHabitConnectorEntity
                {
                    Id = UnmuteIds.ConnectorW1Journal,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeGoalId = UnmuteIds.W1,
                    PremadeHabitId = UnmuteIds.HabitJournal,
                },
                new PremadeGoalHabitConnectorEntity
                {
                    Id = UnmuteIds.ConnectorW1D4Compliment,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeGoalId = UnmuteIds.W1D4,
                    PremadeHabitId = UnmuteIds.HabitCompliment,
                },
                new PremadeGoalHabitConnectorEntity
                {
                    Id = UnmuteIds.ConnectorW2Conversation,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeGoalId = UnmuteIds.W2,
                    PremadeHabitId = UnmuteIds.HabitMeaningfulConversation,
                }
            );
    }
}
