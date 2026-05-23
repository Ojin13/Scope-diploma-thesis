using Scope.Application.Handlers.Users.UpdateEncryptedEncryptionKey;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain;
using Scope.Domain.Entities.Users;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.UserHandlers.UpdateEncryptedEncryptionKey;

public class UpdateEncryptedEncryptionKeyCommandHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldUpdateKey_WhenValid()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").WithEncryptedEncryptionKey("old-key").Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        // Act
        var result = await Mediator.Send(
            new UpdateEncryptedEncryptionKeyCommand
            {
                UserId = "user-1",
                EncryptedEncryptionKey = "new-key",
            }
        );

        // Assert
        result.Success.Should().BeTrue();
        user.EncryptedEncryptionKey.Should().Be("new-key");
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task ShouldThrowForbidden_WhenUserIdMismatch()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("different-user");

        // Act
        var act = async () =>
            await Mediator.Send(
                new UpdateEncryptedEncryptionKeyCommand
                {
                    UserId = "user-1",
                    EncryptedEncryptionKey = "new-key",
                }
            );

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
            await Mediator.Send(
                new UpdateEncryptedEncryptionKeyCommand
                {
                    UserId = "user-1",
                    EncryptedEncryptionKey = "new-key",
                }
            );

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(404);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.UserNotFound);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }
}
