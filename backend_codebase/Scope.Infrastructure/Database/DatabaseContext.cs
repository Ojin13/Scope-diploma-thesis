using Microsoft.EntityFrameworkCore;
using Scope.Domain.Entities.TimePeriods;
using Scope.Infrastructure.Entities.Achievements;
using Scope.Infrastructure.Entities.AdventureBoard;
using Scope.Infrastructure.Entities.Arena;
using Scope.Infrastructure.Entities.Battle;
using Scope.Infrastructure.Entities.BugReports;
using Scope.Infrastructure.Entities.Checklist;
using Scope.Infrastructure.Entities.ExpLedger;
using Scope.Infrastructure.Entities.Goals;
using Scope.Infrastructure.Entities.GoldLedger;
using Scope.Infrastructure.Entities.Habits;
using Scope.Infrastructure.Entities.Inventory;
using Scope.Infrastructure.Entities.Journal;
using Scope.Infrastructure.Entities.KeyTransfer;
using Scope.Infrastructure.Entities.Monsters;
using Scope.Infrastructure.Entities.Projects;
using Scope.Infrastructure.Entities.SilverLedger;
using Scope.Infrastructure.Entities.Soldiers;
using Scope.Infrastructure.Entities.Tasks;
using Scope.Infrastructure.Entities.TimePeriods;
using Scope.Infrastructure.Entities.Users;
using Scope.Infrastructure.Entities.WhatsNew;

namespace Scope.Infrastructure.Database;

public class DatabaseContext(DbContextOptions<DatabaseContext> options) : DbContext(options)
{
    // DbSets for database entities
    public DbSet<UserEntity> Users { get; set; }
    public DbSet<TaskEntity> Tasks { get; set; }
    public DbSet<TimePeriodEntity> TimePeriods { get; set; }

    // Habit entities
    public DbSet<HabitUnitEntity> HabitUnits { get; set; }
    public DbSet<PremadeHabitEntity> PremadeHabits { get; set; }
    public DbSet<HabitEntity> Habits { get; set; }
    public DbSet<HabitIntervalEntity> HabitIntervals { get; set; }
    public DbSet<HabitCompletionLogEntity> HabitCompletionLogs { get; set; }
    public DbSet<HabitCompletionProjectionEntity> HabitCompletionProjections { get; set; }

    // Soldier entities
    public DbSet<SoldierEntity> Soldiers { get; set; }

    // Journal entities
    public DbSet<JournalEntryEntity> JournalEntries { get; set; }
    public DbSet<GuidedJournalQuestionSetEntity> GuidedJournalQuestionSets { get; set; }

    // Goal entities
    public DbSet<GoalEntity> Goals { get; set; }
    public DbSet<GoalHabitConnectorEntity> GoalHabitConnectors { get; set; }
    public DbSet<TaskGoalConnectorEntity> TaskGoalConnectors { get; set; }
    public DbSet<PremadeGoalEntity> PremadeGoals { get; set; }
    public DbSet<PremadeTaskEntity> PremadeTasks { get; set; }
    public DbSet<PremadeGoalHabitConnectorEntity> PremadeGoalHabitConnectors { get; set; }
    public DbSet<InfocardEntity> Infocards { get; set; }
    public DbSet<PremadeInfocardEntity> PremadeInfocards { get; set; }
    public DbSet<PremadeGoalGuidedJournalEntity> PremadeGoalGuidedJournals { get; set; }

    // Project entities
    public DbSet<ProjectEntity> Projects { get; set; }

    // Key transfer
    public DbSet<KeyTransferSessionEntity> KeyTransferSessions { get; set; }

    // Achievement entities
    public DbSet<AchievementDefinitionEntity> AchievementDefinitions { get; set; }
    public DbSet<UserAchievementEntity> UserAchievements { get; set; }

    // Bug reports
    public DbSet<BugReportEntity> BugReports { get; set; }

    // What's new
    public DbSet<WhatsNewItemEntity> WhatsNewItems { get; set; }

    // Ledger entities
    public DbSet<ExpLedgerEntryEntity> ExpLedgerEntries { get; set; }
    public DbSet<GoldLedgerEntryEntity> GoldLedgerEntries { get; set; }
    public DbSet<SilverLedgerEntryEntity> SilverLedgerEntries { get; set; }

    // Checklist
    public DbSet<ChecklistItemEntity> ChecklistItems { get; set; }

    // Inventory entities
    public DbSet<ItemInstanceEntity> ItemInstances { get; set; }
    public DbSet<InventoryEntryEntity> InventoryEntries { get; set; }
    public DbSet<EquippedItemEntity> EquippedItems { get; set; }
    public DbSet<DailyShopItemEntity> DailyShopItems { get; set; }
    public DbSet<WishlistItemEntity> WishlistItems { get; set; }

    // Adventure board entities
    public DbSet<AdventureQuestEntity> AdventureQuests { get; set; }

    // Arena entities
    public DbSet<ArenaFightEntity> ArenaFights { get; set; }

    // Monster entities
    public DbSet<PremadeMonsterEntity> PremadeMonsters { get; set; }
    public DbSet<PremadeDungeonEntity> PremadeDungeons { get; set; }
    public DbSet<PremadeDungeonEncounterEntity> PremadeDungeonEncounters { get; set; }
    public DbSet<PremadeDungeonMonsterEntity> PremadeDungeonMonsters { get; set; }
    public DbSet<PremadeDungeonRequiredHabitEntity> PremadeDungeonRequiredHabits { get; set; }
    public DbSet<AdventureQuestMonsterEntity> AdventureQuestMonsters { get; set; }

    // Battle entities
    public DbSet<DungeonFightEntity> DungeonFights { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);

        // Table configurations
        modelBuilder.Entity<UserEntity>().ToTable("Users");
        modelBuilder.Entity<TaskEntity>().ToTable("Tasks");
        modelBuilder.Entity<TimePeriodEntity>().ToTable("TimePeriods");

        // Soldier table configuration
        modelBuilder.Entity<SoldierEntity>().ToTable("Soldiers");

        // Journal table configuration
        modelBuilder.Entity<JournalEntryEntity>().ToTable("JournalEntries");
        modelBuilder.Entity<GuidedJournalQuestionSetEntity>().ToTable("GuidedJournalQuestionSets");

        // Goal table configurations
        modelBuilder.Entity<GoalEntity>().ToTable("Goals");
        modelBuilder.Entity<GoalHabitConnectorEntity>().ToTable("GoalHabitConnectors");
        modelBuilder.Entity<TaskGoalConnectorEntity>().ToTable("TaskGoalConnectors");
        modelBuilder.Entity<PremadeGoalEntity>().ToTable("PremadeGoals");
        modelBuilder.Entity<PremadeTaskEntity>().ToTable("PremadeTasks");
        modelBuilder
            .Entity<PremadeGoalHabitConnectorEntity>()
            .ToTable("PremadeGoalHabitConnectors");
        modelBuilder.Entity<InfocardEntity>().ToTable("Infocards");
        modelBuilder.Entity<PremadeInfocardEntity>().ToTable("PremadeInfocards");
        modelBuilder.Entity<PremadeGoalGuidedJournalEntity>().ToTable("PremadeGoalGuidedJournals");

        // Project table configurations
        modelBuilder.Entity<ProjectEntity>().ToTable("Projects");

        // Key transfer table configuration
        modelBuilder.Entity<KeyTransferSessionEntity>().ToTable("KeyTransferSessions");

        // Bug report table configuration
        // Note: BugReportEntity.UserId intentionally has no FK constraint.
        // Anonymous users who haven't called POST /users/create yet can submit bug reports,
        // so their UserId may not exist in the Users table.
        modelBuilder.Entity<BugReportEntity>().ToTable("BugReports");

        // What's new table + index (IsDeleted + PublishedAt DESC for the list query)
        modelBuilder.Entity<WhatsNewItemEntity>().ToTable("WhatsNewItems");
        modelBuilder
            .Entity<WhatsNewItemEntity>()
            .HasIndex(e => new { e.IsDeleted, e.PublishedAt })
            .HasDatabaseName("IX_WhatsNewItems_IsDeleted_PublishedAt");

        // Ledger table configurations
        modelBuilder.Entity<ExpLedgerEntryEntity>().ToTable("ExpLedgerEntries");
        modelBuilder.Entity<GoldLedgerEntryEntity>().ToTable("GoldLedgerEntries");
        modelBuilder.Entity<SilverLedgerEntryEntity>().ToTable("SilverLedgerEntries");

        // Checklist table configuration
        modelBuilder.Entity<ChecklistItemEntity>().ToTable("ChecklistItems");

        // Monster table configurations
        modelBuilder.Entity<PremadeMonsterEntity>().ToTable("PremadeMonsters");
        modelBuilder.Entity<PremadeDungeonEntity>().ToTable("PremadeDungeons");
        modelBuilder.Entity<PremadeDungeonEncounterEntity>().ToTable("PremadeDungeonEncounters");
        modelBuilder.Entity<PremadeDungeonMonsterEntity>().ToTable("PremadeDungeonMonsters");
        modelBuilder
            .Entity<PremadeDungeonRequiredHabitEntity>()
            .ToTable("PremadeDungeonRequiredHabits");
        modelBuilder.Entity<AdventureQuestMonsterEntity>().ToTable("AdventureQuestMonsters");

        // Battle table configurations
        modelBuilder.Entity<DungeonFightEntity>().ToTable("DungeonFights");

        // Inventory table configurations
        modelBuilder.Entity<ItemInstanceEntity>().ToTable("ItemInstances");
        modelBuilder.Entity<InventoryEntryEntity>().ToTable("InventoryEntries");
        modelBuilder.Entity<EquippedItemEntity>().ToTable("EquippedItems");
        modelBuilder.Entity<DailyShopItemEntity>().ToTable("DailyShopItems");
        modelBuilder.Entity<WishlistItemEntity>().ToTable("WishlistItems");

        // Adventure board table configurations
        modelBuilder.Entity<AdventureQuestEntity>().ToTable("AdventureQuests");

        // Arena table configurations
        modelBuilder.Entity<ArenaFightEntity>().ToTable("ArenaFights");

        // Achievement table configurations
        modelBuilder.Entity<AchievementDefinitionEntity>().ToTable("AchievementDefinitions");
        modelBuilder.Entity<UserAchievementEntity>().ToTable("UserAchievements");

        // Habit table configurations
        modelBuilder.Entity<HabitUnitEntity>().ToTable("HabitUnits");
        modelBuilder.Entity<PremadeHabitEntity>().ToTable("PremadeHabits");
        modelBuilder.Entity<HabitEntity>().ToTable("Habits");
        modelBuilder.Entity<HabitIntervalEntity>().ToTable("HabitIntervals");
        modelBuilder.Entity<HabitCompletionLogEntity>().ToTable("HabitCompletionLogs");
        modelBuilder
            .Entity<HabitCompletionProjectionEntity>()
            .ToTable("HabitCompletionProjections");

        // Apply global DateTime converter to ensure all DateTime values have Kind=UTC for Npgsql compatibility
        // This preserves the actual time values but marks them as UTC to satisfy Npgsql requirements
        foreach (var entityType in modelBuilder.Model.GetEntityTypes())
        {
            foreach (var property in entityType.GetProperties())
            {
                if (property.ClrType == typeof(DateTime) || property.ClrType == typeof(DateTime?))
                {
                    property.SetValueConverter(
                        new Microsoft.EntityFrameworkCore.Storage.ValueConversion.ValueConverter<
                            DateTime,
                            DateTime
                        >(
                            v => DateTime.SpecifyKind(v, DateTimeKind.Utc),
                            v => DateTime.SpecifyKind(v, DateTimeKind.Utc)
                        )
                    );
                }
            }
        }

        // Task Relationships
        // Note: TimePeriodEntity has no User relationship - time periods are global

        modelBuilder
            .Entity<TaskEntity>()
            .HasOne(t => t.User)
            .WithMany()
            .HasForeignKey(t => t.UserId)
            // When a User is deleted, cascade delete their Tasks
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<TaskEntity>()
            .HasOne(t => t.TimePeriod)
            .WithMany()
            .HasForeignKey(t => t.TimePeriodId)
            // Prevent deletion of TimePeriod if any Tasks reference it
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<TaskEntity>()
            .HasOne(t => t.ParentTask)
            .WithMany()
            .HasForeignKey(t => t.ParentTaskId)
            // Prevent deletion of ParentTask if any Tasks reference it
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<TaskEntity>()
            .HasOne(t => t.PremadeTask)
            .WithMany()
            .HasForeignKey(t => t.PremadeTaskId)
            // If the PremadeTask template is deleted, set PremadeTaskId to null
            .OnDelete(DeleteBehavior.SetNull);

        // Habit relationships
        modelBuilder
            .Entity<HabitUnitEntity>()
            .HasOne(u => u.User)
            .WithMany()
            .HasForeignKey(u => u.UserId)
            // When a User is deleted, cascade delete their HabitUnits
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<PremadeHabitEntity>()
            .HasOne(p => p.Unit)
            .WithMany()
            .HasForeignKey(p => p.UnitId)
            // Prevent deletion of Unit if any PremadeHabits reference it
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<PremadeHabitEntity>()
            .HasOne(p => p.Interval)
            .WithMany()
            .HasForeignKey(p => p.IntervalId)
            // Prevent deletion of Interval if any PremadeHabits reference it
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<PremadeHabitEntity>()
            .HasOne(p => p.Author)
            .WithMany()
            .HasForeignKey(p => p.AuthorId)
            // If the Author user is deleted, set AuthorId to null
            .OnDelete(DeleteBehavior.SetNull);

        modelBuilder
            .Entity<HabitEntity>()
            .HasOne(h => h.User)
            .WithMany()
            .HasForeignKey(h => h.UserId)
            // When a User is deleted, cascade delete their Habits
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<HabitEntity>()
            .HasOne(h => h.PremadeHabit)
            .WithMany()
            .HasForeignKey(h => h.PremadeHabitId)
            // If the PremadeHabit is deleted, set PremadeHabitId to null
            .OnDelete(DeleteBehavior.SetNull);

        modelBuilder
            .Entity<HabitEntity>()
            .HasOne(h => h.Unit)
            .WithMany()
            .HasForeignKey(h => h.UnitId)
            // Prevent deletion of Unit if any Habits reference it
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<HabitIntervalEntity>()
            .HasOne(i => i.User)
            .WithMany()
            .HasForeignKey(i => i.UserId)
            // When a User is deleted, cascade delete their HabitIntervals
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<HabitIntervalEntity>()
            .HasOne(i => i.Habit)
            .WithMany(h => h.Intervals)
            .HasForeignKey(i => i.HabitId)
            // When a Habit is deleted, cascade delete its HabitIntervals
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<HabitIntervalEntity>()
            .HasOne(i => i.HabitUnit)
            .WithMany()
            .HasForeignKey(i => i.HabitUnitId)
            // Prevent deletion of HabitUnit if any HabitIntervals reference it
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<HabitIntervalEntity>()
            .HasOne(i => i.GoalUnit)
            .WithMany()
            .HasForeignKey(i => i.GoalUnitId)
            // Prevent deletion of GoalUnit if any HabitIntervals reference it
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<HabitCompletionLogEntity>()
            .HasOne(l => l.User)
            .WithMany()
            .HasForeignKey(l => l.UserId)
            // When a User is deleted, cascade delete their HabitCompletionLogs
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<HabitCompletionLogEntity>()
            .HasOne(l => l.Habit)
            .WithMany()
            .HasForeignKey(l => l.HabitId)
            // When a Habit is deleted, cascade delete its HabitCompletionLogs
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<HabitCompletionLogEntity>()
            .HasOne(l => l.Unit)
            .WithMany()
            .HasForeignKey(l => l.UnitId)
            // Prevent deletion of Unit if any HabitCompletionLogs reference it
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<HabitCompletionLogEntity>()
            .HasOne(l => l.Interval)
            .WithMany()
            .HasForeignKey(l => l.IntervalId)
            // Prevent deletion of Interval if any HabitCompletionLogs reference it
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<HabitCompletionProjectionEntity>()
            .HasOne(p => p.PremadeHabit)
            .WithMany()
            .HasForeignKey(p => p.PremadeHabitId)
            // When a PremadeHabit is deleted, cascade delete its HabitCompletionProjections
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<HabitCompletionProjectionEntity>()
            .HasOne(p => p.Unit)
            .WithMany()
            .HasForeignKey(p => p.UnitId)
            // Prevent deletion of Unit if any HabitCompletionProjections reference it
            .OnDelete(DeleteBehavior.Restrict);

        // Achievement relationships
        modelBuilder
            .Entity<UserAchievementEntity>()
            .HasOne(ua => ua.User)
            .WithMany()
            .HasForeignKey(ua => ua.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<UserAchievementEntity>()
            .HasOne(ua => ua.AchievementDefinition)
            .WithMany()
            .HasForeignKey(ua => ua.AchievementDefinitionId)
            .OnDelete(DeleteBehavior.Restrict);

        // Unique constraint: each user can unlock each achievement at most once
        modelBuilder
            .Entity<UserAchievementEntity>()
            .HasIndex(ua => new { ua.UserId, ua.AchievementDefinitionId })
            .IsUnique()
            .HasDatabaseName("IX_UserAchievements_UserId_AchievementDefinitionId");

        // Soldier relationships
        modelBuilder
            .Entity<SoldierEntity>()
            .HasOne(s => s.User)
            .WithMany()
            .HasForeignKey(s => s.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<SoldierEntity>()
            .HasOne(s => s.Habit)
            .WithOne()
            .HasForeignKey<SoldierEntity>(s => s.HabitId)
            .OnDelete(DeleteBehavior.Cascade);

        // Journal entry relationships
        modelBuilder
            .Entity<JournalEntryEntity>()
            .HasOne(j => j.User)
            .WithMany()
            .HasForeignKey(j => j.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<JournalEntryEntity>()
            .HasOne(j => j.TimePeriod)
            .WithMany()
            .HasForeignKey(j => j.TimePeriodId)
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<JournalEntryEntity>()
            .HasOne(j => j.Goal)
            .WithMany()
            .HasForeignKey(j => j.GoalId)
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<JournalEntryEntity>()
            .HasOne(j => j.GuidedJournalQuestionSet)
            .WithMany()
            .HasForeignKey(j => j.GuidedJournalQuestionSetId)
            .OnDelete(DeleteBehavior.Restrict);

        // Goal → PremadeGoal (nullable FK, consistent with Habit → PremadeHabit)
        modelBuilder
            .Entity<GoalEntity>()
            .HasOne(g => g.PremadeGoal)
            .WithMany()
            .HasForeignKey(g => g.PremadeGoalId)
            .OnDelete(DeleteBehavior.SetNull);

        // Goal default values
        modelBuilder
            .Entity<GoalEntity>()
            .Property(g => g.AllowUnorderedCompletion)
            .HasDefaultValue(false);

        modelBuilder.Entity<GoalEntity>().Property(g => g.SortOrder).HasDefaultValue(0);
        modelBuilder.Entity<GoalEntity>().Property(g => g.IsContainer).HasDefaultValue(false);
        modelBuilder.Entity<GoalEntity>().Property(g => g.IsRootParent).HasDefaultValue(false);
        modelBuilder
            .Entity<GoalEntity>()
            .Property(g => g.WeeklyRetrospectionEnabled)
            .HasDefaultValue(false);
        modelBuilder
            .Entity<GoalEntity>()
            .Property(g => g.MonthlyRetrospectionEnabled)
            .HasDefaultValue(false);

        // GoalHabitConnector relationships
        modelBuilder
            .Entity<GoalHabitConnectorEntity>()
            .HasOne(e => e.User)
            .WithMany()
            .HasForeignKey(e => e.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<GoalHabitConnectorEntity>()
            .HasOne(e => e.Goal)
            .WithMany()
            .HasForeignKey(e => e.GoalId)
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<GoalHabitConnectorEntity>()
            .HasOne(e => e.Habit)
            .WithMany()
            .HasForeignKey(e => e.HabitId)
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<GoalHabitConnectorEntity>()
            .HasIndex(e => new { e.GoalId, e.HabitId })
            .IsUnique()
            .HasDatabaseName("IX_GoalHabitConnectors_GoalId_HabitId");

        // TaskGoalConnector relationships
        modelBuilder
            .Entity<TaskGoalConnectorEntity>()
            .HasOne(e => e.User)
            .WithMany()
            .HasForeignKey(e => e.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<TaskGoalConnectorEntity>()
            .HasOne(e => e.Goal)
            .WithMany()
            .HasForeignKey(e => e.GoalId)
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<TaskGoalConnectorEntity>()
            .HasOne(e => e.Task)
            .WithMany()
            .HasForeignKey(e => e.TaskId)
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<TaskGoalConnectorEntity>()
            .HasIndex(e => new { e.GoalId, e.TaskId })
            .IsUnique()
            .HasDatabaseName("IX_TaskGoalConnectors_GoalId_TaskId");

        // PremadeGoal relationships
        modelBuilder
            .Entity<PremadeGoalEntity>()
            .HasOne(e => e.ParentPremadeGoal)
            .WithMany()
            .HasForeignKey(e => e.ParentPremadeGoalId)
            .OnDelete(DeleteBehavior.Restrict);

        // PremadeGoal default values (consistent with GoalEntity)
        modelBuilder
            .Entity<PremadeGoalEntity>()
            .Property(e => e.TimePeriodType)
            .HasDefaultValue(TimePeriodType.Month)
            .HasSentinel((TimePeriodType)0);

        modelBuilder
            .Entity<PremadeGoalEntity>()
            .Property(e => e.AllowUnorderedCompletion)
            .HasDefaultValue(false);

        modelBuilder.Entity<PremadeGoalEntity>().Property(e => e.SortOrder).HasDefaultValue(0);

        modelBuilder
            .Entity<PremadeGoalEntity>()
            .Property(e => e.TimePeriodOffset)
            .HasDefaultValue(0);

        modelBuilder
            .Entity<PremadeGoalEntity>()
            .Property(e => e.IsContainer)
            .HasDefaultValue(false);

        // PremadeTask relationships
        modelBuilder
            .Entity<PremadeTaskEntity>()
            .HasOne(e => e.PremadeGoal)
            .WithMany()
            .HasForeignKey(e => e.PremadeGoalId)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<PremadeTaskEntity>()
            .HasOne(e => e.ParentPremadeTask)
            .WithMany()
            .HasForeignKey(e => e.ParentPremadeTaskId)
            .OnDelete(DeleteBehavior.Restrict);

        // PremadeGoalHabitConnector relationships
        modelBuilder
            .Entity<PremadeGoalHabitConnectorEntity>()
            .HasOne(e => e.PremadeGoal)
            .WithMany()
            .HasForeignKey(e => e.PremadeGoalId)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<PremadeGoalHabitConnectorEntity>()
            .HasOne(e => e.PremadeHabit)
            .WithMany()
            .HasForeignKey(e => e.PremadeHabitId)
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<PremadeGoalHabitConnectorEntity>()
            .HasIndex(e => new { e.PremadeGoalId, e.PremadeHabitId })
            .IsUnique()
            .HasDatabaseName("IX_PremadeGoalHabitConnectors_PremadeGoalId_PremadeHabitId");

        // PremadeDungeonEncounter relationships
        modelBuilder
            .Entity<PremadeDungeonEncounterEntity>()
            .HasOne(e => e.PremadeDungeon)
            .WithMany()
            .HasForeignKey(e => e.PremadeDungeonId)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<PremadeDungeonEncounterEntity>()
            .HasIndex(e => new { e.PremadeDungeonId, e.SortOrder })
            .IsUnique()
            .HasDatabaseName("IX_PremadeDungeonEncounters_DungeonId_SortOrder");

        // PremadeDungeonMonster relationships
        modelBuilder
            .Entity<PremadeDungeonMonsterEntity>()
            .HasOne(e => e.PremadeDungeonEncounter)
            .WithMany(e => e.DungeonMonsters)
            .HasForeignKey(e => e.PremadeDungeonEncounterId)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<PremadeDungeonMonsterEntity>()
            .HasOne(e => e.PremadeMonster)
            .WithMany()
            .HasForeignKey(e => e.PremadeMonsterId)
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<PremadeDungeonMonsterEntity>()
            .HasIndex(e => new { e.PremadeDungeonEncounterId, e.Position })
            .IsUnique()
            .HasDatabaseName("IX_PremadeDungeonMonsters_EncounterId_Position");

        // AdventureQuestMonster relationships
        modelBuilder
            .Entity<AdventureQuestMonsterEntity>()
            .HasOne(e => e.AdventureQuest)
            .WithMany(e => e.QuestMonsters)
            .HasForeignKey(e => e.AdventureQuestId)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<AdventureQuestMonsterEntity>()
            .HasOne(e => e.PremadeMonster)
            .WithMany()
            .HasForeignKey(e => e.PremadeMonsterId)
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<AdventureQuestMonsterEntity>()
            .HasOne(e => e.User)
            .WithMany()
            .HasForeignKey(e => e.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<AdventureQuestMonsterEntity>()
            .HasIndex(e => new { e.AdventureQuestId, e.Position })
            .IsUnique()
            .HasDatabaseName("IX_AdventureQuestMonsters_QuestId_Position");

        modelBuilder
            .Entity<AdventureQuestMonsterEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_AdventureQuestMonsters_UserId_UpdatedAt");

        // PremadeGoal → PremadeDungeon (nullable FK)
        modelBuilder
            .Entity<PremadeGoalEntity>()
            .HasOne(e => e.PremadeDungeon)
            .WithMany()
            .HasForeignKey(e => e.PremadeDungeonId)
            .OnDelete(DeleteBehavior.Restrict);

        // Goal → PremadeDungeon (nullable FK)
        modelBuilder
            .Entity<GoalEntity>()
            .HasOne(e => e.PremadeDungeon)
            .WithMany()
            .HasForeignKey(e => e.PremadeDungeonId)
            .OnDelete(DeleteBehavior.Restrict);

        // Goal relationships
        modelBuilder
            .Entity<GoalEntity>()
            .HasOne(g => g.User)
            .WithMany()
            .HasForeignKey(g => g.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<GoalEntity>()
            .HasOne(g => g.TimePeriod)
            .WithMany()
            .HasForeignKey(g => g.TimePeriodId)
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<GoalEntity>()
            .HasOne(g => g.ParentGoal)
            .WithMany()
            .HasForeignKey(g => g.ParentGoalId)
            .OnDelete(DeleteBehavior.Restrict);

        // Project relationships
        modelBuilder
            .Entity<ProjectEntity>()
            .HasOne(p => p.User)
            .WithMany()
            .HasForeignKey(p => p.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        // Task to Project relationship (optional FK)
        modelBuilder
            .Entity<TaskEntity>()
            .HasOne(t => t.Project)
            .WithMany()
            .HasForeignKey(t => t.ProjectId)
            .OnDelete(DeleteBehavior.SetNull);

        // Key transfer relationships
        modelBuilder
            .Entity<KeyTransferSessionEntity>()
            .HasOne(k => k.User)
            .WithMany()
            .HasForeignKey(k => k.UserId)
            // When a User is deleted, cascade delete their KeyTransferSessions
            .OnDelete(DeleteBehavior.Cascade);

        // Key transfer indexes
        modelBuilder
            .Entity<KeyTransferSessionEntity>()
            .HasIndex(k => k.Token)
            .IsUnique()
            .HasDatabaseName("IX_KeyTransferSessions_Token");

        modelBuilder
            .Entity<KeyTransferSessionEntity>()
            .HasIndex(k => new { k.UserId, k.Status })
            .HasDatabaseName("IX_KeyTransferSessions_UserId_Status");

        // Sync performance indexes. Compound (UserId, UpdatedAt) keys make
        // the "find updates since X" queries cheap.

        modelBuilder
            .Entity<TaskEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_Tasks_UserId_UpdatedAt");

        modelBuilder
            .Entity<TaskEntity>()
            .HasIndex(e => new { e.ProjectId, e.UpdatedAt })
            .HasDatabaseName("IX_Tasks_ProjectId_UpdatedAt");

        // Time periods are global - index by UpdatedAt only
        modelBuilder
            .Entity<TimePeriodEntity>()
            .HasIndex(e => e.UpdatedAt)
            .HasDatabaseName("IX_TimePeriods_UpdatedAt");

        modelBuilder
            .Entity<HabitEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_Habits_UserId_UpdatedAt");

        modelBuilder
            .Entity<HabitCompletionLogEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_HabitCompletionLogs_UserId_UpdatedAt");

        modelBuilder
            .Entity<HabitIntervalEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_HabitIntervals_UserId_UpdatedAt");

        modelBuilder
            .Entity<HabitUnitEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_HabitUnits_UserId_UpdatedAt");

        modelBuilder
            .Entity<PremadeHabitEntity>()
            .HasIndex(e => e.UpdatedAt)
            .HasDatabaseName("IX_PremadeHabits_UpdatedAt");

        modelBuilder
            .Entity<HabitCompletionProjectionEntity>()
            .HasIndex(e => e.UpdatedAt)
            .HasDatabaseName("IX_HabitCompletionProjections_UpdatedAt");

        // Soldier sync indexes
        modelBuilder
            .Entity<SoldierEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_Soldiers_UserId_UpdatedAt");

        // UserAchievement sync indexes
        modelBuilder
            .Entity<UserAchievementEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_UserAchievements_UserId_UpdatedAt");

        // Journal entry sync indexes
        modelBuilder
            .Entity<JournalEntryEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_JournalEntries_UserId_UpdatedAt");

        // Goal sync indexes
        modelBuilder
            .Entity<GoalEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_Goals_UserId_UpdatedAt");

        // GoalHabitConnector sync indexes
        modelBuilder
            .Entity<GoalHabitConnectorEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_GoalHabitConnectors_UserId_UpdatedAt");

        // TaskGoalConnector sync indexes
        modelBuilder
            .Entity<TaskGoalConnectorEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_TaskGoalConnectors_UserId_UpdatedAt");

        // PremadeGoal sync indexes (global - no UserId)
        modelBuilder
            .Entity<PremadeGoalEntity>()
            .HasIndex(e => e.UpdatedAt)
            .HasDatabaseName("IX_PremadeGoals_UpdatedAt");

        // PremadeTask sync indexes (global - no UserId)
        modelBuilder
            .Entity<PremadeTaskEntity>()
            .HasIndex(e => e.UpdatedAt)
            .HasDatabaseName("IX_PremadeTasks_UpdatedAt");

        // PremadeGoalHabitConnector sync indexes (global - no UserId)
        modelBuilder
            .Entity<PremadeGoalHabitConnectorEntity>()
            .HasIndex(e => e.UpdatedAt)
            .HasDatabaseName("IX_PremadeGoalHabitConnectors_UpdatedAt");

        // Project sync indexes
        modelBuilder
            .Entity<ProjectEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_Projects_UserId_UpdatedAt");

        // Checklist relationships
        modelBuilder
            .Entity<ChecklistItemEntity>()
            .HasOne(c => c.User)
            .WithMany()
            .HasForeignKey(c => c.UserId)
            // When a User is deleted, cascade delete their ChecklistItems
            .OnDelete(DeleteBehavior.Cascade);

        // EXP ledger relationships
        modelBuilder
            .Entity<ExpLedgerEntryEntity>()
            .HasOne(e => e.User)
            .WithMany()
            .HasForeignKey(e => e.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        // EXP ledger sync indexes
        modelBuilder
            .Entity<ExpLedgerEntryEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_ExpLedgerEntries_UserId_UpdatedAt");

        // Gold ledger relationships
        modelBuilder
            .Entity<GoldLedgerEntryEntity>()
            .HasOne(e => e.User)
            .WithMany()
            .HasForeignKey(e => e.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        // Gold ledger sync indexes
        modelBuilder
            .Entity<GoldLedgerEntryEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_GoldLedgerEntries_UserId_UpdatedAt");

        // Silver ledger relationships
        modelBuilder
            .Entity<SilverLedgerEntryEntity>()
            .HasOne(e => e.User)
            .WithMany()
            .HasForeignKey(e => e.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        // Silver ledger sync indexes
        modelBuilder
            .Entity<SilverLedgerEntryEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_SilverLedgerEntries_UserId_UpdatedAt");

        // Ledger dedup indexes - fast lookup for FindExistingIdempotencyKeysAsync.
        // Non-unique by design: concurrent-upload races are handled by the handler's
        // query-before-insert dedup plus reconcile-to-zero for any residual double-spend.
        modelBuilder
            .Entity<GoldLedgerEntryEntity>()
            .HasIndex(e => new { e.UserId, e.IdempotencyKey })
            .HasDatabaseName("IX_GoldLedgerEntries_UserId_IdempotencyKey");

        modelBuilder
            .Entity<SilverLedgerEntryEntity>()
            .HasIndex(e => new { e.UserId, e.IdempotencyKey })
            .HasDatabaseName("IX_SilverLedgerEntries_UserId_IdempotencyKey");

        modelBuilder
            .Entity<ExpLedgerEntryEntity>()
            .HasIndex(e => new { e.UserId, e.IdempotencyKey })
            .HasDatabaseName("IX_ExpLedgerEntries_UserId_IdempotencyKey");

        // Checklist sync indexes
        modelBuilder
            .Entity<ChecklistItemEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_ChecklistItems_UserId_UpdatedAt");

        // Monster sync indexes (global - no UserId)
        modelBuilder
            .Entity<PremadeMonsterEntity>()
            .HasIndex(e => e.UpdatedAt)
            .HasDatabaseName("IX_PremadeMonsters_UpdatedAt");

        modelBuilder
            .Entity<PremadeDungeonEntity>()
            .HasIndex(e => e.UpdatedAt)
            .HasDatabaseName("IX_PremadeDungeons_UpdatedAt");

        modelBuilder
            .Entity<PremadeDungeonEncounterEntity>()
            .HasIndex(e => e.UpdatedAt)
            .HasDatabaseName("IX_PremadeDungeonEncounters_UpdatedAt");

        modelBuilder
            .Entity<PremadeDungeonMonsterEntity>()
            .HasIndex(e => e.UpdatedAt)
            .HasDatabaseName("IX_PremadeDungeonMonsters_UpdatedAt");

        // ItemInstance relationships
        modelBuilder
            .Entity<ItemInstanceEntity>()
            .HasOne(e => e.User)
            .WithMany()
            .HasForeignKey(e => e.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        // InventoryEntry relationships
        modelBuilder
            .Entity<InventoryEntryEntity>()
            .HasOne(e => e.User)
            .WithMany()
            .HasForeignKey(e => e.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<InventoryEntryEntity>()
            .HasOne(e => e.Item)
            .WithMany()
            .HasForeignKey(e => e.ItemId)
            .OnDelete(DeleteBehavior.Restrict);

        // InventoryEntry unique constraint: one entry per user per item
        modelBuilder
            .Entity<InventoryEntryEntity>()
            .HasIndex(e => new { e.UserId, e.ItemId })
            .IsUnique()
            .HasDatabaseName("IX_InventoryEntries_UserId_ItemId");

        // EquippedItem relationships
        modelBuilder
            .Entity<EquippedItemEntity>()
            .HasOne(e => e.User)
            .WithMany()
            .HasForeignKey(e => e.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<EquippedItemEntity>()
            .HasOne(e => e.ItemInstance)
            .WithMany()
            .HasForeignKey(e => e.ItemInstanceId)
            .OnDelete(DeleteBehavior.Restrict);

        // DailyShopItem relationships
        modelBuilder
            .Entity<DailyShopItemEntity>()
            .HasOne(e => e.User)
            .WithMany()
            .HasForeignKey(e => e.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        // WishlistItem relationships
        modelBuilder
            .Entity<WishlistItemEntity>()
            .HasOne(e => e.User)
            .WithMany()
            .HasForeignKey(e => e.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        // AdventureQuest relationships
        modelBuilder
            .Entity<AdventureQuestEntity>()
            .HasOne(e => e.User)
            .WithMany()
            .HasForeignKey(e => e.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        // ArenaFight relationships
        modelBuilder
            .Entity<ArenaFightEntity>()
            .HasOne(e => e.User)
            .WithMany()
            .HasForeignKey(e => e.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<ArenaFightEntity>()
            .HasOne(e => e.Opponent)
            .WithMany()
            .HasForeignKey(e => e.OpponentId)
            .OnDelete(DeleteBehavior.Cascade);

        // Inventory sync indexes
        modelBuilder
            .Entity<ItemInstanceEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_ItemInstances_UserId_UpdatedAt");

        modelBuilder
            .Entity<InventoryEntryEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_InventoryEntries_UserId_UpdatedAt");

        modelBuilder
            .Entity<EquippedItemEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_EquippedItems_UserId_UpdatedAt");

        modelBuilder
            .Entity<DailyShopItemEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_DailyShopItems_UserId_UpdatedAt");

        modelBuilder
            .Entity<WishlistItemEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_WishlistItems_UserId_UpdatedAt");

        // Adventure board sync indexes
        modelBuilder
            .Entity<AdventureQuestEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_AdventureQuests_UserId_UpdatedAt");

        // Arena sync indexes
        modelBuilder
            .Entity<ArenaFightEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_ArenaFights_UserId_UpdatedAt");

        // Infocard relationships
        modelBuilder
            .Entity<InfocardEntity>()
            .HasOne(e => e.User)
            .WithMany()
            .HasForeignKey(e => e.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<InfocardEntity>()
            .HasOne(e => e.Goal)
            .WithMany()
            .HasForeignKey(e => e.GoalId)
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<InfocardEntity>()
            .HasOne(e => e.TimePeriod)
            .WithMany()
            .HasForeignKey(e => e.TimePeriodId)
            .OnDelete(DeleteBehavior.Restrict);

        // Infocard sync indexes
        modelBuilder
            .Entity<InfocardEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_Infocards_UserId_UpdatedAt");

        // PremadeInfocard relationships
        modelBuilder
            .Entity<PremadeInfocardEntity>()
            .HasOne(e => e.PremadeGoal)
            .WithMany()
            .HasForeignKey(e => e.PremadeGoalId)
            .OnDelete(DeleteBehavior.Cascade);

        // PremadeInfocard sync indexes (global - no UserId)
        modelBuilder
            .Entity<PremadeInfocardEntity>()
            .HasIndex(e => e.UpdatedAt)
            .HasDatabaseName("IX_PremadeInfocards_UpdatedAt");

        // GuidedJournalQuestionSet sync indexes (global - no UserId)
        modelBuilder
            .Entity<GuidedJournalQuestionSetEntity>()
            .HasIndex(e => e.UpdatedAt)
            .HasDatabaseName("IX_GuidedJournalQuestionSets_UpdatedAt");

        // PremadeGoalGuidedJournal relationships
        modelBuilder
            .Entity<PremadeGoalGuidedJournalEntity>()
            .HasOne(e => e.PremadeGoal)
            .WithMany()
            .HasForeignKey(e => e.PremadeGoalId)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<PremadeGoalGuidedJournalEntity>()
            .HasOne(e => e.GuidedJournalQuestionSet)
            .WithMany()
            .HasForeignKey(e => e.GuidedJournalQuestionSetId)
            .OnDelete(DeleteBehavior.Restrict);

        // PremadeGoalGuidedJournal sync indexes (global - no UserId)
        modelBuilder
            .Entity<PremadeGoalGuidedJournalEntity>()
            .HasIndex(e => e.UpdatedAt)
            .HasDatabaseName("IX_PremadeGoalGuidedJournals_UpdatedAt");

        // DungeonFight relationships
        modelBuilder
            .Entity<DungeonFightEntity>()
            .HasOne(e => e.User)
            .WithMany()
            .HasForeignKey(e => e.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<DungeonFightEntity>()
            .HasOne(e => e.Dungeon)
            .WithMany()
            .HasForeignKey(e => e.DungeonId)
            .OnDelete(DeleteBehavior.Restrict);

        // DungeonFight sync indexes
        modelBuilder
            .Entity<DungeonFightEntity>()
            .HasIndex(e => new { e.UserId, e.UpdatedAt })
            .HasDatabaseName("IX_DungeonFights_UserId_UpdatedAt");

        // PremadeDungeonRequiredHabit relationships
        modelBuilder
            .Entity<PremadeDungeonRequiredHabitEntity>()
            .HasOne(e => e.PremadeDungeon)
            .WithMany()
            .HasForeignKey(e => e.PremadeDungeonId)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder
            .Entity<PremadeDungeonRequiredHabitEntity>()
            .HasOne(e => e.PremadeHabit)
            .WithMany()
            .HasForeignKey(e => e.PremadeHabitId)
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder
            .Entity<PremadeDungeonRequiredHabitEntity>()
            .HasIndex(e => new { e.PremadeDungeonId, e.PremadeHabitId })
            .IsUnique()
            .HasDatabaseName("IX_PremadeDungeonRequiredHabits_DungeonId_HabitId");

        // PremadeDungeonRequiredHabit sync indexes (global - no UserId)
        modelBuilder
            .Entity<PremadeDungeonRequiredHabitEntity>()
            .HasIndex(e => e.UpdatedAt)
            .HasDatabaseName("IX_PremadeDungeonRequiredHabits_UpdatedAt");

        // Seed default data
        modelBuilder.Seed();
    }
}
