using Microsoft.EntityFrameworkCore;
using Scope.Infrastructure.Database.Seeding.PremadeGoals.Awakening;
using Scope.Infrastructure.Database.Seeding.PremadeGoals.DopamineDetox;
using Scope.Infrastructure.Database.Seeding.PremadeGoals.Unmute;

namespace Scope.Infrastructure.Database.Seeding;

public static class PremadeGoalSeeder
{
    public static void SeedPremadeGoals(this ModelBuilder modelBuilder)
    {
        // Awakening (2-week introductory goal)
        modelBuilder.SeedAwakeningGoals();
        modelBuilder.SeedAwakeningTasks();
        modelBuilder.SeedAwakeningInfocards();
        modelBuilder.SeedAwakeningHabitConnectors();
        modelBuilder.SeedAwakeningJournalConnectors();

        // Dopamine Detox (4-week difficulty-5 goal)
        modelBuilder.SeedDopamineDetoxGoals();
        modelBuilder.SeedDopamineDetoxTasks();
        modelBuilder.SeedDopamineDetoxInfocards();
        modelBuilder.SeedDopamineDetoxHabitConnectors();
        modelBuilder.SeedDopamineDetoxJournalConnectors();

        // Unmute (3-week social confidence goal)
        modelBuilder.SeedUnmuteGoals();
        modelBuilder.SeedUnmuteTasks();
        modelBuilder.SeedUnmuteInfocards();
        modelBuilder.SeedUnmuteHabitConnectors();
        modelBuilder.SeedUnmuteJournalConnectors();
    }
}
