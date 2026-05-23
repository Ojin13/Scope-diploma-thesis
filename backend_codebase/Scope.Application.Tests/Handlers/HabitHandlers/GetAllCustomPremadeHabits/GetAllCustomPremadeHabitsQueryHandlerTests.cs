using Scope.Application.Handlers.GetAllCustomPremadeHabits;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain.Entities.Habits;

namespace Scope.Application.Tests.Handlers.HabitHandlers.GetAllCustomPremadeHabits;

public class GetAllCustomPremadeHabitsQueryHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldReturnHabitsWithDependencies_WhenCustomHabitsExist()
    {
        // Arrange
        var habit = new PremadeHabitBuilder()
            .WithId("ph-1")
            .WithAuthorId("user-1")
            .WithUnitId("u-1")
            .WithIntervalId("i-1")
            .Build();
        var unit = new HabitUnit
        {
            Id = "u-1",
            Name = "Times",
            UnitType = UnitType.Times,
            IsGlobal = false,
            IsArchived = false,
            IsTemplate = true,
            IsClonedFromPremade = false,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };
        var interval = new HabitIntervalBuilder().WithId("i-1").Build();

        Uow.PremadeHabits.Setup(r => r.GetAllCustomAsync()).ReturnsAsync([habit]);
        Uow.HabitUnits.Setup(r => r.GetByIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync([unit]);
        Uow.HabitIntervals.Setup(r => r.GetByIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync([interval]);

        // Act
        var result = await Mediator.Send(new GetAllCustomPremadeHabitsQuery());

        // Assert
        result.Habits.Should().HaveCount(1);
        result.Habits[0].Id.Should().Be("ph-1");
        result.Habits[0].Unit.Id.Should().Be("u-1");
        result.Habits[0].Interval.Id.Should().Be("i-1");
    }

    [Fact]
    public async Task ShouldReturnEmptyList_WhenNoCustomHabits()
    {
        // Arrange
        Uow.PremadeHabits.Setup(r => r.GetAllCustomAsync()).ReturnsAsync([]);

        // Act
        var result = await Mediator.Send(new GetAllCustomPremadeHabitsQuery());

        // Assert
        result.Habits.Should().BeEmpty();
    }

    [Fact]
    public async Task ShouldSkipHabits_WhenUnitOrIntervalMissing()
    {
        // Arrange - habit exists but its unit is not found in batch fetch
        var habit = new PremadeHabitBuilder()
            .WithId("ph-1")
            .WithAuthorId("user-1")
            .WithUnitId("u-missing")
            .WithIntervalId("i-1")
            .Build();
        var interval = new HabitIntervalBuilder().WithId("i-1").Build();

        Uow.PremadeHabits.Setup(r => r.GetAllCustomAsync()).ReturnsAsync([habit]);
        Uow.HabitUnits.Setup(r => r.GetByIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync([]); // no units found
        Uow.HabitIntervals.Setup(r => r.GetByIdsAsync(It.IsAny<IEnumerable<string>>()))
            .ReturnsAsync([interval]);

        // Act
        var result = await Mediator.Send(new GetAllCustomPremadeHabitsQuery());

        // Assert - habit skipped because unit missing
        result.Habits.Should().BeEmpty();
    }
}
