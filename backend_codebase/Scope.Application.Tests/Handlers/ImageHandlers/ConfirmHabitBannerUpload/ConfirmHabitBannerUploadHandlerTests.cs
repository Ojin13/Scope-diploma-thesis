using Scope.Application.Handlers.Images.ConfirmHabitBannerUpload;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain;
using Scope.Domain.Entities.Habits;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.ImageHandlers.ConfirmHabitBannerUpload;

public class ConfirmHabitBannerUploadHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldUpdateFilename_WhenValid()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var habit = new PremadeHabitBuilder().WithId("habit-1").WithAuthorId("user-1").Build();
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("habit-1")).ReturnsAsync(habit);

        // Act
        var result = await Mediator.Send(
            new ConfirmHabitBannerUploadCommand("habit-1", "habit_habit-1_abc123.jpg")
        );

        // Assert
        result.Success.Should().BeTrue();
        result.Filename.Should().Be("habit_habit-1_abc123.jpg");
        Uow.PremadeHabits.Verify(
            r =>
                r.UpdateRangeAsync(
                    It.Is<IEnumerable<PremadeHabit>>(h =>
                        h.First().CustomBannerImageFilename == "habit_habit-1_abc123.jpg"
                    )
                ),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldDeleteOldBanner_AfterDatabaseUpdate()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var habit = new PremadeHabitBuilder()
            .WithId("habit-1")
            .WithAuthorId("user-1")
            .WithCustomBannerImageFilename("habit_habit-1_old.jpg")
            .Build();
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("habit-1")).ReturnsAsync(habit);

        // Act
        await Mediator.Send(
            new ConfirmHabitBannerUploadCommand("habit-1", "habit_habit-1_new.jpg")
        );

        // Assert
        GcsService.Verify(
            s => s.DeleteObjectAsync("habits/habit-1/bannerImage/habit_habit-1_old.jpg"),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldThrowInvalidRequest_WhenFilenameDoesNotMatchHabit()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");

        // Act - filename references different habit
        var act = () =>
            Mediator.Send(
                new ConfirmHabitBannerUploadCommand("habit-1", "habit_habit-2_abc123.jpg")
            );

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.InvalidRequest);
    }

    [Fact]
    public async Task ShouldThrowAuthRequired_WhenNotAuthenticated()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(false);

        // Act
        var act = () =>
            Mediator.Send(new ConfirmHabitBannerUploadCommand("habit-1", "habit_habit-1_abc.jpg"));

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.AuthenticationRequired);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldThrowNotFound_WhenHabitDoesNotExist()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("habit-1")).ReturnsAsync((PremadeHabit?)null);

        // Act
        var act = () =>
            Mediator.Send(new ConfirmHabitBannerUploadCommand("habit-1", "habit_habit-1_abc.jpg"));

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.PremadeHabitNotFound);
    }

    [Fact]
    public async Task ShouldThrowForbidden_WhenNotAuthor()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var habit = new PremadeHabitBuilder().WithId("habit-1").WithAuthorId("other-user").Build();
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("habit-1")).ReturnsAsync(habit);

        // Act
        var act = () =>
            Mediator.Send(new ConfirmHabitBannerUploadCommand("habit-1", "habit_habit-1_abc.jpg"));

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.Forbidden);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldSucceed_WhenOldBannerDeletionFails()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var habit = new PremadeHabitBuilder()
            .WithId("habit-1")
            .WithAuthorId("user-1")
            .WithCustomBannerImageFilename("habit_habit-1_old.jpg")
            .Build();
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("habit-1")).ReturnsAsync(habit);
        GcsService
            .Setup(s => s.DeleteObjectAsync(It.IsAny<string>()))
            .ThrowsAsync(new Exception("GCS error"));

        // Act
        var result = await Mediator.Send(
            new ConfirmHabitBannerUploadCommand("habit-1", "habit_habit-1_new.jpg")
        );

        // Assert - non-fatal GCS error
        result.Success.Should().BeTrue();
    }
}
