using Scope.Application.DataContracts;
using Scope.Application.Handlers.SyncChanges;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain.Entities.Goals;
using Scope.Domain.Entities.Tasks;
using Scope.Domain.Entities.TimePeriods;
using Scope.Domain.Entities.Users;

namespace Scope.Application.Tests.Handlers.SyncHandlers.SyncChanges;

public class SyncChangesCommandHandlerTests : HandlerTestBase
{
    private SyncChangesCommand CreateEmptyCommand() =>
        new()
        {
            TasksForSync = [],
            TimePeriodsForSync = [],
            HabitUnitsForSync = [],
            HabitsForSync = [],
            HabitIntervalsForSync = [],
            HabitCompletionLogsForSync = [],
            HabitCompletionProjectionsForSync = [],
            SoldiersForSync = [],
            JournalEntriesForSync = [],
            GoalsForSync = [],
            GoalHabitConnectorsForSync = [],
            TaskGoalConnectorsForSync = [],
            PremadeGoalsForSync = [],
            PremadeTasksForSync = [],
            PremadeGoalHabitConnectorsForSync = [],
            ProjectsForSync = [],
            UserAchievementsForSync = [],
            ChecklistItemsForSync = [],
            ItemInstancesForSync = [],
            InventoryEntriesForSync = [],
            EquippedItemsForSync = [],
            DailyShopItemsForSync = [],
            WishlistItemsForSync = [],
            AdventureQuestsForSync = [],
            AdventureQuestMonstersForSync = [],
            ArenaFightsForSync = [],
            PremadeMonstersForSync = [],
            PremadeDungeonsForSync = [],
            PremadeDungeonEncountersForSync = [],
            PremadeDungeonMonstersForSync = [],
            LastSyncTime = DateTime.MinValue,
        };

    private void SetupEmptyServerResponses(string userId, DateTime lastSyncTime)
    {
        Uow.Tasks.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime)).ReturnsAsync([]);
        Uow.HabitUnits.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime)).ReturnsAsync([]);
        Uow.PremadeHabits.Setup(r => r.FindUpdatedSinceAsync(lastSyncTime)).ReturnsAsync([]);
        Uow.Habits.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime)).ReturnsAsync([]);
        Uow.HabitIntervals.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime))
            .ReturnsAsync([]);
        Uow.HabitCompletionLogs.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime))
            .ReturnsAsync([]);
        Uow.HabitCompletionProjections.Setup(r => r.FindUpdatedSinceAsync(lastSyncTime))
            .ReturnsAsync([]);
        Uow.Soldiers.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime)).ReturnsAsync([]);
        Uow.JournalEntries.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime))
            .ReturnsAsync([]);
        Uow.Goals.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime)).ReturnsAsync([]);
        Uow.GoalHabitConnectors.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime))
            .ReturnsAsync([]);
        Uow.TaskGoalConnectors.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime))
            .ReturnsAsync([]);
        Uow.PremadeGoals.Setup(r => r.FindUpdatedSinceAsync(lastSyncTime)).ReturnsAsync([]);
        Uow.PremadeTasks.Setup(r => r.FindUpdatedSinceAsync(lastSyncTime)).ReturnsAsync([]);
        Uow.PremadeGoalHabitConnectors.Setup(r => r.FindUpdatedSinceAsync(lastSyncTime))
            .ReturnsAsync([]);
        Uow.Projects.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime)).ReturnsAsync([]);
        Uow.UserAchievements.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime))
            .ReturnsAsync([]);
        Uow.ChecklistItems.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime))
            .ReturnsAsync([]);
        Uow.ItemInstances.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime))
            .ReturnsAsync([]);
        Uow.InventoryEntries.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime))
            .ReturnsAsync([]);
        Uow.EquippedItems.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime))
            .ReturnsAsync([]);
        Uow.DailyShopItems.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime))
            .ReturnsAsync([]);
        Uow.WishlistItems.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime))
            .ReturnsAsync([]);
        Uow.AdventureQuests.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime))
            .ReturnsAsync([]);
        Uow.AdventureQuestMonsters.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime))
            .ReturnsAsync([]);
        Uow.ArenaFights.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime)).ReturnsAsync([]);
        Uow.Infocards.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime)).ReturnsAsync([]);
        Uow.DungeonFights.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime))
            .ReturnsAsync([]);
        Uow.PremadeMonsters.Setup(r => r.FindUpdatedSinceAsync(lastSyncTime)).ReturnsAsync([]);
        Uow.PremadeDungeons.Setup(r => r.FindUpdatedSinceAsync(lastSyncTime)).ReturnsAsync([]);
        Uow.PremadeDungeonEncounters.Setup(r => r.FindUpdatedSinceAsync(lastSyncTime))
            .ReturnsAsync([]);
        Uow.PremadeDungeonMonsters.Setup(r => r.FindUpdatedSinceAsync(lastSyncTime))
            .ReturnsAsync([]);
        Uow.PremadeInfocards.Setup(r => r.FindUpdatedSinceAsync(lastSyncTime)).ReturnsAsync([]);
        Uow.GuidedJournalQuestionSets.Setup(r => r.FindUpdatedSinceAsync(lastSyncTime))
            .ReturnsAsync([]);
        Uow.PremadeGoalGuidedJournals.Setup(r => r.FindUpdatedSinceAsync(lastSyncTime))
            .ReturnsAsync([]);
        Uow.PremadeDungeonRequiredHabits.Setup(r => r.FindUpdatedSinceAsync(lastSyncTime))
            .ReturnsAsync([]);
        Uow.TimePeriods.Setup(r =>
                r.FindByIdsUpdatedSinceAsync(It.IsAny<List<string>>(), It.IsAny<DateTime>())
            )
            .ReturnsAsync([]);
        Uow.Users.Setup(r => r.FindUpdatedSinceAsync(userId, lastSyncTime))
            .ReturnsAsync((User?)null);
    }

    // Stubs Users.GetByIdAsync to return a fresh user with no ResetAt.
    private void SetupDefaultUser(string userId = "user-1") =>
        Uow
            .Users.Setup(r => r.GetByIdAsync(userId))
            .ReturnsAsync(new UserBuilder().WithId(userId).Build());

    private void SetupEmptyExistingIds()
    {
        Uow.Tasks.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.TimePeriods.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.HabitUnits.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.PremadeHabits.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.Habits.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.HabitIntervals.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.HabitCompletionLogs.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.HabitCompletionProjections.Setup(r =>
                r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>())
            )
            .ReturnsAsync(new HashSet<string>());
        Uow.Soldiers.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.JournalEntries.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.Goals.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.GoalHabitConnectors.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.TaskGoalConnectors.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.Projects.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.UserAchievements.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.ChecklistItems.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.ItemInstances.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.InventoryEntries.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.EquippedItems.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.DailyShopItems.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.WishlistItems.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.AdventureQuests.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.AdventureQuestMonsters.Setup(r =>
                r.GetExistingIdsAsync(
                    It.IsAny<IEnumerable<string>>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync(new HashSet<string>());
        Uow.ArenaFights.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.Infocards.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
        Uow.DungeonFights.Setup(r => r.GetExistingIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new HashSet<string>());
    }

    [Fact]
    public async Task ShouldReturnSyncPerformedAt_AsHandlerStartMinusSafetyMargin()
    {
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        SetupDefaultUser();
        SetupEmptyExistingIds();
        SetupEmptyServerResponses("user-1", DateTime.MinValue);

        var before = DateTime.UtcNow;
        var result = (SyncChangesSucceededResult)await Mediator.Send(CreateEmptyCommand());
        var after = DateTime.UtcNow;

        var margin = TimeSpan.FromMinutes(10);
        result.SyncPerformedAt.Should().BeOnOrAfter(before - margin);
        result.SyncPerformedAt.Should().BeOnOrBefore(after - margin);
    }

    [Fact]
    public async Task ShouldStripEncryptedEncryptionKey_FromSyncedUsers()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        SetupDefaultUser();
        SetupEmptyExistingIds();

        var user = new UserBuilder()
            .WithId("user-1")
            .WithEncryptedEncryptionKey("super-secret-key")
            .Build();

        // Setup empty server responses first, then override user to return our test user
        SetupEmptyServerResponses("user-1", DateTime.MinValue);
        Uow.Users.Setup(r => r.FindUpdatedSinceAsync("user-1", DateTime.MinValue))
            .ReturnsAsync(user);

        var command = CreateEmptyCommand();

        // Act
        var result = (SyncChangesSucceededResult)await Mediator.Send(command);

        // Assert - encryption key stripped from sync response
        result.SyncedUsers.Should().HaveCount(1);
        result.SyncedUsers[0].EncryptedEncryptionKey.Should().BeNull();
    }

    [Fact]
    public async Task ShouldCallCompleteAsync_Once()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        SetupDefaultUser();
        SetupEmptyExistingIds();
        SetupEmptyServerResponses("user-1", DateTime.MinValue);

        var command = CreateEmptyCommand();

        // Act
        await Mediator.Send(command);

        // Assert
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Once);
    }

    // Group B: time-period smart fetching.

    [Fact]
    public async Task ShouldCollectReferencedTimePeriods_FromTasksJournalsAndGoals()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        SetupDefaultUser();
        SetupEmptyExistingIds();
        SetupEmptyServerResponses("user-1", DateTime.MinValue);

        var taskData = CreateTaskData("task-1", timePeriodId: "tp-from-task");
        var journalData = CreateJournalEntryData("journal-1", timePeriodId: "tp-from-journal");
        var goalData = CreateGoalData("goal-1", timePeriodId: "tp-from-goal");

        // Override TimePeriods to capture the IDs passed to FindByIdsUpdatedSinceAsync
        List<string>? capturedIds = null;
        Uow.TimePeriods.Setup(r =>
                r.FindByIdsUpdatedSinceAsync(It.IsAny<List<string>>(), It.IsAny<DateTime>())
            )
            .Callback<List<string>, DateTime>((ids, _) => capturedIds = ids)
            .ReturnsAsync([]);

        var command = CreateEmptyCommand() with
        {
            TasksForSync = [taskData],
            JournalEntriesForSync = [journalData],
            GoalsForSync = [goalData],
        };

        // Act
        await Mediator.Send(command);

        // Assert - time period IDs collected from all three entity types
        capturedIds.Should().NotBeNull();
        capturedIds.Should().Contain("tp-from-task");
        capturedIds.Should().Contain("tp-from-journal");
        capturedIds.Should().Contain("tp-from-goal");
    }

    [Fact]
    public async Task ShouldIncludeClientNewTimePeriods_InReferencedIds()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        SetupDefaultUser();
        SetupEmptyExistingIds();
        SetupEmptyServerResponses("user-1", DateTime.MinValue);

        var timePeriodData = new TimePeriodData
        {
            Id = "tp-new-client",
            TimeValue = DateTime.UtcNow,
            TimePeriodType = TimePeriodType.Day,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };

        List<string>? capturedIds = null;
        Uow.TimePeriods.Setup(r =>
                r.FindByIdsUpdatedSinceAsync(It.IsAny<List<string>>(), It.IsAny<DateTime>())
            )
            .Callback<List<string>, DateTime>((ids, _) => capturedIds = ids)
            .ReturnsAsync([]);

        var command = CreateEmptyCommand() with { TimePeriodsForSync = [timePeriodData] };

        // Act
        await Mediator.Send(command);

        // Assert - client's new time period ID included in referenced set
        capturedIds.Should().NotBeNull();
        capturedIds.Should().Contain("tp-new-client");
    }

    // Group D: error handling and repository failures.

    [Fact]
    public async Task ShouldNotRunPostCommitWorkOrReturnResult_WhenCompleteAsyncFails()
    {
        // Regression: if CompleteAsync throws, no post-commit side effect
        // (wishlist GCS purge, premade-habit STEP 4 fetch) may execute. The
        // sibling ShouldThrowException_WhenCompleteAsyncFails test only
        // asserts the exception propagates; this one asserts the gating.

        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        SetupDefaultUser();
        SetupEmptyExistingIds();
        SetupEmptyServerResponses("user-1", DateTime.MinValue);

        Uow.UnitOfWork.Setup(u => u.CompleteAsync())
            .ThrowsAsync(new Exception("Transaction deadlock"));

        var command = CreateEmptyCommand();

        // Act
        var act = () => Mediator.Send(command);

        // Assert - the throw itself is already covered by the sibling test.
        // The new assertions are on what did NOT happen.
        await act.Should().ThrowAsync<Exception>().WithMessage("Transaction deadlock");

        // Post-commit wishlist GCS purge must not have run.
        Uow.WishlistItems.Verify(
            r => r.PurgeSoftDeletedImageFilenamesAsync(It.IsAny<string>()),
            Times.Never,
            "PurgeSoftDeletedImageFilenamesAsync runs after CompleteAsync and "
                + "must not execute if the commit threw. If this fires, the "
                + "handler is leaking post-commit side effects on failed syncs."
        );

        // STEP 4 fetch of linked custom premade habits runs after
        // CompleteAsync - also gated on commit success. If the commit threw,
        // this repository call must not have happened.
        Uow.PremadeHabits.Verify(
            r => r.GetByIdsAsync(It.IsAny<IEnumerable<string>>()),
            Times.Never,
            "STEP 4 premade-habit fetch must be gated on commit success. "
                + "If this fires, post-commit work is running after a failed "
                + "CompleteAsync - SyncPerformedAt would no longer imply "
                + "a committed write."
        );
    }

    [Fact]
    public async Task ShouldNotCommit_WhenMidStepRepositoryFailsBeforeLaterEntities()
    {
        // Arrange - Tasks STEP 2 succeeds, Habits STEP 2 fails
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        SetupDefaultUser();
        SetupEmptyExistingIds();
        SetupEmptyServerResponses("user-1", DateTime.MinValue);

        // Override Habits to throw after Tasks has already been fetched
        Uow.Habits.Setup(r => r.FindUpdatedSinceAsync("user-1", DateTime.MinValue))
            .ThrowsAsync(new Exception("Timeout on habits query"));

        var command = CreateEmptyCommand();

        // Act
        var act = () => Mediator.Send(command);

        // Assert - failure mid-STEP-2 prevents commit
        await act.Should().ThrowAsync<Exception>().WithMessage("Timeout on habits query");
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never);
    }

    // Helpers.

    private static TaskData CreateTaskData(string id, string timePeriodId = "tp-1")
    {
        return new TaskData
        {
            Id = id,
            UserId = "user-1",
            Name = "Test Task",
            Description = "desc",
            Priority = TaskPriorityType.Normal,
            Difficulty = 3,
            IsCompleted = false,
            TimePeriodId = timePeriodId,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };
    }

    private static JournalEntryData CreateJournalEntryData(string id, string timePeriodId = "tp-1")
    {
        return new JournalEntryData
        {
            Id = id,
            UserId = "user-1",
            Headline = "Test",
            Content = "Test content",
            TimePeriodId = timePeriodId,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };
    }

    private static GoalData CreateGoalData(string id, string timePeriodId = "tp-1")
    {
        return new GoalData
        {
            Id = id,
            UserId = "user-1",
            Name = "Test Goal",
            Description = "desc",
            TimePeriodId = timePeriodId,
            CategoryType = GoalCategoryType.Fitness,
            IsCompleted = false,
            Started = DateTime.UtcNow,

            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };
    }

    [Fact]
    public async Task ShouldReturnResetRequired_WhenClientResetAtUtcIsNullAndUserHasResetAt()
    {
        // Arrange - user was reset at T; client has never observed a
        // reset (ClientResetAtUtc == null). Barrier must trip.
        var resetAt = new DateTime(2026, 4, 10, 12, 0, 0, DateTimeKind.Utc);
        var user = new UserBuilder().WithId("user-1").WithResetAt(resetAt).Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        var command = CreateEmptyCommand() with { ClientResetAtUtc = null };

        // Act
        var result = await Mediator.Send(command);

        // Assert
        result.Should().BeOfType<SyncChangesResetRequiredResult>();
        ((SyncChangesResetRequiredResult)result).ServerResetAtUtc.Should().Be(resetAt);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }
}
