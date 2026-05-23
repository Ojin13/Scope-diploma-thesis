using AutoMapper;
using Scope.Application.DataContracts;
using Scope.Application.Handlers.SyncChanges.Services;
using Scope.Application.Mappings;
using Scope.Application.Repositories;
using Scope.Application.Repositories.Habits;
using Scope.Domain.Entities.Habits;

namespace Scope.Application.Tests.Handlers.SyncHandlers.SyncChanges.Services;

// Augmenter filtering: early return on no references, global-unit filter,
// no-duplicate rule when the referenced row is already in the synced lists.
// Integration suite covers the happy path.
public class PremadeHabitDependencyAugmenterTests
{
    private readonly Mock<IUnitOfWork> _unitOfWork = new();
    private readonly Mock<IPremadeHabitRepository> _premadeHabits = new();
    private readonly Mock<IHabitUnitRepository> _habitUnits = new();
    private readonly Mock<IHabitIntervalRepository> _habitIntervals = new();
    private readonly PremadeHabitDependencyAugmenter _sut;

    public PremadeHabitDependencyAugmenterTests()
    {
        _unitOfWork.Setup(u => u.PremadeHabits).Returns(_premadeHabits.Object);
        _unitOfWork.Setup(u => u.HabitUnits).Returns(_habitUnits.Object);
        _unitOfWork.Setup(u => u.HabitIntervals).Returns(_habitIntervals.Object);
        // Default fetches to empty lists; tests set up only what they assert
        // on. The augmenter assumes non-null results.
        _habitUnits
            .Setup(r => r.GetByIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new List<HabitUnit>());
        _habitIntervals
            .Setup(r => r.GetByIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new List<HabitInterval>());
        var mapper = new MapperConfiguration(cfg =>
            cfg.AddProfile<SyncMappingProfile>()
        ).CreateMapper();
        _sut = new PremadeHabitDependencyAugmenter(_unitOfWork.Object, mapper);
    }

    [Fact]
    public async Task EarlyReturns_WhenNoSyncedHabitsReferenceAPremadeHabit()
    {
        var syncedHabits = new List<HabitData>
        {
            NewHabit("h1", premadeHabitId: null),
            NewHabit("h2", premadeHabitId: ""),
        };
        var syncedPremadeHabits = new List<PremadeHabitData>();
        var syncedUnits = new List<HabitUnitData>();
        var syncedIntervals = new List<HabitIntervalData>();

        await _sut.AugmentAsync(
            syncedHabits,
            syncedPremadeHabits,
            syncedUnits,
            syncedIntervals,
            CancellationToken.None
        );

        _premadeHabits.Verify(r => r.GetByIdsAsync(It.IsAny<IEnumerable<string>>()), Times.Never);
        syncedPremadeHabits.Should().BeEmpty();
        syncedUnits.Should().BeEmpty();
        syncedIntervals.Should().BeEmpty();
    }

    [Fact]
    public async Task SkipsPremadeHabitsAlreadyInResult()
    {
        var alreadyPresent = NewPremadeHabitData("p1", "u1", "i1");
        var syncedHabits = new List<HabitData> { NewHabit("h1", premadeHabitId: "p1") };
        var syncedPremadeHabits = new List<PremadeHabitData> { alreadyPresent };

        await _sut.AugmentAsync(
            syncedHabits,
            syncedPremadeHabits,
            new List<HabitUnitData>(),
            new List<HabitIntervalData>(),
            CancellationToken.None
        );

        _premadeHabits.Verify(r => r.GetByIdsAsync(It.IsAny<IEnumerable<string>>()), Times.Never);
        syncedPremadeHabits.Should().ContainSingle(p => p.Id == "p1");
    }

    [Fact]
    public async Task FiltersGlobalUnits_AndSkipsAlreadySyncedUnitsAndIntervals()
    {
        var premade = NewPremadeHabit("p1", unitId: "unit-global", intervalId: "interval-1");
        var globalUnit = NewHabitUnit("unit-global", isGlobal: true);
        var interval = NewHabitInterval("interval-1", unitId: "unit-global");

        _premadeHabits
            .Setup(r => r.GetByIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new List<PremadeHabit> { premade });
        _habitUnits
            .Setup(r => r.GetByIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new List<HabitUnit> { globalUnit });
        _habitIntervals
            .Setup(r => r.GetByIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new List<HabitInterval> { interval });

        var syncedHabits = new List<HabitData> { NewHabit("h1", premadeHabitId: "p1") };
        var syncedPremadeHabits = new List<PremadeHabitData>();
        var syncedUnits = new List<HabitUnitData>();
        var syncedIntervals = new List<HabitIntervalData>();

        await _sut.AugmentAsync(
            syncedHabits,
            syncedPremadeHabits,
            syncedUnits,
            syncedIntervals,
            CancellationToken.None
        );

        syncedPremadeHabits.Should().ContainSingle(p => p.Id == "p1");
        // Global unit filtered out - clients already have it.
        syncedUnits.Should().BeEmpty();
        // Interval still appears (not global).
        syncedIntervals.Should().ContainSingle(i => i.Id == "interval-1");
    }

    [Fact]
    public async Task DoesNotDoubleInsert_WhenReferencedUnitIsAlreadyInResult()
    {
        var premade = NewPremadeHabit("p1", unitId: "unit-1", intervalId: "interval-1");
        _premadeHabits
            .Setup(r => r.GetByIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync(new List<PremadeHabit> { premade });

        var syncedUnits = new List<HabitUnitData> { NewHabitUnitData("unit-1", isGlobal: false) };

        await _sut.AugmentAsync(
            new List<HabitData> { NewHabit("h1", premadeHabitId: "p1") },
            new List<PremadeHabitData>(),
            syncedUnits,
            new List<HabitIntervalData>(),
            CancellationToken.None
        );

        syncedUnits.Should().ContainSingle(u => u.Id == "unit-1");
        // Needed unit was already in the result, so skip the lookup.
        _habitUnits.Verify(r => r.GetByIdsAsync(It.IsAny<IEnumerable<string>>()), Times.Never);
    }

    // Helpers.

    private static HabitData NewHabit(string id, string? premadeHabitId) =>
        new()
        {
            Id = id,
            Name = "h",
            Description = "",
            IsBadHabit = false,
            PremadeHabitId = premadeHabitId,
            IsPublished = false,
            UnitId = "whatever",
            CategoryType = HabitCategoryType.Health,
            IconCode = "i",
            StartDate = DateTime.UtcNow,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };

    private static PremadeHabit NewPremadeHabit(string id, string unitId, string intervalId) =>
        new()
        {
            Id = id,
            Name = "p",
            Description = "",
            IsBadHabit = false,
            AcceptedUnitType = UnitType.Time,
            UnitId = unitId,
            IntervalId = intervalId,
            CategoryType = HabitCategoryType.Health,
            IconCode = "i",
            NumberOfUsers = 0,
            IsArchived = false,
            IsGoalExclusive = false,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };

    private static PremadeHabitData NewPremadeHabitData(
        string id,
        string unitId,
        string intervalId
    ) =>
        new()
        {
            Id = id,
            Name = "p",
            Description = "",
            IsBadHabit = false,
            AcceptedUnitType = UnitType.Time,
            UnitId = unitId,
            IntervalId = intervalId,
            CategoryType = HabitCategoryType.Health,
            IconCode = "i",
            NumberOfUsers = 0,
            IsArchived = false,
            IsGoalExclusive = false,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };

    private static HabitUnit NewHabitUnit(string id, bool isGlobal) =>
        new()
        {
            Id = id,
            Name = "u",
            UnitType = UnitType.Time,
            IsGlobal = isGlobal,
            IsArchived = false,
            IsTemplate = !isGlobal,
            IsClonedFromPremade = false,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };

    private static HabitUnitData NewHabitUnitData(string id, bool isGlobal) =>
        new()
        {
            Id = id,
            Name = "u",
            UnitType = UnitType.Time,
            IsGlobal = isGlobal,
            IsArchived = false,
            IsTemplate = !isGlobal,
            IsClonedFromPremade = false,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };

    private static HabitInterval NewHabitInterval(string id, string unitId) =>
        new()
        {
            Id = id,
            GoalIntervalType = GoalIntervalType.PerDay,
            ShowHabitIntervalType = ShowHabitIntervalType.Daily,
            ShowHabitOnDays = "1111111",
            StartDate = DateTime.UtcNow,
            CompletionGoal = 1,
            IsGlobal = false,
            HabitUnitId = unitId,
            GoalUnitId = unitId,
            IsTemplate = true,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };
}
