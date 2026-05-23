using Scope.Application.Repositories.Achievements;
using Scope.Application.Repositories.AdventureBoard;
using Scope.Application.Repositories.Arena;
using Scope.Application.Repositories.Battle;
using Scope.Application.Repositories.BugReports;
using Scope.Application.Repositories.Checklist;
using Scope.Application.Repositories.ExpLedger;
using Scope.Application.Repositories.Goals;
using Scope.Application.Repositories.GoldLedger;
using Scope.Application.Repositories.Habits;
using Scope.Application.Repositories.Inventory;
using Scope.Application.Repositories.Journal;
using Scope.Application.Repositories.KeyTransfer;
using Scope.Application.Repositories.Monsters;
using Scope.Application.Repositories.Projects;
using Scope.Application.Repositories.SilverLedger;
using Scope.Application.Repositories.Soldiers;
using Scope.Application.Repositories.Tasks;
using Scope.Application.Repositories.TimePeriods;
using Scope.Application.Repositories.Users;
using Scope.Application.Repositories.WhatsNew;

namespace Scope.Application.Repositories;

public interface IUnitOfWork : IDisposable
{
    ITaskRepository Tasks { get; }
    ITimePeriodRepository TimePeriods { get; }
    IUserRepository Users { get; }

    // Habit repositories
    IHabitUnitRepository HabitUnits { get; }
    IPremadeHabitRepository PremadeHabits { get; }
    IHabitRepository Habits { get; }
    IHabitIntervalRepository HabitIntervals { get; }
    IHabitCompletionLogRepository HabitCompletionLogs { get; }
    IHabitCompletionProjectionRepository HabitCompletionProjections { get; }

    // Soldier repositories
    ISoldierRepository Soldiers { get; }

    // Journal repositories
    IJournalEntryRepository JournalEntries { get; }
    IGuidedJournalQuestionSetRepository GuidedJournalQuestionSets { get; }

    // Goal repositories
    IGoalRepository Goals { get; }
    IGoalHabitConnectorRepository GoalHabitConnectors { get; }
    ITaskGoalConnectorRepository TaskGoalConnectors { get; }
    IPremadeGoalRepository PremadeGoals { get; }
    IPremadeTaskRepository PremadeTasks { get; }
    IPremadeGoalHabitConnectorRepository PremadeGoalHabitConnectors { get; }
    IInfocardRepository Infocards { get; }
    IPremadeInfocardRepository PremadeInfocards { get; }
    IPremadeGoalGuidedJournalRepository PremadeGoalGuidedJournals { get; }

    // Project repositories
    IProjectRepository Projects { get; }

    // Key transfer
    IKeyTransferSessionRepository KeyTransferSessions { get; }

    // Achievement repositories
    IUserAchievementRepository UserAchievements { get; }

    // Bug reports
    IBugReportRepository BugReports { get; }

    // What's new
    IWhatsNewRepository WhatsNewItems { get; }

    // Ledger repositories
    IExpLedgerEntryRepository ExpLedgerEntries { get; }
    IGoldLedgerEntryRepository GoldLedgerEntries { get; }
    ISilverLedgerEntryRepository SilverLedgerEntries { get; }

    // Checklist
    IChecklistItemRepository ChecklistItems { get; }

    // Monster repositories
    IPremadeMonsterRepository PremadeMonsters { get; }
    IPremadeDungeonRepository PremadeDungeons { get; }
    IPremadeDungeonEncounterRepository PremadeDungeonEncounters { get; }
    IPremadeDungeonMonsterRepository PremadeDungeonMonsters { get; }
    IPremadeDungeonRequiredHabitRepository PremadeDungeonRequiredHabits { get; }

    // Inventory repositories
    IItemInstanceRepository ItemInstances { get; }
    IInventoryEntryRepository InventoryEntries { get; }
    IEquippedItemRepository EquippedItems { get; }
    IDailyShopItemRepository DailyShopItems { get; }
    IWishlistItemRepository WishlistItems { get; }

    // Adventure board repositories
    IAdventureQuestRepository AdventureQuests { get; }
    IAdventureQuestMonsterRepository AdventureQuestMonsters { get; }

    // Arena repositories
    IArenaFightRepository ArenaFights { get; }

    // Battle repositories
    IDungeonFightRepository DungeonFights { get; }

    Task<int> CompleteAsync();
}
