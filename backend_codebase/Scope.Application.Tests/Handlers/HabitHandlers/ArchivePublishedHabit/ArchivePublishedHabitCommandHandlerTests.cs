using Scope.Application.Handlers.ArchivePublishedHabit;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain.Entities.Habits;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.HabitHandlers.ArchivePublishedHabit;

public class ArchivePublishedHabitCommandHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldArchiveHabit_WhenAuthorIsValid()
    {
        // Arrange
        var habit = new PremadeHabitBuilder()
            .WithId("ph-1")
            .WithAuthorId("user-1")
            .WithIsArchived(false)
            .Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("ph-1")).ReturnsAsync(habit);

        // Act
        await Mediator.Send(
            new ArchivePublishedHabitCommand { UserId = "user-1", PremadeHabitId = "ph-1" }
        );

        // Assert

        habit.IsArchived.Should().BeTrue();
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task ShouldReturnSuccess_WhenAlreadyArchived()
    {
        // Arrange - idempotent
        var habit = new PremadeHabitBuilder()
            .WithId("ph-1")
            .WithAuthorId("user-1")
            .WithIsArchived(true)
            .Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("ph-1")).ReturnsAsync(habit);

        // Act
        await Mediator.Send(
            new ArchivePublishedHabitCommand { UserId = "user-1", PremadeHabitId = "ph-1" }
        );

        // Assert

        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never);
    }

    [Fact]
    public async Task ShouldThrowForbidden_WhenNotAuthor()
    {
        // Arrange
        var habit = new PremadeHabitBuilder().WithId("ph-1").WithAuthorId("other-user").Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("ph-1")).ReturnsAsync(habit);

        // Act
        var act = async () =>
            await Mediator.Send(
                new ArchivePublishedHabitCommand { UserId = "user-1", PremadeHabitId = "ph-1" }
            );

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(403);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldThrowNotFound_WhenPremadeHabitDoesNotExist()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("ph-1")).ReturnsAsync((PremadeHabit?)null);

        // Act
        var act = async () =>
            await Mediator.Send(
                new ArchivePublishedHabitCommand { UserId = "user-1", PremadeHabitId = "ph-1" }
            );

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(404);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }
}
