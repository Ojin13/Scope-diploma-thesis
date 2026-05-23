using Scope.Application.Handlers.KeyTransfer.CompleteKeyTransfer;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain;
using Scope.Domain.Entities.KeyTransfer;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.KeyTransferHandlers.CompleteKeyTransfer;

public class CompleteKeyTransferCommandHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldMarkAsUsed_WhenValid()
    {
        // Arrange
        var session = new KeyTransferSessionBuilder()
            .WithToken("token")
            .WithUserId("user-1")
            .WithStatus(KeyTransferStatus.Pending)
            .WithExpiresAt(DateTime.UtcNow.AddMinutes(5))
            .Build();

        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.KeyTransferSessions.Setup(r => r.GetByTokenAsync("token")).ReturnsAsync(session);

        // Act
        var result = await Mediator.Send(
            new CompleteKeyTransferCommand { Token = "token", UserId = "user-1" }
        );

        // Assert
        result.Success.Should().BeTrue();
        session.Status.Should().Be(KeyTransferStatus.Used);
        session.CompletedAt.Should().NotBeNull();
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task ShouldReturnSuccess_WhenAlreadyUsed()
    {
        // Arrange - idempotent
        var session = new KeyTransferSessionBuilder()
            .WithToken("token")
            .WithUserId("user-1")
            .WithStatus(KeyTransferStatus.Used)
            .Build();

        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.KeyTransferSessions.Setup(r => r.GetByTokenAsync("token")).ReturnsAsync(session);

        // Act
        var result = await Mediator.Send(
            new CompleteKeyTransferCommand { Token = "token", UserId = "user-1" }
        );

        // Assert
        result.Success.Should().BeTrue();
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never);
    }

    [Fact]
    public async Task ShouldThrowNotFound_WhenSessionNotFound()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.KeyTransferSessions.Setup(r => r.GetByTokenAsync("bad-token"))
            .ReturnsAsync((KeyTransferSession?)null);

        // Act
        var act = async () =>
            await Mediator.Send(
                new CompleteKeyTransferCommand { Token = "bad-token", UserId = "user-1" }
            );

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(404);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.SessionNotFound);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldThrowForbidden_WhenDifferentUser()
    {
        // Arrange
        var session = new KeyTransferSessionBuilder()
            .WithToken("token")
            .WithUserId("other-user")
            .Build();

        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.KeyTransferSessions.Setup(r => r.GetByTokenAsync("token")).ReturnsAsync(session);

        // Act
        var act = async () =>
            await Mediator.Send(
                new CompleteKeyTransferCommand { Token = "token", UserId = "user-1" }
            );

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(403);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldThrowExpired_WhenSessionExpired()
    {
        // Arrange
        var session = new KeyTransferSessionBuilder()
            .WithToken("token")
            .WithUserId("user-1")
            .WithStatus(KeyTransferStatus.Pending)
            .WithExpiresAt(DateTime.UtcNow.AddMinutes(-1))
            .Build();

        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.KeyTransferSessions.Setup(r => r.GetByTokenAsync("token")).ReturnsAsync(session);

        // Act
        var act = async () =>
            await Mediator.Send(
                new CompleteKeyTransferCommand { Token = "token", UserId = "user-1" }
            );

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(400);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.SessionExpired);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }
}
