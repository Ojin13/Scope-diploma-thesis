using Scope.Application.Handlers.GetPremadeHabitById;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain.Entities.Habits;

namespace Scope.Application.Tests.Handlers.HabitHandlers.GetPremadeHabitById;

public class GetPremadeHabitByIdQueryHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldReturnHabitWithDependencies_WhenAllExist()
    {
        // Arrange
        var habit = new PremadeHabitBuilder()
            .WithId("ph-1")
            .WithUnitId("u-1")
            .WithCategoryType(HabitCategoryType.Fitness)
            .WithIntervalId("i-1")
            .Build();
        var unit = new HabitUnit
        {
            Id = "u-1",
            Name = "Times",
            UnitType = UnitType.Times,
            IsGlobal = true,
            IsArchived = false,
            IsTemplate = false,
            IsClonedFromPremade = false,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };
        var interval = new HabitIntervalBuilder().WithId("i-1").Build();

        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("ph-1")).ReturnsAsync(habit);
        Uow.HabitUnits.Setup(r => r.GetByIdAsync("u-1")).ReturnsAsync(unit);
        Uow.HabitIntervals.Setup(r => r.GetByIdAsync("i-1")).ReturnsAsync(interval);

        // Act
        var result = await Mediator.Send(new GetPremadeHabitByIdQuery { PremadeHabitId = "ph-1" });

        // Assert
        result.Should().NotBeNull();
        result!.PremadeHabit.Id.Should().Be("ph-1");
        result.Unit.Id.Should().Be("u-1");
        result.Interval.Id.Should().Be("i-1");
    }

    [Fact]
    public async Task ShouldReturnNull_WhenHabitNotFound()
    {
        // Arrange
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("nonexistent"))
            .ReturnsAsync((PremadeHabit?)null);

        // Act
        var result = await Mediator.Send(
            new GetPremadeHabitByIdQuery { PremadeHabitId = "nonexistent" }
        );

        // Assert
        result.Should().BeNull();
    }

    [Fact]
    public async Task ShouldReturnNull_WhenDependencyMissing()
    {
        // Arrange - habit exists but unit is missing
        var habit = new PremadeHabitBuilder().WithId("ph-1").WithUnitId("u-missing").Build();
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("ph-1")).ReturnsAsync(habit);
        Uow.HabitUnits.Setup(r => r.GetByIdAsync("u-missing")).ReturnsAsync((HabitUnit?)null);

        // Act
        var result = await Mediator.Send(new GetPremadeHabitByIdQuery { PremadeHabitId = "ph-1" });

        // Assert
        result.Should().BeNull();
    }
}
