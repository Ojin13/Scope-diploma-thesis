using Microsoft.EntityFrameworkCore;
using Scope.Infrastructure.Entities.Goals;

namespace Scope.Infrastructure.Database.Seeding.PremadeGoals.Awakening;

public static class AwakeningConnectorSeeder
{
    private static readonly DateTime Ts = DateTime.UnixEpoch;

    public static void SeedAwakeningHabitConnectors(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeGoalHabitConnectorEntity>()
            .HasData(
                new PremadeGoalHabitConnectorEntity
                {
                    Id = AwakeningIds.ConnectorW1Journal,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeGoalId = AwakeningIds.W1,
                    PremadeHabitId = AwakeningIds.HabitJournal,
                },
                new PremadeGoalHabitConnectorEntity
                {
                    Id = AwakeningIds.ConnectorW1D2Water,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeGoalId = AwakeningIds.W1D2,
                    PremadeHabitId = AwakeningIds.HabitDrinkWater,
                },
                new PremadeGoalHabitConnectorEntity
                {
                    Id = AwakeningIds.ConnectorW2Stretching,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeGoalId = AwakeningIds.W2,
                    PremadeHabitId = AwakeningIds.HabitStretching,
                }
            );
    }
}
