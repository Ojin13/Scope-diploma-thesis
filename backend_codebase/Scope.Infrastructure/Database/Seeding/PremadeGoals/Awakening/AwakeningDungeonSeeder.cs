using Microsoft.EntityFrameworkCore;
using Scope.Infrastructure.Entities.Monsters;

namespace Scope.Infrastructure.Database.Seeding.PremadeGoals.Awakening;

public static class AwakeningDungeonSeeder
{
    private static readonly DateTime Ts = DateTime.UnixEpoch;

    public static void SeedAwakeningDungeons(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeDungeonEntity>()
            .HasData(
                new PremadeDungeonEntity
                {
                    Id = AwakeningIds.DungeonFog,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Fog of Autopilot",
                    Description =
                        "For years you moved through your days without questioning the routine. "
                        + "The Fog kept everything comfortable and familiar - and invisible. Now that "
                        + "you have started paying attention, it does not want to let go. Time to cut "
                        + "through it.",
                    BackgroundImageIndex = 0,
                },
                new PremadeDungeonEntity
                {
                    Id = AwakeningIds.DungeonHaze,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Haze of Inertia",
                    Description =
                        "At the end of every comfortable rut there is a threshold guarded by the "
                        + "pull of old defaults. The Haze is not a monster you fight with brute "
                        + "strength - it is the quiet fog that whispers 'maybe tomorrow' and 'this is "
                        + "fine enough.' Time to prove you can walk through it.",
                    BackgroundImageIndex = 0,
                }
            );
    }

    public static void SeedAwakeningEncounters(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeDungeonEncounterEntity>()
            .HasData(
                new PremadeDungeonEncounterEntity
                {
                    Id = AwakeningIds.EncounterFog,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = AwakeningIds.DungeonFog,
                    SortOrder = 0,
                },
                new PremadeDungeonEncounterEntity
                {
                    Id = AwakeningIds.EncounterHaze,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = AwakeningIds.DungeonHaze,
                    SortOrder = 0,
                }
            );
    }

    public static void SeedAwakeningDungeonMonsters(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeDungeonMonsterEntity>()
            .HasData(
                // ════════════════════════════════════════════════════
                // Fog of Autopilot
                // ════════════════════════════════════════════════════
                new PremadeDungeonMonsterEntity
                {
                    Id = AwakeningIds.DmFogFlying,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = AwakeningIds.EncounterFog,
                    PremadeMonsterId = "monster_shadow_bat",
                    Level = 2,
                    Position = 0,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = AwakeningIds.DmFogBrawler,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = AwakeningIds.EncounterFog,
                    PremadeMonsterId = "monster_moss_golem",
                    Level = 2,
                    Position = 1,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = AwakeningIds.DmFogBoss,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = AwakeningIds.EncounterFog,
                    PremadeMonsterId = "monster_imp_lord",
                    Level = 0,
                    Position = 2,
                    PowerScalar = 1.0,
                    IsBoss = true,
                },
                // ════════════════════════════════════════════════════
                // Haze of Inertia
                // ════════════════════════════════════════════════════
                new PremadeDungeonMonsterEntity
                {
                    Id = AwakeningIds.DmHazeBrawler,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = AwakeningIds.EncounterHaze,
                    PremadeMonsterId = "monster_ogre_brute",
                    Level = 4,
                    Position = 0,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = AwakeningIds.DmHazeMagicBeast,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = AwakeningIds.EncounterHaze,
                    PremadeMonsterId = "monster_mushroom_spore",
                    Level = 4,
                    Position = 1,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = AwakeningIds.DmHazeFlying,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = AwakeningIds.EncounterHaze,
                    PremadeMonsterId = "monster_dire_bat",
                    Level = 3,
                    Position = 2,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = AwakeningIds.DmHazeBoss,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = AwakeningIds.EncounterHaze,
                    PremadeMonsterId = "monster_plague_bearer",
                    Level = 0,
                    Position = 3,
                    PowerScalar = 1.0,
                    IsBoss = true,
                }
            );
    }

    public static void SeedAwakeningRequiredHabits(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeDungeonRequiredHabitEntity>()
            .HasData(
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = AwakeningIds.DrhFogJournal,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = AwakeningIds.DungeonFog,
                    PremadeHabitId = AwakeningIds.HabitJournal,
                },
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = AwakeningIds.DrhFogWater,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = AwakeningIds.DungeonFog,
                    PremadeHabitId = AwakeningIds.HabitDrinkWater,
                },
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = AwakeningIds.DrhHazeJournal,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = AwakeningIds.DungeonHaze,
                    PremadeHabitId = AwakeningIds.HabitJournal,
                },
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = AwakeningIds.DrhHazeWater,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = AwakeningIds.DungeonHaze,
                    PremadeHabitId = AwakeningIds.HabitDrinkWater,
                },
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = AwakeningIds.DrhHazeStretching,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = AwakeningIds.DungeonHaze,
                    PremadeHabitId = AwakeningIds.HabitStretching,
                }
            );
    }
}
