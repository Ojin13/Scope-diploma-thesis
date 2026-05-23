using Scope.Application.Handlers.Users.GetEncryptedEncryptionKey;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain;
using Scope.Domain.Entities.Users;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.UserHandlers.GetEncryptedEncryptionKey;

public class GetEncryptedEncryptionKeyQueryHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldReturnKey_WhenExists()
    {
        // Arrange
        var user = new UserBuilder()
            .WithId("user-1")
            .WithEncryptedEncryptionKey("my-encrypted-key")
            .Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        // Act
        var result = await Mediator.Send(new GetEncryptedEncryptionKeyQuery { UserId = "user-1" });

        // Assert
        result.EncryptedEncryptionKey.Should().Be("my-encrypted-key");
    }

    [Fact]
    public async Task ShouldThrowForbidden_WhenUserIdMismatch()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("different-user");

        // Act
        var act = async () =>
            await Mediator.Send(new GetEncryptedEncryptionKeyQuery { UserId = "user-1" });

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
        var act = async () =>
            await Mediator.Send(new GetEncryptedEncryptionKeyQuery { UserId = "user-1" });

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(404);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.UserNotFound);
    }

    [Fact]
    public async Task ShouldThrowNotFound_WhenKeyIsNullOrEmpty()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").WithEncryptedEncryptionKey("").Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        // Act
        var act = async () =>
            await Mediator.Send(new GetEncryptedEncryptionKeyQuery { UserId = "user-1" });

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(404);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.EncryptionKeyNotFound);
    }
}
