using Scope.Application.Handlers.Images.GetProfilePictureDownloadUrl;
using Scope.Application.Services;
using Scope.Application.Tests.TestUtilities;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.ImageHandlers.GetProfilePictureDownloadUrl;

public class GetProfilePictureDownloadUrlHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldReturnSignedUrl_WhenValid()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        GcsService
            .Setup(s =>
                s.GenerateDownloadSignedUrlAsync(
                    "users/target-user/profilePicture/profile_target-user_abc.jpg"
                )
            )
            .ReturnsAsync(
                new SignedUrlResult
                {
                    SignedUrl = "https://download-url.com",
                    ObjectPath = "users/target-user/profilePicture/profile_target-user_abc.jpg",
                    ExpiresAt = DateTime.UtcNow.AddMinutes(15),
                }
            );

        // Act
        var result = await Mediator.Send(
            new GetProfilePictureDownloadUrlCommand("target-user", "profile_target-user_abc.jpg")
        );

        // Assert
        result.SignedUrl.Should().Be("https://download-url.com");
    }

    [Fact]
    public async Task ShouldThrowAuthRequired_WhenNotAuthenticated()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(false);

        // Act
        var act = () =>
            Mediator.Send(
                new GetProfilePictureDownloadUrlCommand("user-1", "profile_user-1_abc.jpg")
            );

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.AuthenticationRequired);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldThrowInvalidRequest_WhenUserIdOrFilenameEmpty()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");

        // Act - empty UserId
        var act1 = () =>
            Mediator.Send(new GetProfilePictureDownloadUrlCommand("", "profile_abc.jpg"));

        // Assert
        var ex1 = await act1.Should().ThrowAsync<DomainException>();
        ex1.Which.ErrorCode.Should().Be(ErrorCodes.InvalidRequest);

        // Act - empty Filename
        var act2 = () => Mediator.Send(new GetProfilePictureDownloadUrlCommand("user-1", ""));

        // Assert
        var ex2 = await act2.Should().ThrowAsync<DomainException>();
        ex2.Which.ErrorCode.Should().Be(ErrorCodes.InvalidRequest);
    }
}
