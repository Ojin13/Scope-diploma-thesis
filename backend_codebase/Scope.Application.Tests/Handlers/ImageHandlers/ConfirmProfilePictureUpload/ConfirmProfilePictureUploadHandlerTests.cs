using Scope.Application.Handlers.Images.ConfirmProfilePictureUpload;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain;
using Scope.Domain.Entities.Users;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.ImageHandlers.ConfirmProfilePictureUpload;

public class ConfirmProfilePictureUploadHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldUpdateFilename_WhenValid()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var user = new UserBuilder().WithId("user-1").Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        // Act
        var result = await Mediator.Send(
            new ConfirmProfilePictureUploadCommand("profile_user-1_abc123.jpg")
        );

        // Assert
        result.Success.Should().BeTrue();
        result.Filename.Should().Be("profile_user-1_abc123.jpg");
        Uow.Users.Verify(
            r =>
                r.UpdateRangeAsync(
                    It.Is<IEnumerable<User>>(u =>
                        u.First().ProfilePictureFilename == "profile_user-1_abc123.jpg"
                    )
                ),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldDeleteOldPicture_AfterDatabaseUpdate()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var user = new UserBuilder()
            .WithId("user-1")
            .WithProfilePictureFilename("profile_user-1_old.jpg")
            .Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        // Act
        await Mediator.Send(new ConfirmProfilePictureUploadCommand("profile_user-1_new.jpg"));

        // Assert
        GcsService.Verify(
            s => s.DeleteObjectAsync("users/user-1/profilePicture/profile_user-1_old.jpg"),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldThrowInvalidRequest_WhenFilenameDoesNotMatchUser()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");

        // Act - filename belongs to different user
        var act = () =>
            Mediator.Send(new ConfirmProfilePictureUploadCommand("profile_user-2_abc123.jpg"));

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
            Mediator.Send(new ConfirmProfilePictureUploadCommand("profile_user-1_abc.jpg"));

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.AuthenticationRequired);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldSucceed_WhenOldPictureDeletionFails()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var user = new UserBuilder()
            .WithId("user-1")
            .WithProfilePictureFilename("profile_user-1_old.jpg")
            .Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);
        GcsService
            .Setup(s => s.DeleteObjectAsync(It.IsAny<string>()))
            .ThrowsAsync(new Exception("GCS error"));

        // Act
        var result = await Mediator.Send(
            new ConfirmProfilePictureUploadCommand("profile_user-1_new.jpg")
        );

        // Assert - non-fatal GCS error
        result.Success.Should().BeTrue();
    }

    [Fact]
    public async Task ShouldThrowNotFound_WhenUserDoesNotExist()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync((User?)null);

        // Act
        var act = () =>
            Mediator.Send(new ConfirmProfilePictureUploadCommand("profile_user-1_abc.jpg"));

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.UserNotFound);
    }
}
