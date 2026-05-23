using Scope.Application.Handlers.KeyTransfer.CreateKeyTransfer;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain.Entities.KeyTransfer;
using Scope.Domain.Entities.Users;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.KeyTransferHandlers.CreateKeyTransfer;

public class CreateKeyTransferCommandHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldCreateSession_WhenValid()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        // Act
        var result = await Mediator.Send(new CreateKeyTransferCommand { UserId = "user-1" });

        // Assert
        result.Token.Should().NotBeNullOrEmpty();
        result.ExpiresAt.Should().BeAfter(DateTime.UtcNow);
        Uow.KeyTransferSessions.Verify(
            r =>
                r.AddAsync(
                    It.Is<KeyTransferSession>(s =>
                        s.UserId == "user-1"
                        && s.Status == KeyTransferStatus.Pending
                        && s.CompletedAt == null
                    )
                ),
            Times.Once
        );
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task ShouldInvalidateExistingSessions_BeforeCreating()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        // Act
        await Mediator.Send(new CreateKeyTransferCommand { UserId = "user-1" });

        // Assert
        Uow.KeyTransferSessions.Verify(
            r => r.InvalidatePendingSessionsForUserAsync("user-1"),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldThrowForbidden_WhenUserIdMismatch()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("different-user");

        // Act
        var act = async () =>
            await Mediator.Send(new CreateKeyTransferCommand { UserId = "user-1" });

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(403);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldThrowNotFound_WhenUserDoesNotExist()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync((User?)null);

        // Act
        var act = async () =>
            await Mediator.Send(new CreateKeyTransferCommand { UserId = "user-1" });

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(404);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }
}
