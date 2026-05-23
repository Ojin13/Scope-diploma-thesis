using Scope.Application.Handlers.Images.UploadProfilePicture;
using Scope.Application.Services;
using Scope.Application.Tests.TestUtilities;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.ImageHandlers.UploadProfilePicture;

public class UploadProfilePictureHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldReturnSignedUrl_WhenValid()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        GcsService.Setup(s => s.IsAllowedContentType("image/jpeg")).Returns(true);
        GcsService.Setup(s => s.GetFileExtension("image/jpeg")).Returns(".jpg");
        GcsService.Setup(s => s.MaxFileSizeBytes).Returns(5_000_000);
        GcsService
            .Setup(s => s.GenerateUploadSignedUrlAsync(It.IsAny<string>(), "image/jpeg"))
            .ReturnsAsync(
                new SignedUrlResult
                {
                    SignedUrl = "https://signed-url.com",
                    ObjectPath = "users/user-1/profilePicture/test.jpg",
                    ExpiresAt = DateTime.UtcNow.AddMinutes(15),
                }
            );

        // Act
        var result = await Mediator.Send(new UploadProfilePictureCommand("image/jpeg"));

        // Assert
        result.SignedUrl.Should().Be("https://signed-url.com");
        result.Filename.Should().StartWith("profile_user-1_");
        result.Filename.Should().EndWith(".jpg");
        result.MaxFileSizeBytes.Should().Be(5_000_000);
    }

    [Fact]
    public async Task ShouldThrowAuthRequired_WhenNotAuthenticated()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(false);

        // Act
        var act = () => Mediator.Send(new UploadProfilePictureCommand("image/jpeg"));

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.AuthenticationRequired);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldThrowInvalidContentType_WhenNotAllowed()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        GcsService.Setup(s => s.IsAllowedContentType("application/pdf")).Returns(false);

        // Act
        var act = () => Mediator.Send(new UploadProfilePictureCommand("application/pdf"));

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.InvalidContentType);
    }
}
