using Scope.Application.Handlers.KeyTransfer.ValidateKeyTransfer;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain.Entities.KeyTransfer;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.KeyTransferHandlers.ValidateKeyTransfer;

public class ValidateKeyTransferCommandHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldReturnValid_WhenSessionExistsAndPending()
    {
        // Arrange
        var session = new KeyTransferSessionBuilder()
            .WithToken("valid-token")
            .WithUserId("user-1")
            .WithStatus(KeyTransferStatus.Pending)
            .WithExpiresAt(DateTime.UtcNow.AddMinutes(5))
            .Build();

        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.KeyTransferSessions.Setup(r => r.GetByTokenAsync("valid-token")).ReturnsAsync(session);

        // Act
        var result = await Mediator.Send(
            new ValidateKeyTransferCommand { Token = "valid-token", UserId = "user-1" }
        );

        // Assert
        result.Valid.Should().BeTrue();
        result.Reason.Should().BeNull();
        result.ExpiresAt.Should().NotBeNull();
    }

    [Fact]
    public async Task ShouldReturnInvalid_WhenTokenNotFound()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.KeyTransferSessions.Setup(r => r.GetByTokenAsync("bad-token"))
            .ReturnsAsync((KeyTransferSession?)null);

        // Act
        var result = await Mediator.Send(
            new ValidateKeyTransferCommand { Token = "bad-token", UserId = "user-1" }
        );

        // Assert
        result.Valid.Should().BeFalse();
        result.Reason.Should().Be(KeyTransferReason.NotFound);
    }

    [Fact]
    public async Task ShouldReturnInvalid_WhenDifferentUser()
    {
        // Arrange - no info leak: returns "not_found"
        var session = new KeyTransferSessionBuilder()
            .WithToken("token")
            .WithUserId("other-user")
            .WithStatus(KeyTransferStatus.Pending)
            .Build();

        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.KeyTransferSessions.Setup(r => r.GetByTokenAsync("token")).ReturnsAsync(session);

        // Act
        var result = await Mediator.Send(
            new ValidateKeyTransferCommand { Token = "token", UserId = "user-1" }
        );

        // Assert
        result.Valid.Should().BeFalse();
        result.Reason.Should().Be(KeyTransferReason.NotFound);
    }

    [Fact]
    public async Task ShouldReturnInvalid_WhenAlreadyUsed()
    {
        // Arrange
        var session = new KeyTransferSessionBuilder()
            .WithToken("token")
            .WithUserId("user-1")
            .WithStatus(KeyTransferStatus.Used)
            .Build();

        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.KeyTransferSessions.Setup(r => r.GetByTokenAsync("token")).ReturnsAsync(session);

        // Act
        var result = await Mediator.Send(
            new ValidateKeyTransferCommand { Token = "token", UserId = "user-1" }
        );

        // Assert
        result.Valid.Should().BeFalse();
        result.Reason.Should().Be(KeyTransferReason.Used);
    }

    [Fact]
    public async Task ShouldReturnInvalid_WhenExpired()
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
        var result = await Mediator.Send(
            new ValidateKeyTransferCommand { Token = "token", UserId = "user-1" }
        );

        // Assert
        result.Valid.Should().BeFalse();
        result.Reason.Should().Be(KeyTransferReason.Expired);
    }

    [Fact]
    public async Task ShouldThrowForbidden_WhenUserIdMismatch()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("different-user");

        // Act
        var act = async () =>
            await Mediator.Send(
                new ValidateKeyTransferCommand { Token = "token", UserId = "user-1" }
            );

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(403);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }
}
