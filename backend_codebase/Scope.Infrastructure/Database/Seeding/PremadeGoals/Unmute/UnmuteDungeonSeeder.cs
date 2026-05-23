using Microsoft.EntityFrameworkCore;
using Scope.Infrastructure.Entities.Monsters;

namespace Scope.Infrastructure.Database.Seeding.PremadeGoals.Unmute;

public static class UnmuteDungeonSeeder
{
    private static readonly DateTime Ts = DateTime.UnixEpoch;

    public static void SeedUnmuteDungeons(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeDungeonEntity>()
            .HasData(
                new PremadeDungeonEntity
                {
                    Id = UnmuteIds.DungeonSilence,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Silence",
                    Description =
                        "Years of low volume, broken eye contact, and staying small in every room "
                        + "you entered. The Silence is the sum of all those small retreats. It filled "
                        + "the space you gave up. Time to take it back.",
                    BackgroundImageIndex = 0,
                },
                new PremadeDungeonEntity
                {
                    Id = UnmuteIds.DungeonWall,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Three-Second Wall",
                    Description =
                        "The gap between seeing an opportunity and acting on it - the place where "
                        + "a thousand potential conversations went to die. Every time you saw someone "
                        + "worth talking to and hesitated past three seconds, the wall grew higher. "
                        + "This week you have been putting cracks in it. Time to break through.",
                    BackgroundImageIndex = 1,
                },
                new PremadeDungeonEntity
                {
                    Id = UnmuteIds.DungeonKept,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Silence You Kept",
                    Description =
                        "For years you had things to say and did not say them. Questions you wanted "
                        + "to ask and swallowed. Conversations you could have started and walked past. "
                        + "The Silence grew comfortable because it went unchallenged. Final battle. "
                        + "Time to prove that the person you have been practicing being is the real one.",
                    BackgroundImageIndex = 2,
                }
            );
    }

    public static void SeedUnmuteEncounters(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeDungeonEncounterEntity>()
            .HasData(
                new PremadeDungeonEncounterEntity
                {
                    Id = UnmuteIds.EncounterSilence,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = UnmuteIds.DungeonSilence,
                    SortOrder = 0,
                },
                new PremadeDungeonEncounterEntity
                {
                    Id = UnmuteIds.EncounterWall,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = UnmuteIds.DungeonWall,
                    SortOrder = 0,
                },
                new PremadeDungeonEncounterEntity
                {
                    Id = UnmuteIds.EncounterKept,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = UnmuteIds.DungeonKept,
                    SortOrder = 0,
                }
            );
    }

    public static void SeedUnmuteDungeonMonsters(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeDungeonMonsterEntity>()
            .HasData(
                // ════════════════════════════════════════════════════
                // The Silence (W1)
                // ════════════════════════════════════════════════════
                new PremadeDungeonMonsterEntity
                {
                    Id = UnmuteIds.DmSilenceMagicBeast,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = UnmuteIds.EncounterSilence,
                    PremadeMonsterId = "monster_shadow_wraith",
                    Level = 2,
                    Position = 0,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = UnmuteIds.DmSilenceFlying,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = UnmuteIds.EncounterSilence,
                    PremadeMonsterId = "monster_shadow_bat",
                    Level = 2,
                    Position = 1,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = UnmuteIds.DmSilenceBoss,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = UnmuteIds.EncounterSilence,
                    PremadeMonsterId = "monster_wraith_king",
                    Level = 0,
                    Position = 2,
                    PowerScalar = 1.0,
                    IsBoss = true,
                },
                // ════════════════════════════════════════════════════
                // The Three-Second Wall (W2)
                // ════════════════════════════════════════════════════
                new PremadeDungeonMonsterEntity
                {
                    Id = UnmuteIds.DmWallBrawler,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = UnmuteIds.EncounterWall,
                    PremadeMonsterId = "monster_moss_golem",
                    Level = 4,
                    Position = 0,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = UnmuteIds.DmWallMagicBeast,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = UnmuteIds.EncounterWall,
                    PremadeMonsterId = "monster_imp",
                    Level = 4,
                    Position = 1,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = UnmuteIds.DmWallShaman,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = UnmuteIds.EncounterWall,
                    PremadeMonsterId = "monster_cursed_shaman",
                    Level = 3,
                    Position = 2,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = UnmuteIds.DmWallBoss,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = UnmuteIds.EncounterWall,
                    PremadeMonsterId = "monster_iron_colossus",
                    Level = 0,
                    Position = 3,
                    PowerScalar = 1.0,
                    IsBoss = true,
                },
                // ════════════════════════════════════════════════════
                // The Silence You Kept (W3)
                // ════════════════════════════════════════════════════
                new PremadeDungeonMonsterEntity
                {
                    Id = UnmuteIds.DmKeptMagicBeast,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = UnmuteIds.EncounterKept,
                    PremadeMonsterId = "monster_necromancer",
                    Level = 5,
                    Position = 0,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = UnmuteIds.DmKeptFlying,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = UnmuteIds.EncounterKept,
                    PremadeMonsterId = "monster_gargoyle",
                    Level = 5,
                    Position = 1,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = UnmuteIds.DmKeptShaman,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = UnmuteIds.EncounterKept,
                    PremadeMonsterId = "monster_plague_bearer",
                    Level = 4,
                    Position = 2,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = UnmuteIds.DmKeptBoss,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = UnmuteIds.EncounterKept,
                    PremadeMonsterId = "monster_specter_lord",
                    Level = 0,
                    Position = 3,
                    PowerScalar = 1.0,
                    IsBoss = true,
                }
            );
    }

    public static void SeedUnmuteRequiredHabits(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeDungeonRequiredHabitEntity>()
            .HasData(
                // The Silence (W1)
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = UnmuteIds.DrhSilenceJournal,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = UnmuteIds.DungeonSilence,
                    PremadeHabitId = UnmuteIds.HabitJournal,
                },
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = UnmuteIds.DrhSilenceCompliment,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = UnmuteIds.DungeonSilence,
                    PremadeHabitId = UnmuteIds.HabitCompliment,
                },
                // The Three-Second Wall (W2)
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = UnmuteIds.DrhWallJournal,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = UnmuteIds.DungeonWall,
                    PremadeHabitId = UnmuteIds.HabitJournal,
                },
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = UnmuteIds.DrhWallCompliment,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = UnmuteIds.DungeonWall,
                    PremadeHabitId = UnmuteIds.HabitCompliment,
                },
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = UnmuteIds.DrhWallConversation,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = UnmuteIds.DungeonWall,
                    PremadeHabitId = UnmuteIds.HabitMeaningfulConversation,
                },
                // The Silence You Kept (W3)
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = UnmuteIds.DrhKeptJournal,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = UnmuteIds.DungeonKept,
                    PremadeHabitId = UnmuteIds.HabitJournal,
                },
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = UnmuteIds.DrhKeptCompliment,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = UnmuteIds.DungeonKept,
                    PremadeHabitId = UnmuteIds.HabitCompliment,
                },
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = UnmuteIds.DrhKeptConversation,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = UnmuteIds.DungeonKept,
                    PremadeHabitId = UnmuteIds.HabitMeaningfulConversation,
                }
            );
    }
}
