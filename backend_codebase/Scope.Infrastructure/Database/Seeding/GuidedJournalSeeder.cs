using Microsoft.EntityFrameworkCore;
using Scope.Infrastructure.Database.Seeding.PremadeGoals.Awakening;
using Scope.Infrastructure.Database.Seeding.PremadeGoals.DopamineDetox;
using Scope.Infrastructure.Database.Seeding.PremadeGoals.Unmute;

namespace Scope.Infrastructure.Database.Seeding;

public static class GuidedJournalSeeder
{
    public static void SeedGuidedJournals(this ModelBuilder modelBuilder)
    {
        modelBuilder.SeedPlanningJournals();
        modelBuilder.SeedRetrospectionJournals();
        modelBuilder.SeedGoalRetrospectionJournals();
        modelBuilder.SeedGeneralPurposeJournals();

        // Premade goal journals
        modelBuilder.SeedAwakeningJournalQuestionSets();
        modelBuilder.SeedDopamineDetoxJournalQuestionSets();
        modelBuilder.SeedUnmuteJournalQuestionSets();
    }
}
