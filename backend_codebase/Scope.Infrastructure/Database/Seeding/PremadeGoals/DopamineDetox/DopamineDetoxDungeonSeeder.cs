using Microsoft.EntityFrameworkCore;
using Scope.Infrastructure.Entities.Monsters;

namespace Scope.Infrastructure.Database.Seeding.PremadeGoals.DopamineDetox;

public static class DopamineDetoxDungeonSeeder
{
    private static readonly DateTime Ts = DateTime.UnixEpoch;

    public static void SeedDopamineDetoxDungeons(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeDungeonEntity>()
            .HasData(
                new PremadeDungeonEntity
                {
                    Id = DopamineDetoxIds.DungeonScrollPit,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Scroll Pit",
                    Description =
                        "An endless pit of flickering content that pulls you deeper "
                        + "with every glance. The walls are lined with notifications and the floor "
                        + "is paved with unread feeds. Every piece of bait is designed to keep you "
                        + "sinking. Time to climb out.",
                    BackgroundImageIndex = 0,
                },
                new PremadeDungeonEntity
                {
                    Id = DopamineDetoxIds.DungeonFeed,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Feed of Infinite Noise",
                    Description =
                        "An endless stream of content cascades through a cavernous "
                        + "hall - every piece designed to hold your gaze for one more second. The "
                        + "creatures that dwell here feed on fragmented attention and scattered "
                        + "thoughts. To pass through, your focus must be stronger than the pull.",
                    BackgroundImageIndex = 1,
                },
                new PremadeDungeonEntity
                {
                    Id = DopamineDetoxIds.DungeonVoid,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Void of Restlessness",
                    Description =
                        "Deep beneath the noise of the world lies the Void - a "
                        + "place of absolute stillness where nothing entertains, nothing distracts, "
                        + "and nothing fills the silence. The creatures here are born from the "
                        + "restlessness you have been learning to master. To defeat them, you must "
                        + "prove that you can stand in the quiet and not flinch.",
                    BackgroundImageIndex = 2,
                },
                new PremadeDungeonEntity
                {
                    Id = DopamineDetoxIds.DungeonAlgorithm,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Algorithm's Last Stand",
                    Description =
                        "At the heart of every feed, every recommendation engine, "
                        + "every autoplay queue sits the Algorithm - a tireless optimizer that "
                        + "learned exactly what keeps you hooked. You have spent a month proving "
                        + "that you are more than a collection of impulses to be exploited. Now "
                        + "it makes its final attempt to pull you back. Show it that you have "
                        + "outgrown its design.",
                    BackgroundImageIndex = 3,
                }
            );
    }

    public static void SeedDopamineDetoxEncounters(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeDungeonEncounterEntity>()
            .HasData(
                new PremadeDungeonEncounterEntity
                {
                    Id = DopamineDetoxIds.EncounterScrollPit,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = DopamineDetoxIds.DungeonScrollPit,
                    SortOrder = 0,
                },
                new PremadeDungeonEncounterEntity
                {
                    Id = DopamineDetoxIds.EncounterFeed,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = DopamineDetoxIds.DungeonFeed,
                    SortOrder = 0,
                },
                new PremadeDungeonEncounterEntity
                {
                    Id = DopamineDetoxIds.EncounterVoid,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = DopamineDetoxIds.DungeonVoid,
                    SortOrder = 0,
                },
                new PremadeDungeonEncounterEntity
                {
                    Id = DopamineDetoxIds.EncounterAlgorithm,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = DopamineDetoxIds.DungeonAlgorithm,
                    SortOrder = 0,
                }
            );
    }

    public static void SeedDopamineDetoxDungeonMonsters(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeDungeonMonsterEntity>()
            .HasData(
                // ════════════════════════════════════════════════════
                // The Scroll Pit
                // ════════════════════════════════════════════════════
                new PremadeDungeonMonsterEntity
                {
                    Id = DopamineDetoxIds.DmScrollPitMagicBeast,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = DopamineDetoxIds.EncounterScrollPit,
                    PremadeMonsterId = "monster_naga_sorcerer",
                    Level = 2,
                    Position = 0,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = DopamineDetoxIds.DmScrollPitFlying,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = DopamineDetoxIds.EncounterScrollPit,
                    PremadeMonsterId = "monster_fire_sprite",
                    Level = 2,
                    Position = 1,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = DopamineDetoxIds.DmScrollPitBoss,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = DopamineDetoxIds.EncounterScrollPit,
                    PremadeMonsterId = "monster_naga_queen",
                    Level = 0,
                    Position = 2,
                    PowerScalar = 1.0,
                    IsBoss = true,
                },
                // ════════════════════════════════════════════════════
                // The Feed of Infinite Noise
                // ════════════════════════════════════════════════════
                new PremadeDungeonMonsterEntity
                {
                    Id = DopamineDetoxIds.DmFeedBrawler,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = DopamineDetoxIds.EncounterFeed,
                    PremadeMonsterId = "monster_iron_golem",
                    Level = 4,
                    Position = 0,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = DopamineDetoxIds.DmFeedMagicBeast,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = DopamineDetoxIds.EncounterFeed,
                    PremadeMonsterId = "monster_basilisk",
                    Level = 4,
                    Position = 1,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = DopamineDetoxIds.DmFeedFlying,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = DopamineDetoxIds.EncounterFeed,
                    PremadeMonsterId = "monster_wyvern",
                    Level = 3,
                    Position = 2,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = DopamineDetoxIds.DmFeedBoss,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = DopamineDetoxIds.EncounterFeed,
                    PremadeMonsterId = "monster_war_shaman",
                    Level = 0,
                    Position = 3,
                    PowerScalar = 1.0,
                    IsBoss = true,
                },
                // ════════════════════════════════════════════════════
                // The Void of Restlessness
                // ════════════════════════════════════════════════════
                new PremadeDungeonMonsterEntity
                {
                    Id = DopamineDetoxIds.DmVoidBrawler,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = DopamineDetoxIds.EncounterVoid,
                    PremadeMonsterId = "monster_troll_berserker",
                    Level = 6,
                    Position = 0,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = DopamineDetoxIds.DmVoidMagicBeast,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = DopamineDetoxIds.EncounterVoid,
                    PremadeMonsterId = "monster_specter",
                    Level = 5,
                    Position = 1,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = DopamineDetoxIds.DmVoidFlying,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = DopamineDetoxIds.EncounterVoid,
                    PremadeMonsterId = "monster_gargoyle",
                    Level = 5,
                    Position = 2,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = DopamineDetoxIds.DmVoidBoss,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = DopamineDetoxIds.EncounterVoid,
                    PremadeMonsterId = "monster_iron_colossus",
                    Level = 0,
                    Position = 3,
                    PowerScalar = 1.0,
                    IsBoss = true,
                },
                // ════════════════════════════════════════════════════
                // The Algorithm's Last Stand
                // ════════════════════════════════════════════════════
                new PremadeDungeonMonsterEntity
                {
                    Id = DopamineDetoxIds.DmAlgorithmBrawler,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = DopamineDetoxIds.EncounterAlgorithm,
                    PremadeMonsterId = "monster_cyclops",
                    Level = 7,
                    Position = 0,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = DopamineDetoxIds.DmAlgorithmMagicBeast,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = DopamineDetoxIds.EncounterAlgorithm,
                    PremadeMonsterId = "monster_necromancer",
                    Level = 7,
                    Position = 1,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = DopamineDetoxIds.DmAlgorithmFlying,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = DopamineDetoxIds.EncounterAlgorithm,
                    PremadeMonsterId = "monster_elder_wyrm",
                    Level = 6,
                    Position = 2,
                    PowerScalar = 1.0,
                    IsBoss = false,
                },
                new PremadeDungeonMonsterEntity
                {
                    Id = DopamineDetoxIds.DmAlgorithmBoss,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonEncounterId = DopamineDetoxIds.EncounterAlgorithm,
                    PremadeMonsterId = "monster_lich",
                    Level = 0,
                    Position = 3,
                    PowerScalar = 1.0,
                    IsBoss = true,
                }
            );
    }

    public static void SeedDopamineDetoxRequiredHabits(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeDungeonRequiredHabitEntity>()
            .HasData(
                // ════════════════════════════════════════════════════
                // The Scroll Pit
                // ════════════════════════════════════════════════════
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = DopamineDetoxIds.DrhScrollPitDetox,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = DopamineDetoxIds.DungeonScrollPit,
                    PremadeHabitId = DopamineDetoxIds.HabitDigitalDetox,
                },
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = DopamineDetoxIds.DrhScrollPitBoredom,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = DopamineDetoxIds.DungeonScrollPit,
                    PremadeHabitId = DopamineDetoxIds.HabitEmbraceBoredom,
                },
                // ════════════════════════════════════════════════════
                // The Feed of Infinite Noise
                // ════════════════════════════════════════════════════
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = DopamineDetoxIds.DrhFeedDetox,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = DopamineDetoxIds.DungeonFeed,
                    PremadeHabitId = DopamineDetoxIds.HabitDigitalDetox,
                },
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = DopamineDetoxIds.DrhFeedBoredom,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = DopamineDetoxIds.DungeonFeed,
                    PremadeHabitId = DopamineDetoxIds.HabitEmbraceBoredom,
                },
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = DopamineDetoxIds.DrhFeedReadBook,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = DopamineDetoxIds.DungeonFeed,
                    PremadeHabitId = DopamineDetoxIds.HabitReadBook,
                },
                // ════════════════════════════════════════════════════
                // The Void of Restlessness
                // ════════════════════════════════════════════════════
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = DopamineDetoxIds.DrhVoidDetox,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = DopamineDetoxIds.DungeonVoid,
                    PremadeHabitId = DopamineDetoxIds.HabitDigitalDetox,
                },
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = DopamineDetoxIds.DrhVoidReadBook,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = DopamineDetoxIds.DungeonVoid,
                    PremadeHabitId = DopamineDetoxIds.HabitReadBook,
                },
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = DopamineDetoxIds.DrhVoidMeditate,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = DopamineDetoxIds.DungeonVoid,
                    PremadeHabitId = DopamineDetoxIds.HabitMeditate,
                },
                // ════════════════════════════════════════════════════
                // The Algorithm's Last Stand
                // ════════════════════════════════════════════════════
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = DopamineDetoxIds.DrhAlgorithmDetox,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = DopamineDetoxIds.DungeonAlgorithm,
                    PremadeHabitId = DopamineDetoxIds.HabitDigitalDetox,
                },
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = DopamineDetoxIds.DrhAlgorithmBoredom,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = DopamineDetoxIds.DungeonAlgorithm,
                    PremadeHabitId = DopamineDetoxIds.HabitEmbraceBoredom,
                },
                new PremadeDungeonRequiredHabitEntity
                {
                    Id = DopamineDetoxIds.DrhAlgorithmReadBook,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    PremadeDungeonId = DopamineDetoxIds.DungeonAlgorithm,
                    PremadeHabitId = DopamineDetoxIds.HabitReadBook,
                }
            );
    }
}
