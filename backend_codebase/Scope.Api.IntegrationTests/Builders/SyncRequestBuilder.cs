using Scope.Api.DTO.Sync;
using Scope.Application.DataContracts;

namespace Scope.Api.IntegrationTests.Builders;

// Fluent builder for SyncChangesRequestDto with all entity lists pre-
// initialized to empty. Tests only populate what they care about.
// Defaults to LastSyncTime = MinValue (first-ever sync) and null
// ClientResetAtUtc; override via WithLastSyncTime / WithClientResetAtUtc.
public sealed class SyncRequestBuilder
{
    private DateTime _lastSyncTime = DateTime.MinValue;
    private DateTime? _clientResetAtUtc;
    private readonly List<TaskData> _tasks = new();
    private readonly List<TimePeriodData> _timePeriods = new();
    private readonly List<HabitUnitData> _habitUnits = new();
    private readonly List<HabitData> _habits = new();
    private readonly List<HabitIntervalData> _habitIntervals = new();
    private readonly List<GoalData> _goals = new();
    private readonly List<ChecklistItemData> _checklistItems = new();
    private readonly List<WishlistItemData> _wishlistItems = new();
    private readonly List<DailyShopItemData> _dailyShopItems = new();
    private readonly List<AdventureQuestData> _adventureQuests = new();
    private readonly List<ArenaFightData> _arenaFights = new();

    public SyncRequestBuilder WithLastSyncTime(DateTime value)
    {
        _lastSyncTime = value;
        return this;
    }

    public SyncRequestBuilder WithClientResetAtUtc(DateTime? value)
    {
        _clientResetAtUtc = value;
        return this;
    }

    public SyncRequestBuilder With(TaskData task)
    {
        _tasks.Add(task);
        return this;
    }

    public SyncRequestBuilder With(TimePeriodData timePeriod)
    {
        _timePeriods.Add(timePeriod);
        return this;
    }

    public SyncRequestBuilder With(HabitUnitData habitUnit)
    {
        _habitUnits.Add(habitUnit);
        return this;
    }

    public SyncRequestBuilder With(HabitData habit)
    {
        _habits.Add(habit);
        return this;
    }

    public SyncRequestBuilder With(HabitIntervalData habitInterval)
    {
        _habitIntervals.Add(habitInterval);
        return this;
    }

    public SyncRequestBuilder With(GoalData goal)
    {
        _goals.Add(goal);
        return this;
    }

    public SyncRequestBuilder With(ChecklistItemData item)
    {
        _checklistItems.Add(item);
        return this;
    }

    public SyncRequestBuilder With(WishlistItemData item)
    {
        _wishlistItems.Add(item);
        return this;
    }

    public SyncRequestBuilder With(DailyShopItemData item)
    {
        _dailyShopItems.Add(item);
        return this;
    }

    public SyncRequestBuilder With(AdventureQuestData item)
    {
        _adventureQuests.Add(item);
        return this;
    }

    public SyncRequestBuilder With(ArenaFightData item)
    {
        _arenaFights.Add(item);
        return this;
    }

    public SyncChangesRequestDto Build() =>
        new()
        {
            LastSyncTime = _lastSyncTime,
            ClientResetAtUtc = _clientResetAtUtc,
            TasksForSync = _tasks,
            TimePeriodsForSync = _timePeriods,
            HabitUnitsForSync = _habitUnits,
            HabitsForSync = _habits,
            HabitIntervalsForSync = _habitIntervals,
            HabitCompletionLogsForSync = new List<HabitCompletionLogData>(),
            HabitCompletionProjectionsForSync = new List<HabitCompletionProjectionData>(),
            SoldiersForSync = new List<SoldierData>(),
            JournalEntriesForSync = new List<JournalEntryData>(),
            GoalsForSync = _goals,
            ProjectsForSync = new List<ProjectData>(),
            ChecklistItemsForSync = _checklistItems,
            WishlistItemsForSync = _wishlistItems,
            DailyShopItemsForSync = _dailyShopItems,
            AdventureQuestsForSync = _adventureQuests,
            ArenaFightsForSync = _arenaFights,
        };
}
