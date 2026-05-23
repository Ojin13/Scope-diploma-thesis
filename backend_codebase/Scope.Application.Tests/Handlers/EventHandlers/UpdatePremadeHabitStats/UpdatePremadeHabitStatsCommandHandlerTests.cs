using Scope.Application.Handlers.UpdatePremadeHabitStats;
using Scope.Application.Tests.TestUtilities;

namespace Scope.Application.Tests.Handlers.EventHandlers.UpdatePremadeHabitStats;

public class UpdatePremadeHabitStatsCommandHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldAggregateDeltas_WhenMultipleEventsForSameHabit()
    {
        // Arrange - 2 Added + 1 Removed for same habit = net +1
        var command = new UpdatePremadeHabitStatsCommand
        {
            Events =
            [
                new PremadeHabitEvent
                {
                    EventId = "e1",
                    EventType = PremadeHabitEventType.Added,
                    HabitId = "habit-1",
                },
                new PremadeHabitEvent
                {
                    EventId = "e2",
                    EventType = PremadeHabitEventType.Added,
                    HabitId = "habit-1",
                },
                new PremadeHabitEvent
                {
                    EventId = "e3",
                    EventType = PremadeHabitEventType.Removed,
                    HabitId = "habit-1",
                },
            ],
        };

        // Act
        var result = await Mediator.Send(command);

        // Assert
        result.SuccessfulIds.Should().HaveCount(3);
        Uow.PremadeHabits.Verify(
            r => r.UpdateNumberOfUsersAsync(It.Is<Dictionary<string, int>>(d => d["habit-1"] == 1)),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldSkipUpdate_WhenNetChangeIsZero()
    {
        // Arrange - 1 Added + 1 Removed = net 0
        var command = new UpdatePremadeHabitStatsCommand
        {
            Events =
            [
                new PremadeHabitEvent
                {
                    EventId = "e1",
                    EventType = PremadeHabitEventType.Added,
                    HabitId = "habit-1",
                },
                new PremadeHabitEvent
                {
                    EventId = "e2",
                    EventType = PremadeHabitEventType.Removed,
                    HabitId = "habit-1",
                },
            ],
        };

        // Act
        var result = await Mediator.Send(command);

        // Assert - all events are successful but no DB update needed
        result.SuccessfulIds.Should().HaveCount(2);
        Uow.PremadeHabits.Verify(
            r => r.UpdateNumberOfUsersAsync(It.IsAny<Dictionary<string, int>>()),
            Times.Never
        );
    }

    [Fact]
    public async Task ShouldSkip_WhenHabitIdIsEmpty()
    {
        // Arrange
        var command = new UpdatePremadeHabitStatsCommand
        {
            Events =
            [
                new PremadeHabitEvent
                {
                    EventId = "e1",
                    EventType = PremadeHabitEventType.Added,
                    HabitId = "",
                },
            ],
        };

        // Act
        var result = await Mediator.Send(command);

        // Assert
        result.SuccessfulIds.Should().BeEmpty();
    }

    [Fact]
    public async Task ShouldCallUpdateNumberOfUsersAsync_WithCorrectDeltas()
    {
        // Arrange - different habits
        var command = new UpdatePremadeHabitStatsCommand
        {
            Events =
            [
                new PremadeHabitEvent
                {
                    EventId = "e1",
                    EventType = PremadeHabitEventType.Added,
                    HabitId = "habit-1",
                },
                new PremadeHabitEvent
                {
                    EventId = "e2",
                    EventType = PremadeHabitEventType.Removed,
                    HabitId = "habit-2",
                },
            ],
        };

        // Act
        await Mediator.Send(command);

        // Assert
        Uow.PremadeHabits.Verify(
            r =>
                r.UpdateNumberOfUsersAsync(
                    It.Is<Dictionary<string, int>>(d => d["habit-1"] == 1 && d["habit-2"] == -1)
                ),
            Times.Once
        );
    }
}
