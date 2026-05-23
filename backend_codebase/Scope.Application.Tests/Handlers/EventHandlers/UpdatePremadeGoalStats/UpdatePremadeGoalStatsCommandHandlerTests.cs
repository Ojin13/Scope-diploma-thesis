using Scope.Application.Handlers.UpdatePremadeGoalStats;
using Scope.Application.Tests.TestUtilities;

namespace Scope.Application.Tests.Handlers.EventHandlers.UpdatePremadeGoalStats;

public class UpdatePremadeGoalStatsCommandHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldAggregateDeltas_WhenMultipleEventsForSameGoal()
    {
        // Arrange - 2 Added + 1 Removed for same goal = net +1
        var command = new UpdatePremadeGoalStatsCommand
        {
            Events =
            [
                new PremadeGoalEvent
                {
                    EventId = "e1",
                    EventType = PremadeGoalEventType.Added,
                    GoalId = "goal-1",
                },
                new PremadeGoalEvent
                {
                    EventId = "e2",
                    EventType = PremadeGoalEventType.Added,
                    GoalId = "goal-1",
                },
                new PremadeGoalEvent
                {
                    EventId = "e3",
                    EventType = PremadeGoalEventType.Removed,
                    GoalId = "goal-1",
                },
            ],
        };

        // Act
        var result = await Mediator.Send(command);

        // Assert
        result.SuccessfulIds.Should().HaveCount(3);
        Uow.PremadeGoals.Verify(
            r => r.UpdateNumberOfUsersAsync(It.Is<Dictionary<string, int>>(d => d["goal-1"] == 1)),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldSkipUpdate_WhenNetChangeIsZero()
    {
        // Arrange - 1 Added + 1 Removed = net 0
        var command = new UpdatePremadeGoalStatsCommand
        {
            Events =
            [
                new PremadeGoalEvent
                {
                    EventId = "e1",
                    EventType = PremadeGoalEventType.Added,
                    GoalId = "goal-1",
                },
                new PremadeGoalEvent
                {
                    EventId = "e2",
                    EventType = PremadeGoalEventType.Removed,
                    GoalId = "goal-1",
                },
            ],
        };

        // Act
        var result = await Mediator.Send(command);

        // Assert - events still confirmed but no DB update
        result.SuccessfulIds.Should().HaveCount(2);
        Uow.PremadeGoals.Verify(
            r => r.UpdateNumberOfUsersAsync(It.IsAny<Dictionary<string, int>>()),
            Times.Never
        );
    }

    [Fact]
    public async Task ShouldSkip_WhenGoalIdIsEmpty()
    {
        // Arrange
        var command = new UpdatePremadeGoalStatsCommand
        {
            Events =
            [
                new PremadeGoalEvent
                {
                    EventId = "e1",
                    EventType = PremadeGoalEventType.Added,
                    GoalId = "",
                },
            ],
        };

        // Act
        var result = await Mediator.Send(command);

        // Assert
        result.SuccessfulIds.Should().BeEmpty();
        Uow.PremadeGoals.Verify(
            r => r.UpdateNumberOfUsersAsync(It.IsAny<Dictionary<string, int>>()),
            Times.Never
        );
    }

    [Fact]
    public async Task ShouldStillReturnSuccessfulIds_WhenRepoThrows()
    {
        // Arrange - handler swallows repo failures so one flaky write does not
        // drop the whole batch and force the client to retry everything.
        Uow.PremadeGoals.Setup(r => r.UpdateNumberOfUsersAsync(It.IsAny<Dictionary<string, int>>()))
            .ThrowsAsync(new InvalidOperationException("boom"));

        var command = new UpdatePremadeGoalStatsCommand
        {
            Events =
            [
                new PremadeGoalEvent
                {
                    EventId = "e1",
                    EventType = PremadeGoalEventType.Added,
                    GoalId = "goal-1",
                },
            ],
        };

        // Act
        var result = await Mediator.Send(command);

        // Assert
        result.SuccessfulIds.Should().ContainSingle().Which.Should().Be("e1");
    }
}
