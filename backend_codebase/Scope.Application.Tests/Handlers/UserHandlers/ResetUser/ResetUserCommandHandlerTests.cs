using Scope.Application.Handlers.ResetUser;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain;
using Scope.Domain.Entities.Users;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.UserHandlers.ResetUser;

public class ResetUserCommandHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldResetUser_WhenValid()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var resetAt = new DateTime(2026, 4, 20, 12, 0, 0, DateTimeKind.Utc);
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);
        Uow.Users.Setup(r => r.ResetAsync("user-1")).ReturnsAsync(resetAt);
        GcsService.Setup(s => s.DeleteAllInFolderAsync(It.IsAny<string>())).ReturnsAsync(1);

        // Act
        var result = await Mediator.Send(new ResetUserCommand { UserId = "user-1" });

        // Assert
        result.Success.Should().BeTrue();
        result.ResetAtUtc.Should().Be(resetAt);
        GcsService.Verify(s => s.DeleteAllInFolderAsync("users/user-1/"), Times.Once);
        Uow.Users.Verify(r => r.ResetAsync("user-1"), Times.Once);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task ShouldThrowForbidden_WhenResettingAnotherUser()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("different-user");

        // Act
        var act = async () => await Mediator.Send(new ResetUserCommand { UserId = "user-1" });

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(403);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.Forbidden);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldThrowNotFound_WhenUserDoesNotExist()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync((User?)null);

        // Act
        var act = async () => await Mediator.Send(new ResetUserCommand { UserId = "user-1" });

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(404);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.UserNotFound);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldContinueReset_WhenGcsCleanupFails()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var resetAt = new DateTime(2026, 4, 20, 12, 0, 0, DateTimeKind.Utc);
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);
        Uow.Users.Setup(r => r.ResetAsync("user-1")).ReturnsAsync(resetAt);
        GcsService
            .Setup(s => s.DeleteAllInFolderAsync(It.IsAny<string>()))
            .ThrowsAsync(new Exception("GCS unavailable"));

        // Act
        var result = await Mediator.Send(new ResetUserCommand { UserId = "user-1" });

        // Assert - should succeed despite GCS failure
        result.Success.Should().BeTrue();
        Uow.Users.Verify(r => r.ResetAsync("user-1"), Times.Once);
    }

    [Fact]
    public async Task ShouldThrowResetFailed_WhenDatabaseResetFails()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);
        Uow.Users.Setup(r => r.ResetAsync("user-1")).ReturnsAsync((DateTime?)null);
        GcsService.Setup(s => s.DeleteAllInFolderAsync(It.IsAny<string>())).ReturnsAsync(0);

        // Act
        var act = async () => await Mediator.Send(new ResetUserCommand { UserId = "user-1" });

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(500);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.ResetFailed);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }
}
