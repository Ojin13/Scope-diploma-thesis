using Scope.Application.Handlers.Images.GetWishlistItemImageDownloadUrl;
using Scope.Application.Services;
using Scope.Application.Tests.TestUtilities;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.ImageHandlers.GetWishlistItemImageDownloadUrl;

public class GetWishlistItemImageDownloadUrlHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldReturnSignedDownloadUrl_WhenAuthenticated()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var expiresAt = DateTime.UtcNow.AddMinutes(15);
        GcsService
            .Setup(s =>
                s.GenerateDownloadSignedUrlAsync(
                    "users/user-1/wishlistItems/wishlistItem_item-1_abc.png"
                )
            )
            .ReturnsAsync(
                new SignedUrlResult
                {
                    SignedUrl = "https://signed.example/download",
                    ObjectPath = "users/user-1/wishlistItems/wishlistItem_item-1_abc.png",
                    ExpiresAt = expiresAt,
                }
            );

        // Act
        var result = await Mediator.Send(
            new GetWishlistItemImageDownloadUrlCommand("user-1", "wishlistItem_item-1_abc.png")
        );

        // Assert
        result.SignedUrl.Should().Be("https://signed.example/download");
        result.ExpiresAt.Should().Be(expiresAt);
    }

    [Fact]
    public async Task ShouldThrowAuthRequired_WhenNotAuthenticated()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(false);

        // Act
        var act = () =>
            Mediator.Send(new GetWishlistItemImageDownloadUrlCommand("user-1", "f.png"));

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.AuthenticationRequired);
    }

    [Theory]
    [InlineData("")]
    [InlineData("   ")]
    public async Task ShouldThrowInvalidRequest_WhenUserIdMissingOrWhitespace(string userId)
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");

        // Act
        var act = () => Mediator.Send(new GetWishlistItemImageDownloadUrlCommand(userId, "f.png"));

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.InvalidRequest);
    }

    [Theory]
    [InlineData("")]
    [InlineData("   ")]
    public async Task ShouldThrowInvalidRequest_WhenFilenameMissingOrWhitespace(string filename)
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");

        // Act
        var act = () =>
            Mediator.Send(new GetWishlistItemImageDownloadUrlCommand("user-1", filename));

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.InvalidRequest);
    }
}
