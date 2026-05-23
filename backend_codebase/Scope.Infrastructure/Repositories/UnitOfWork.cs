using AutoMapper;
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
using Scope.Application.Repositories.WhatsNew;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Repositories.Achievements;
using Scope.Infrastructure.Repositories.AdventureBoard;
using Scope.Infrastructure.Repositories.Arena;
using Scope.Infrastructure.Repositories.Battle;
using Scope.Infrastructure.Repositories.BugReports;
using Scope.Infrastructure.Repositories.Checklist;
using Scope.Infrastructure.Repositories.ExpLedger;
using Scope.Infrastructure.Repositories.Goals;
using Scope.Infrastructure.Repositories.GoldLedger;
using Scope.Infrastructure.Repositories.Habits;
using Scope.Infrastructure.Repositories.Inventory;
using Scope.Infrastructure.Repositories.Journal;
using Scope.Infrastructure.Repositories.KeyTransfer;
using Scope.Infrastructure.Repositories.Monsters;
using Scope.Infrastructure.Repositories.Projects;
using Scope.Infrastructure.Repositories.SilverLedger;
using Scope.Infrastructure.Repositories.Soldiers;
using Scope.Infrastructure.Repositories.Tasks;
using Scope.Infrastructure.Repositories.TimePeriods;
using Scope.Infrastructure.Repositories.Users;
using Scope.Infrastructure.Repositories.WhatsNew;

namespace Scope.Infrastructure.Repositories;

public class UnitOfWork : IUnitOfWork
{
    private readonly DatabaseContext _context;

    public UnitOfWork(DatabaseContext context, IMapper mapper)
    {
        _context = context;
        Tasks = new TaskRepository(_context, mapper);
        TimePeriods = new TimePeriodRepository(_context, mapper);
        Users = new UserRepository(_context, mapper);

        // Initialize habit repositories
        HabitUnits = new HabitUnitRepository(_context, mapper);
        PremadeHabits = new PremadeHabitRepository(_context, mapper);
        Habits = new HabitRepository(_context, mapper);
        HabitIntervals = new HabitIntervalRepository(_context, mapper);
        HabitCompletionLogs = new HabitCompletionLogRepository(_context, mapper);
        HabitCompletionProjections = new HabitCompletionProjectionRepository(_context, mapper);

        // Initialize soldier repository
        Soldiers = new SoldierRepository(_context, mapper);

        // Initialize journal repositories
        JournalEntries = new JournalEntryRepository(_context, mapper);
        GuidedJournalQuestionSets = new GuidedJournalQuestionSetRepository(_context, mapper);

        // Initialize goal repositories
        Goals = new GoalRepository(_context, mapper);
        GoalHabitConnectors = new GoalHabitConnectorRepository(_context, mapper);
        TaskGoalConnectors = new TaskGoalConnectorRepository(_context, mapper);
        PremadeGoals = new PremadeGoalRepository(_context, mapper);
        PremadeTasks = new PremadeTaskRepository(_context, mapper);
        PremadeGoalHabitConnectors = new PremadeGoalHabitConnectorRepository(_context, mapper);
        Infocards = new InfocardRepository(_context, mapper);
        PremadeInfocards = new PremadeInfocardRepository(_context, mapper);
        PremadeGoalGuidedJournals = new PremadeGoalGuidedJournalRepository(_context, mapper);

        // Initialize project repositories
        Projects = new ProjectRepository(_context, mapper);

        // Initialize achievement repository
        UserAchievements = new UserAchievementRepository(_context, mapper);

        // Initialize key transfer repository
        KeyTransferSessions = new KeyTransferSessionRepository(_context, mapper);

        // Initialize bug report repository
        BugReports = new BugReportRepository(_context, mapper);

        // Initialize what's new repository
        WhatsNewItems = new WhatsNewRepository(_context, mapper);

        // Initialize ledger repositories
        ExpLedgerEntries = new ExpLedgerEntryRepository(_context, mapper);
        GoldLedgerEntries = new GoldLedgerEntryRepository(_context, mapper);
        SilverLedgerEntries = new SilverLedgerEntryRepository(_context, mapper);

        // Initialize checklist repository
        ChecklistItems = new ChecklistItemRepository(_context, mapper);

        // Initialize monster repositories
        PremadeMonsters = new PremadeMonsterRepository(_context, mapper);
        PremadeDungeons = new PremadeDungeonRepository(_context, mapper);
        PremadeDungeonEncounters = new PremadeDungeonEncounterRepository(_context, mapper);
        PremadeDungeonMonsters = new PremadeDungeonMonsterRepository(_context, mapper);
        PremadeDungeonRequiredHabits = new PremadeDungeonRequiredHabitRepository(_context, mapper);

        // Initialize inventory repositories
        ItemInstances = new ItemInstanceRepository(_context, mapper);
        InventoryEntries = new InventoryEntryRepository(_context, mapper);
        EquippedItems = new EquippedItemRepository(_context, mapper);
        DailyShopItems = new DailyShopItemRepository(_context, mapper);
        WishlistItems = new WishlistItemRepository(_context, mapper);

        // Initialize adventure board repositories
        AdventureQuests = new AdventureQuestRepository(_context, mapper);
        AdventureQuestMonsters = new AdventureQuestMonsterRepository(_context, mapper);

        // Initialize arena repository
        ArenaFights = new ArenaFightRepository(_context, mapper);

        // Initialize battle repository
        DungeonFights = new DungeonFightRepository(_context, mapper);
    }

    public ITaskRepository Tasks { get; }
    public ITimePeriodRepository TimePeriods { get; }
    public IUserRepository Users { get; }

    // Habit repositories
    public IHabitUnitRepository HabitUnits { get; }
    public IPremadeHabitRepository PremadeHabits { get; }
    public IHabitRepository Habits { get; }
    public IHabitIntervalRepository HabitIntervals { get; }
    public IHabitCompletionLogRepository HabitCompletionLogs { get; }
    public IHabitCompletionProjectionRepository HabitCompletionProjections { get; }

    // Soldier repositories
    public ISoldierRepository Soldiers { get; }

    // Journal repositories
    public IJournalEntryRepository JournalEntries { get; }
    public IGuidedJournalQuestionSetRepository GuidedJournalQuestionSets { get; }

    // Goal repositories
    public IGoalRepository Goals { get; }
    public IGoalHabitConnectorRepository GoalHabitConnectors { get; }
    public ITaskGoalConnectorRepository TaskGoalConnectors { get; }
    public IPremadeGoalRepository PremadeGoals { get; }
    public IPremadeTaskRepository PremadeTasks { get; }
    public IPremadeGoalHabitConnectorRepository PremadeGoalHabitConnectors { get; }
    public IInfocardRepository Infocards { get; }
    public IPremadeInfocardRepository PremadeInfocards { get; }
    public IPremadeGoalGuidedJournalRepository PremadeGoalGuidedJournals { get; }

    // Project repositories
    public IProjectRepository Projects { get; }

    // Achievement repositories
    public IUserAchievementRepository UserAchievements { get; }

    // Key transfer
    public IKeyTransferSessionRepository KeyTransferSessions { get; }

    // Bug reports
    public IBugReportRepository BugReports { get; }

    // What's new
    public IWhatsNewRepository WhatsNewItems { get; }

    // Ledger repositories
    public IExpLedgerEntryRepository ExpLedgerEntries { get; }
    public IGoldLedgerEntryRepository GoldLedgerEntries { get; }
    public ISilverLedgerEntryRepository SilverLedgerEntries { get; }

    // Checklist
    public IChecklistItemRepository ChecklistItems { get; }

    // Monster repositories
    public IPremadeMonsterRepository PremadeMonsters { get; }
    public IPremadeDungeonRepository PremadeDungeons { get; }
    public IPremadeDungeonEncounterRepository PremadeDungeonEncounters { get; }
    public IPremadeDungeonMonsterRepository PremadeDungeonMonsters { get; }
    public IPremadeDungeonRequiredHabitRepository PremadeDungeonRequiredHabits { get; }

    // Inventory repositories
    public IItemInstanceRepository ItemInstances { get; }
    public IInventoryEntryRepository InventoryEntries { get; }
    public IEquippedItemRepository EquippedItems { get; }
    public IDailyShopItemRepository DailyShopItems { get; }
    public IWishlistItemRepository WishlistItems { get; }

    // Adventure board repositories
    public IAdventureQuestRepository AdventureQuests { get; }
    public IAdventureQuestMonsterRepository AdventureQuestMonsters { get; }

    // Arena repositories
    public IArenaFightRepository ArenaFights { get; }

    // Battle repositories
    public IDungeonFightRepository DungeonFights { get; }

    public async Task<int> CompleteAsync()
    {
        return await _context.SaveChangesAsync();
    }

    public void Dispose()
    {
        _context.Dispose();
    }
}
