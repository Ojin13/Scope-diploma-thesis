using Scope.Application.Handlers.DeleteUser;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain;
using Scope.Domain.Entities.Users;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.UserHandlers.DeleteUser;

public class DeleteUserCommandHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldDeleteUser_WhenValid()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);
        Uow.Users.Setup(r => r.DeleteAsync("user-1")).ReturnsAsync(true);
        GcsService.Setup(s => s.DeleteAllInFolderAsync(It.IsAny<string>())).ReturnsAsync(1);

        // Act
        var result = await Mediator.Send(new DeleteUserCommand { UserId = "user-1" });

        // Assert
        result.Success.Should().BeTrue();
        GcsService.Verify(s => s.DeleteAllInFolderAsync("users/user-1/"), Times.Once);
        Uow.Users.Verify(r => r.DeleteAsync("user-1"), Times.Once);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task ShouldArchiveAuthoredPremadeHabits_BeforeDeletingUser()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);
        Uow.Users.Setup(r => r.DeleteAsync("user-1")).ReturnsAsync(true);
        GcsService.Setup(s => s.DeleteAllInFolderAsync(It.IsAny<string>())).ReturnsAsync(0);

        // Act
        await Mediator.Send(new DeleteUserCommand { UserId = "user-1" });

        // Assert
        Uow.PremadeHabits.Verify(r => r.ArchiveByAuthorIdAsync("user-1"), Times.Once);
    }

    [Fact]
    public async Task ShouldThrowForbidden_WhenDeletingAnotherUser()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("different-user");

        // Act
        var act = async () => await Mediator.Send(new DeleteUserCommand { UserId = "user-1" });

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
        var act = async () => await Mediator.Send(new DeleteUserCommand { UserId = "user-1" });

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(404);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.UserNotFound);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldContinueDeletion_WhenGcsCleanupFails()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);
        Uow.Users.Setup(r => r.DeleteAsync("user-1")).ReturnsAsync(true);
        GcsService
            .Setup(s => s.DeleteAllInFolderAsync(It.IsAny<string>()))
            .ThrowsAsync(new Exception("GCS unavailable"));

        // Act
        var result = await Mediator.Send(new DeleteUserCommand { UserId = "user-1" });

        // Assert - should succeed despite GCS failure
        result.Success.Should().BeTrue();
        Uow.Users.Verify(r => r.DeleteAsync("user-1"), Times.Once);
    }

    [Fact]
    public async Task ShouldThrowDeleteFailed_WhenDatabaseDeleteFails()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);
        Uow.Users.Setup(r => r.DeleteAsync("user-1")).ReturnsAsync(false);
        GcsService.Setup(s => s.DeleteAllInFolderAsync(It.IsAny<string>())).ReturnsAsync(0);

        // Act
        var act = async () => await Mediator.Send(new DeleteUserCommand { UserId = "user-1" });

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(500);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.DeleteFailed);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }
}
