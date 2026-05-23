using System.Reflection;
using Microsoft.Extensions.DependencyInjection;
using Scope.Application.Handlers.SyncChanges.Descriptors;
using Scope.Application.Handlers.SyncChanges.Services;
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
using Scope.Application.Services;

namespace Scope.Application.Tests.TestUtilities;

public class MockedIocBuilder
{
    private readonly IServiceCollection _serviceCollection = new ServiceCollection();

    public MockedIocBuilder()
    {
        _serviceCollection.AddLogging();
    }

    public MockedIocBuilder AddMediatR(Assembly handlerAssembly)
    {
        _serviceCollection.AddMediatR(cfg => cfg.RegisterServicesFromAssembly(handlerAssembly));
        return this;
    }

    public MockedIocBuilder AddAutoMapper(Assembly mappingAssembly)
    {
        _serviceCollection.AddAutoMapper(mappingAssembly);
        return this;
    }

    public MockedIocBuilder AddMockedUnitOfWorkWithAllRepositories(
        out MockedUnitOfWorkResult result
    )
    {
        var tasks = new Mock<ITaskRepository>();
        var timePeriods = new Mock<ITimePeriodRepository>();
        var users = new Mock<IUserRepository>();
        var habitUnits = new Mock<IHabitUnitRepository>();
        var premadeHabits = new Mock<IPremadeHabitRepository>();
        var habits = new Mock<IHabitRepository>();
        var habitIntervals = new Mock<IHabitIntervalRepository>();
        var habitCompletionLogs = new Mock<IHabitCompletionLogRepository>();
        var habitCompletionProjections = new Mock<IHabitCompletionProjectionRepository>();
        var soldiers = new Mock<ISoldierRepository>();
        var journalEntries = new Mock<IJournalEntryRepository>();
        var goals = new Mock<IGoalRepository>();
        var goalHabitConnectors = new Mock<IGoalHabitConnectorRepository>();
        var taskGoalConnectors = new Mock<ITaskGoalConnectorRepository>();
        var premadeGoals = new Mock<IPremadeGoalRepository>();
        var premadeTasks = new Mock<IPremadeTaskRepository>();
        var premadeGoalHabitConnectors = new Mock<IPremadeGoalHabitConnectorRepository>();
        var projects = new Mock<IProjectRepository>();
        var userAchievements = new Mock<IUserAchievementRepository>();
        var expLedgerEntries = new Mock<IExpLedgerEntryRepository>();
        var goldLedgerEntries = new Mock<IGoldLedgerEntryRepository>();
        var silverLedgerEntries = new Mock<ISilverLedgerEntryRepository>();
        var checklistItems = new Mock<IChecklistItemRepository>();
        var keyTransferSessions = new Mock<IKeyTransferSessionRepository>();
        var bugReports = new Mock<IBugReportRepository>();
        var itemInstances = new Mock<IItemInstanceRepository>();
        var inventoryEntries = new Mock<IInventoryEntryRepository>();
        var equippedItems = new Mock<IEquippedItemRepository>();
        var dailyShopItems = new Mock<IDailyShopItemRepository>();
        var adventureQuests = new Mock<IAdventureQuestRepository>();
        var adventureQuestMonsters = new Mock<IAdventureQuestMonsterRepository>();
        var premadeMonsters = new Mock<IPremadeMonsterRepository>();
        var premadeDungeons = new Mock<IPremadeDungeonRepository>();
        var premadeDungeonEncounters = new Mock<IPremadeDungeonEncounterRepository>();
        var premadeDungeonMonsters = new Mock<IPremadeDungeonMonsterRepository>();
        var arenaFights = new Mock<IArenaFightRepository>();
        var dungeonFights = new Mock<IDungeonFightRepository>();
        var infocards = new Mock<IInfocardRepository>();
        var premadeInfocards = new Mock<IPremadeInfocardRepository>();
        var guidedJournalQuestionSets = new Mock<IGuidedJournalQuestionSetRepository>();
        var premadeGoalGuidedJournals = new Mock<IPremadeGoalGuidedJournalRepository>();
        var premadeDungeonRequiredHabits = new Mock<IPremadeDungeonRequiredHabitRepository>();
        var wishlistItems = new Mock<IWishlistItemRepository>();

        var unitOfWork = new Mock<IUnitOfWork>();
        unitOfWork.Setup(u => u.Tasks).Returns(tasks.Object);
        unitOfWork.Setup(u => u.TimePeriods).Returns(timePeriods.Object);
        unitOfWork.Setup(u => u.Users).Returns(users.Object);
        unitOfWork.Setup(u => u.HabitUnits).Returns(habitUnits.Object);
        unitOfWork.Setup(u => u.PremadeHabits).Returns(premadeHabits.Object);
        unitOfWork.Setup(u => u.Habits).Returns(habits.Object);
        unitOfWork.Setup(u => u.HabitIntervals).Returns(habitIntervals.Object);
        unitOfWork.Setup(u => u.HabitCompletionLogs).Returns(habitCompletionLogs.Object);
        unitOfWork
            .Setup(u => u.HabitCompletionProjections)
            .Returns(habitCompletionProjections.Object);
        unitOfWork.Setup(u => u.Soldiers).Returns(soldiers.Object);
        unitOfWork.Setup(u => u.JournalEntries).Returns(journalEntries.Object);
        unitOfWork.Setup(u => u.Goals).Returns(goals.Object);
        unitOfWork.Setup(u => u.GoalHabitConnectors).Returns(goalHabitConnectors.Object);
        unitOfWork.Setup(u => u.TaskGoalConnectors).Returns(taskGoalConnectors.Object);
        unitOfWork.Setup(u => u.PremadeGoals).Returns(premadeGoals.Object);
        unitOfWork.Setup(u => u.PremadeTasks).Returns(premadeTasks.Object);
        unitOfWork
            .Setup(u => u.PremadeGoalHabitConnectors)
            .Returns(premadeGoalHabitConnectors.Object);
        unitOfWork.Setup(u => u.Projects).Returns(projects.Object);
        unitOfWork.Setup(u => u.UserAchievements).Returns(userAchievements.Object);
        unitOfWork.Setup(u => u.ExpLedgerEntries).Returns(expLedgerEntries.Object);
        unitOfWork.Setup(u => u.GoldLedgerEntries).Returns(goldLedgerEntries.Object);
        unitOfWork.Setup(u => u.SilverLedgerEntries).Returns(silverLedgerEntries.Object);
        unitOfWork.Setup(u => u.ChecklistItems).Returns(checklistItems.Object);
        unitOfWork.Setup(u => u.KeyTransferSessions).Returns(keyTransferSessions.Object);
        unitOfWork.Setup(u => u.BugReports).Returns(bugReports.Object);
        unitOfWork.Setup(u => u.ItemInstances).Returns(itemInstances.Object);
        unitOfWork.Setup(u => u.InventoryEntries).Returns(inventoryEntries.Object);
        unitOfWork.Setup(u => u.EquippedItems).Returns(equippedItems.Object);
        unitOfWork.Setup(u => u.DailyShopItems).Returns(dailyShopItems.Object);
        unitOfWork.Setup(u => u.WishlistItems).Returns(wishlistItems.Object);
        unitOfWork.Setup(u => u.AdventureQuests).Returns(adventureQuests.Object);
        unitOfWork.Setup(u => u.AdventureQuestMonsters).Returns(adventureQuestMonsters.Object);
        unitOfWork.Setup(u => u.PremadeMonsters).Returns(premadeMonsters.Object);
        unitOfWork.Setup(u => u.PremadeDungeons).Returns(premadeDungeons.Object);
        unitOfWork.Setup(u => u.PremadeDungeonEncounters).Returns(premadeDungeonEncounters.Object);
        unitOfWork.Setup(u => u.PremadeDungeonMonsters).Returns(premadeDungeonMonsters.Object);
        unitOfWork.Setup(u => u.ArenaFights).Returns(arenaFights.Object);
        unitOfWork.Setup(u => u.DungeonFights).Returns(dungeonFights.Object);
        unitOfWork.Setup(u => u.Infocards).Returns(infocards.Object);
        unitOfWork.Setup(u => u.PremadeInfocards).Returns(premadeInfocards.Object);
        unitOfWork
            .Setup(u => u.GuidedJournalQuestionSets)
            .Returns(guidedJournalQuestionSets.Object);
        unitOfWork
            .Setup(u => u.PremadeGoalGuidedJournals)
            .Returns(premadeGoalGuidedJournals.Object);
        unitOfWork
            .Setup(u => u.PremadeDungeonRequiredHabits)
            .Returns(premadeDungeonRequiredHabits.Object);

        // Default CompleteAsync to return 1 (success)
        unitOfWork.Setup(u => u.CompleteAsync()).ReturnsAsync(1);

        // Default ledger dedup lookups to "no duplicates" so existing tests stay green.
        // Tests that need to simulate pre-existing keys override these setups individually.
        goldLedgerEntries
            .Setup(r =>
                r.FindExistingIdempotencyKeysAsync(
                    It.IsAny<string>(),
                    It.IsAny<IEnumerable<string>>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync(new HashSet<string>());
        silverLedgerEntries
            .Setup(r =>
                r.FindExistingIdempotencyKeysAsync(
                    It.IsAny<string>(),
                    It.IsAny<IEnumerable<string>>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync(new HashSet<string>());
        expLedgerEntries
            .Setup(r =>
                r.FindExistingIdempotencyKeysAsync(
                    It.IsAny<string>(),
                    It.IsAny<IEnumerable<string>>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync(new HashSet<string>());

        _serviceCollection.AddSingleton(unitOfWork.Object);

        result = new MockedUnitOfWorkResult
        {
            UnitOfWork = unitOfWork,
            Tasks = tasks,
            TimePeriods = timePeriods,
            Users = users,
            HabitUnits = habitUnits,
            PremadeHabits = premadeHabits,
            Habits = habits,
            HabitIntervals = habitIntervals,
            HabitCompletionLogs = habitCompletionLogs,
            HabitCompletionProjections = habitCompletionProjections,
            Soldiers = soldiers,
            JournalEntries = journalEntries,
            Goals = goals,
            GoalHabitConnectors = goalHabitConnectors,
            TaskGoalConnectors = taskGoalConnectors,
            PremadeGoals = premadeGoals,
            PremadeTasks = premadeTasks,
            PremadeGoalHabitConnectors = premadeGoalHabitConnectors,
            Projects = projects,
            UserAchievements = userAchievements,
            ExpLedgerEntries = expLedgerEntries,
            GoldLedgerEntries = goldLedgerEntries,
            SilverLedgerEntries = silverLedgerEntries,
            ChecklistItems = checklistItems,
            KeyTransferSessions = keyTransferSessions,
            BugReports = bugReports,
            ItemInstances = itemInstances,
            InventoryEntries = inventoryEntries,
            EquippedItems = equippedItems,
            DailyShopItems = dailyShopItems,
            WishlistItems = wishlistItems,
            AdventureQuests = adventureQuests,
            AdventureQuestMonsters = adventureQuestMonsters,
            PremadeMonsters = premadeMonsters,
            PremadeDungeons = premadeDungeons,
            PremadeDungeonEncounters = premadeDungeonEncounters,
            PremadeDungeonMonsters = premadeDungeonMonsters,
            ArenaFights = arenaFights,
            DungeonFights = dungeonFights,
            Infocards = infocards,
            PremadeInfocards = premadeInfocards,
            GuidedJournalQuestionSets = guidedJournalQuestionSets,
            PremadeGoalGuidedJournals = premadeGoalGuidedJournals,
            PremadeDungeonRequiredHabits = premadeDungeonRequiredHabits,
        };

        return this;
    }

    public MockedIocBuilder AddMockedCurrentUserService(out Mock<ICurrentUserService> mock)
    {
        mock = new Mock<ICurrentUserService>();
        _serviceCollection.AddSingleton(mock.Object);
        return this;
    }

    public MockedIocBuilder AddMockedGcsStorageService(out Mock<IGcsStorageService> mock)
    {
        mock = new Mock<IGcsStorageService>();
        _serviceCollection.AddSingleton(mock.Object);
        return this;
    }

    public MockedIocBuilder AddSingleton<T>(T instance)
        where T : class
    {
        _serviceCollection.AddSingleton(instance);
        return this;
    }

    // Registers the real sync collaborator classes. They run against the
    // mocked IUnitOfWork and service interfaces, so tests still drive
    // behaviour through those mocks without stubbing each collaborator.
    public MockedIocBuilder AddSyncCollaborators()
    {
        _serviceCollection.AddScoped<SyncPreconditionGate>();
        _serviceCollection.AddScoped<ChecklistSelfHealer>();
        _serviceCollection.AddScoped<DailyEntityCleanupService>();
        _serviceCollection.AddScoped<WishlistBlobPurger>();
        _serviceCollection.AddScoped<PremadeHabitDependencyAugmenter>();
        _serviceCollection.AddScoped<SyncEntityDescriptorRegistry>();
        _serviceCollection.AddScoped<TimePeriodSyncStep>();
        return this;
    }

    public ServiceProvider Build()
    {
        return _serviceCollection.BuildServiceProvider();
    }
}
