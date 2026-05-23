using Scope.Application.Repositories;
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

namespace Scope.Application.Tests.TestUtilities;

public class MockedUnitOfWorkResult
{
    public required Mock<IUnitOfWork> UnitOfWork { get; init; }

    // Core repositories
    public required Mock<ITaskRepository> Tasks { get; init; }
    public required Mock<ITimePeriodRepository> TimePeriods { get; init; }
    public required Mock<IUserRepository> Users { get; init; }

    // Habit repositories
    public required Mock<IHabitUnitRepository> HabitUnits { get; init; }
    public required Mock<IPremadeHabitRepository> PremadeHabits { get; init; }
    public required Mock<IHabitRepository> Habits { get; init; }
    public required Mock<IHabitIntervalRepository> HabitIntervals { get; init; }
    public required Mock<IHabitCompletionLogRepository> HabitCompletionLogs { get; init; }
    public required Mock<IHabitCompletionProjectionRepository> HabitCompletionProjections { get; init; }

    // Soldier repositories
    public required Mock<ISoldierRepository> Soldiers { get; init; }

    // Journal repositories
    public required Mock<IJournalEntryRepository> JournalEntries { get; init; }

    // Goal repositories
    public required Mock<IGoalRepository> Goals { get; init; }
    public required Mock<IGoalHabitConnectorRepository> GoalHabitConnectors { get; init; }
    public required Mock<ITaskGoalConnectorRepository> TaskGoalConnectors { get; init; }
    public required Mock<IPremadeGoalRepository> PremadeGoals { get; init; }
    public required Mock<IPremadeTaskRepository> PremadeTasks { get; init; }
    public required Mock<IPremadeGoalHabitConnectorRepository> PremadeGoalHabitConnectors { get; init; }

    // Project repositories
    public required Mock<IProjectRepository> Projects { get; init; }

    // Achievement repositories
    public required Mock<IUserAchievementRepository> UserAchievements { get; init; }

    // Ledger repositories
    public required Mock<IExpLedgerEntryRepository> ExpLedgerEntries { get; init; }
    public required Mock<IGoldLedgerEntryRepository> GoldLedgerEntries { get; init; }
    public required Mock<ISilverLedgerEntryRepository> SilverLedgerEntries { get; init; }

    // Checklist repositories
    public required Mock<IChecklistItemRepository> ChecklistItems { get; init; }

    // Key transfer
    public required Mock<IKeyTransferSessionRepository> KeyTransferSessions { get; init; }

    // Bug reports
    public required Mock<IBugReportRepository> BugReports { get; init; }

    // Inventory repositories
    public required Mock<IItemInstanceRepository> ItemInstances { get; init; }
    public required Mock<IInventoryEntryRepository> InventoryEntries { get; init; }
    public required Mock<IEquippedItemRepository> EquippedItems { get; init; }
    public required Mock<IDailyShopItemRepository> DailyShopItems { get; init; }
    public required Mock<IWishlistItemRepository> WishlistItems { get; init; }

    // Adventure board repositories
    public required Mock<IAdventureQuestRepository> AdventureQuests { get; init; }
    public required Mock<IAdventureQuestMonsterRepository> AdventureQuestMonsters { get; init; }

    // Monster repositories
    public required Mock<IPremadeMonsterRepository> PremadeMonsters { get; init; }
    public required Mock<IPremadeDungeonRepository> PremadeDungeons { get; init; }
    public required Mock<IPremadeDungeonEncounterRepository> PremadeDungeonEncounters { get; init; }
    public required Mock<IPremadeDungeonMonsterRepository> PremadeDungeonMonsters { get; init; }

    // Arena repositories
    public required Mock<IArenaFightRepository> ArenaFights { get; init; }

    // Battle repositories
    public required Mock<IDungeonFightRepository> DungeonFights { get; init; }

    // Infocard repositories
    public required Mock<IInfocardRepository> Infocards { get; init; }
    public required Mock<IPremadeInfocardRepository> PremadeInfocards { get; init; }

    // Guided journal repositories
    public required Mock<IGuidedJournalQuestionSetRepository> GuidedJournalQuestionSets { get; init; }
    public required Mock<IPremadeGoalGuidedJournalRepository> PremadeGoalGuidedJournals { get; init; }

    // Premade dungeon required habit repositories
    public required Mock<IPremadeDungeonRequiredHabitRepository> PremadeDungeonRequiredHabits { get; init; }
}
