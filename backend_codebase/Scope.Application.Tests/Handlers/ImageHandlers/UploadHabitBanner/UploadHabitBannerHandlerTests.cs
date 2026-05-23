using Scope.Application.Handlers.Images.UploadHabitBanner;
using Scope.Application.Services;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain;
using Scope.Domain.Entities.Habits;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.ImageHandlers.UploadHabitBanner;

public class UploadHabitBannerHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldReturnSignedUrl_WhenAuthorIsValid()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var habit = new PremadeHabitBuilder().WithId("habit-1").WithAuthorId("user-1").Build();
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("habit-1")).ReturnsAsync(habit);
        GcsService.Setup(s => s.IsAllowedContentType("image/png")).Returns(true);
        GcsService.Setup(s => s.GetFileExtension("image/png")).Returns(".png");
        GcsService.Setup(s => s.MaxFileSizeBytes).Returns(5_000_000);
        GcsService
            .Setup(s => s.GenerateUploadSignedUrlAsync(It.IsAny<string>(), "image/png"))
            .ReturnsAsync(
                new SignedUrlResult
                {
                    SignedUrl = "https://signed-url.com",
                    ObjectPath = "habits/habit-1/bannerImage/test.png",
                    ExpiresAt = DateTime.UtcNow.AddMinutes(15),
                }
            );

        // Act
        var result = await Mediator.Send(new UploadHabitBannerCommand("habit-1", "image/png"));

        // Assert
        result.SignedUrl.Should().Be("https://signed-url.com");
        result.Filename.Should().StartWith("habit_habit-1_");
        result.Filename.Should().EndWith(".png");
        result.MaxFileSizeBytes.Should().Be(5_000_000);
    }

    [Fact]
    public async Task ShouldThrowAuthRequired_WhenNotAuthenticated()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(false);

        // Act
        var act = () => Mediator.Send(new UploadHabitBannerCommand("habit-1", "image/png"));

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
        var act = () => Mediator.Send(new UploadHabitBannerCommand("habit-1", "image/png"));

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
        var act = () => Mediator.Send(new UploadHabitBannerCommand("habit-1", "image/png"));

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.Forbidden);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldThrowInvalidContentType_WhenNotAllowed()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var habit = new PremadeHabitBuilder().WithId("habit-1").WithAuthorId("user-1").Build();
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("habit-1")).ReturnsAsync(habit);
        GcsService.Setup(s => s.IsAllowedContentType("text/plain")).Returns(false);

        // Act
        var act = () => Mediator.Send(new UploadHabitBannerCommand("habit-1", "text/plain"));

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.InvalidContentType);
    }
}
