using Scope.Application.Handlers.Images.UploadBugReportImage;
using Scope.Application.Services;
using Scope.Application.Tests.TestUtilities;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.ImageHandlers.UploadBugReportImage;

public class UploadBugReportImageHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldReturnSignedUrl_WhenValid()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        GcsService.Setup(s => s.IsAllowedContentType("image/png")).Returns(true);
        GcsService.Setup(s => s.GetFileExtension("image/png")).Returns(".png");
        GcsService.Setup(s => s.MaxFileSizeBytes).Returns(5_000_000);
        GcsService
            .Setup(s => s.GenerateUploadSignedUrlAsync(It.IsAny<string>(), "image/png"))
            .ReturnsAsync(
                new SignedUrlResult
                {
                    SignedUrl = "https://signed-url.com",
                    ObjectPath = "bugReports/br-1/screenshots/test.png",
                    ExpiresAt = DateTime.UtcNow.AddMinutes(15),
                }
            );

        // Act
        var result = await Mediator.Send(new UploadBugReportImageCommand("br-1", "image/png"));

        // Assert
        result.SignedUrl.Should().Be("https://signed-url.com");
        result.Filename.Should().StartWith("bugreport_user-1_");
        result.Filename.Should().EndWith(".png");
        result.MaxFileSizeBytes.Should().Be(5_000_000);
    }

    [Fact]
    public async Task ShouldThrowAuthRequired_WhenNotAuthenticated()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(false);

        // Act
        var act = () => Mediator.Send(new UploadBugReportImageCommand("br-1", "image/png"));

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
        GcsService.Setup(s => s.IsAllowedContentType("text/html")).Returns(false);

        // Act
        var act = () => Mediator.Send(new UploadBugReportImageCommand("br-1", "text/html"));

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.InvalidContentType);
    }
}
