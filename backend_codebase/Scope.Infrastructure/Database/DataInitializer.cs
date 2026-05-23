using Microsoft.EntityFrameworkCore;
using Scope.Infrastructure.Database.Seeding;

namespace Scope.Infrastructure.Database;

// Mirrors the Flutter DefaultDbData so the client and server seed the
// same rows.
public static class DataInitializer
{
    public static void Seed(this ModelBuilder modelBuilder)
    {
        modelBuilder.SeedFakeLeaderboardData();

        // Order matters because of FK dependencies.
        modelBuilder.SeedHabitUnits();
        modelBuilder.SeedHabitIntervals();
        modelBuilder.SeedPremadeHabits();
        modelBuilder.SeedHabitProjections();
        modelBuilder.SeedPremadeMonsters();
        modelBuilder.SeedPremadeDungeons();
        modelBuilder.SeedPremadeGoals();
        modelBuilder.SeedGuidedJournals();
        modelBuilder.SeedWhatsNewItems();
        modelBuilder.SeedAchievementDefinitions();
    }
}
