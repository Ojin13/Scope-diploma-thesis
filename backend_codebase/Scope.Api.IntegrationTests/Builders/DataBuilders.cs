using Scope.Application.DataContracts;
using Scope.Domain.Entities.Checklist;
using Scope.Domain.Entities.Goals;
using Scope.Domain.Entities.Habits;
using Scope.Domain.Entities.Inventory;
using Scope.Domain.Entities.Tasks;
using Scope.Domain.Entities.TimePeriods;

namespace Scope.Api.IntegrationTests.Builders;

// Factory methods returning fully-populated *Data records with sensible
// defaults. Tests use the `with` expression to override only the fields
// that matter to the scenario, e.g. DataBuilders.Task(userId) with { Name = "..." }.
// Only entity types used by current tests are covered - add more as needed.
public static class DataBuilders
{
    public static string NewId() => Guid.NewGuid().ToString();

    public static TimePeriodData TimePeriod(string? id = null, DateTime? updatedAt = null) =>
        new()
        {
            Id = id ?? NewId(),
            TimeValue = TestClock.BaseUtc,
            TimePeriodType = TimePeriodType.Day,
            CreatedAt = TestClock.BaseUtc,
            UpdatedAt = updatedAt ?? TestClock.BaseUtc,
            IsDeleted = false,
        };

    public static TaskData Task(
        string userId,
        string timePeriodId,
        string? id = null,
        DateTime? updatedAt = null
    ) =>
        new()
        {
            Id = id ?? NewId(),
            UserId = userId,
            Name = "Test task",
            Description = "",
            Priority = TaskPriorityType.Normal,
            Difficulty = 1,
            IsCompleted = false,
            TimePeriodId = timePeriodId,
            CreatedAt = TestClock.BaseUtc,
            UpdatedAt = updatedAt ?? TestClock.BaseUtc,
            IsDeleted = false,
        };

    public static HabitUnitData HabitUnit(
        string userId,
        string? id = null,
        bool isGlobal = false,
        bool isTemplate = false,
        DateTime? updatedAt = null
    ) =>
        new()
        {
            Id = id ?? NewId(),
            UserId = isGlobal || isTemplate ? null : userId,
            Name = "Test unit",
            UnitType = UnitType.Time,
            IsGlobal = isGlobal,
            IsArchived = false,
            IsTemplate = isTemplate,
            IsClonedFromPremade = false,
            CreatedAt = TestClock.BaseUtc,
            UpdatedAt = updatedAt ?? TestClock.BaseUtc,
            IsDeleted = false,
        };

    public static HabitIntervalData HabitInterval(
        string userId,
        string habitUnitId,
        string goalUnitId,
        string? id = null,
        string? habitId = null,
        bool isGlobal = false,
        bool isTemplate = false,
        DateTime? updatedAt = null
    ) =>
        new()
        {
            Id = id ?? NewId(),
            UserId = isGlobal || isTemplate ? null : userId,
            HabitId = habitId,
            GoalIntervalType = GoalIntervalType.PerDay,
            ShowHabitIntervalType = ShowHabitIntervalType.Daily,
            ShowHabitOnDays = "1111111",
            StartDate = TestClock.BaseUtc,
            CompletionGoal = 1,
            IsGlobal = isGlobal,
            HabitUnitId = habitUnitId,
            GoalUnitId = goalUnitId,
            IsTemplate = isTemplate,
            CreatedAt = TestClock.BaseUtc,
            UpdatedAt = updatedAt ?? TestClock.BaseUtc,
            IsDeleted = false,
        };

    public static HabitData Habit(
        string userId,
        string unitId,
        string? id = null,
        DateTime? updatedAt = null
    ) =>
        new()
        {
            Id = id ?? NewId(),
            UserId = userId,
            Name = "Test habit",
            Description = "",
            IsBadHabit = false,
            IsPublished = false,
            UnitId = unitId,
            CategoryType = HabitCategoryType.Health,
            IconCode = "icon",
            StartDate = TestClock.BaseUtc,
            CreatedAt = TestClock.BaseUtc,
            UpdatedAt = updatedAt ?? TestClock.BaseUtc,
            IsDeleted = false,
        };

    public static ChecklistItemData ChecklistItem(
        string userId,
        ChecklistItemType itemType,
        bool isCompleted = true,
        string? id = null,
        DateTime? updatedAt = null
    ) =>
        new()
        {
            Id = id ?? NewId(),
            UserId = userId,
            ItemType = itemType,
            IsCompleted = isCompleted,
            CompletedAtUtc = isCompleted ? TestClock.BaseUtc : null,
            CreatedAt = TestClock.BaseUtc,
            UpdatedAt = updatedAt ?? TestClock.BaseUtc,
            IsDeleted = false,
        };

    public static WishlistItemData WishlistItem(
        string userId,
        string? id = null,
        string? imageFilename = null,
        DateTime? updatedAt = null
    ) =>
        new()
        {
            Id = id ?? NewId(),
            UserId = userId,
            Name = "Test wishlist item",
            Description = null,
            ImageFilename = imageFilename,
            SilverPrice = 100,
            Status = WishlistItemStatus.Active,
            CreatedAt = TestClock.BaseUtc,
            UpdatedAt = updatedAt ?? TestClock.BaseUtc,
            IsDeleted = false,
        };

    public static DailyShopItemData DailyShopItem(
        string userId,
        string? id = null,
        DateTime? updatedAt = null
    ) =>
        new()
        {
            Id = id ?? NewId(),
            UserId = userId,
            Name = "Test item",
            Description = "",
            ImagePath = "path",
            ItemType = ItemType.Weapon,
            BaseStats = "{}",
            BonusStats = "{}",
            BuyPrice = 100,
            ItemLevel = 1,
            Rarity = ItemRarity.Common,
            TemplateId = "template-1",
            CreatedAt = TestClock.BaseUtc,
            UpdatedAt = updatedAt ?? TestClock.BaseUtc,
            IsDeleted = false,
        };

    public static AdventureQuestData AdventureQuest(
        string userId,
        string? id = null,
        DateTime? updatedAt = null
    ) =>
        new()
        {
            Id = id ?? NewId(),
            UserId = userId,
            Name = "Test quest",
            Description = "",
            TemplateId = "template-1",
            JourneyImagePath = "path",
            TimerMinutes = 60,
            RevealAt = TestClock.BaseUtc,
            CreatedAt = TestClock.BaseUtc,
            UpdatedAt = updatedAt ?? TestClock.BaseUtc,
            IsDeleted = false,
        };

    public static ArenaFightData ArenaFight(
        string userId,
        string? id = null,
        DateTime? updatedAt = null
    ) =>
        new()
        {
            Id = id ?? NewId(),
            UserId = userId,
            OpponentId = "opponent",
            IsVictory = true,
            NumberOfTurns = 3,
            CreatedAt = TestClock.BaseUtc,
            UpdatedAt = updatedAt ?? TestClock.BaseUtc,
            IsDeleted = false,
        };

    public static GoalData Goal(
        string userId,
        string timePeriodId,
        string? id = null,
        DateTime? updatedAt = null
    ) =>
        new()
        {
            Id = id ?? NewId(),
            UserId = userId,
            Name = "Test goal",
            Description = "",
            TimePeriodId = timePeriodId,
            CategoryType = GoalCategoryType.Health,
            IsCompleted = false,
            Started = TestClock.BaseUtc,
            CreatedAt = TestClock.BaseUtc,
            UpdatedAt = updatedAt ?? TestClock.BaseUtc,
            IsDeleted = false,
        };
}
