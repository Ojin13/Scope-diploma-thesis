using Microsoft.EntityFrameworkCore;
using Scope.Infrastructure.Database.Seeding.PremadeGoals.Awakening;
using Scope.Infrastructure.Database.Seeding.PremadeGoals.DopamineDetox;
using Scope.Infrastructure.Database.Seeding.PremadeGoals.Unmute;

namespace Scope.Infrastructure.Database.Seeding;

public static class PremadeDungeonSeeder
{
    public static void SeedPremadeDungeons(this ModelBuilder modelBuilder)
    {
        // Awakening dungeons
        modelBuilder.SeedAwakeningDungeons();
        modelBuilder.SeedAwakeningEncounters();
        modelBuilder.SeedAwakeningDungeonMonsters();
        modelBuilder.SeedAwakeningRequiredHabits();

        // Dopamine Detox dungeons
        modelBuilder.SeedDopamineDetoxDungeons();
        modelBuilder.SeedDopamineDetoxEncounters();
        modelBuilder.SeedDopamineDetoxDungeonMonsters();
        modelBuilder.SeedDopamineDetoxRequiredHabits();

        // Unmute dungeons
        modelBuilder.SeedUnmuteDungeons();
        modelBuilder.SeedUnmuteEncounters();
        modelBuilder.SeedUnmuteDungeonMonsters();
        modelBuilder.SeedUnmuteRequiredHabits();
    }
}
