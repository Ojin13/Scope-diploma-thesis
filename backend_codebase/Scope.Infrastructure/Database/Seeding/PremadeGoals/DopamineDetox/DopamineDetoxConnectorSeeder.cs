using Microsoft.EntityFrameworkCore;
using Scope.Infrastructure.Entities.Goals;

namespace Scope.Infrastructure.Database.Seeding.PremadeGoals.DopamineDetox;

public static class DopamineDetoxConnectorSeeder
{
    private static readonly DateTime Ts = DateTime.UnixEpoch;

    public static void SeedDopamineDetoxHabitConnectors(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeGoalHabitConnectorEntity>()
            .HasData(
                new PremadeGoalHabitConnectorEntity
                {
                    Id = DopamineDetoxIds.ConnectorW1DigitalDetox,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeGoalId = DopamineDetoxIds.W1,
                    PremadeHabitId = DopamineDetoxIds.HabitDigitalDetox,
                },
                new PremadeGoalHabitConnectorEntity
                {
                    Id = DopamineDetoxIds.ConnectorW1D4EmbraceBoredom,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeGoalId = DopamineDetoxIds.W1D4,
                    PremadeHabitId = DopamineDetoxIds.HabitEmbraceBoredom,
                },
                new PremadeGoalHabitConnectorEntity
                {
                    Id = DopamineDetoxIds.ConnectorW2ReadBook,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeGoalId = DopamineDetoxIds.W2,
                    PremadeHabitId = DopamineDetoxIds.HabitReadBook,
                },
                new PremadeGoalHabitConnectorEntity
                {
                    Id = DopamineDetoxIds.ConnectorW3Meditate,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeGoalId = DopamineDetoxIds.W3,
                    PremadeHabitId = DopamineDetoxIds.HabitMeditate,
                }
            );
    }
}
