using Scope.Application.Handlers.Images.UploadWishlistItemImage;
using Scope.Application.Services;
using Scope.Application.Tests.TestUtilities;
using Scope.Domain;
using Scope.Domain.Entities.Inventory;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.ImageHandlers.UploadWishlistItemImage;

public class UploadWishlistItemImageHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldReturnSignedUrl_WhenOwnerIsValid()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.WishlistItems.Setup(r => r.GetByIdAsync("item-1"))
            .ReturnsAsync(BuildItem("item-1", "user-1"));
        GcsService.Setup(s => s.IsAllowedContentType("image/png")).Returns(true);
        GcsService.Setup(s => s.GetFileExtension("image/png")).Returns(".png");
        GcsService.Setup(s => s.MaxFileSizeBytes).Returns(5_000_000);
        GcsService
            .Setup(s => s.GenerateUploadSignedUrlAsync(It.IsAny<string>(), "image/png"))
            .ReturnsAsync(
                new SignedUrlResult
                {
                    SignedUrl = "https://signed.example/upload",
                    ObjectPath = "ignored",
                    ExpiresAt = DateTime.UtcNow.AddMinutes(15),
                }
            );

        // Act
        var result = await Mediator.Send(new UploadWishlistItemImageCommand("item-1", "image/png"));

        // Assert
        result.SignedUrl.Should().Be("https://signed.example/upload");
        result.Filename.Should().StartWith("wishlistItem_item-1_");
        result.Filename.Should().EndWith(".png");
        result.MaxFileSizeBytes.Should().Be(5_000_000);
        GcsService.Verify(
            s =>
                s.GenerateUploadSignedUrlAsync(
                    It.Is<string>(p =>
                        p.StartsWith("users/user-1/wishlistItems/wishlistItem_item-1_")
                    ),
                    "image/png"
                ),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldThrowAuthRequired_WhenNotAuthenticated()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(false);

        // Act
        var act = () => Mediator.Send(new UploadWishlistItemImageCommand("item-1", "image/png"));

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.AuthenticationRequired);
    }

    [Fact]
    public async Task ShouldThrowInvalidContentType_WhenNotAllowed()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        GcsService.Setup(s => s.IsAllowedContentType("text/plain")).Returns(false);

        // Act
        var act = () => Mediator.Send(new UploadWishlistItemImageCommand("item-1", "text/plain"));

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.InvalidContentType);
    }

    [Theory]
    [InlineData(false)]
    [InlineData(true)]
    public async Task ShouldThrowInvalidRequest_WhenItemMissingOrSoftDeleted(bool softDeleted)
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        GcsService.Setup(s => s.IsAllowedContentType("image/png")).Returns(true);

        if (softDeleted)
        {
            var item = BuildItem("item-1", "user-1");
            item.IsDeleted = true;
            Uow.WishlistItems.Setup(r => r.GetByIdAsync("item-1")).ReturnsAsync(item);
        }
        else
        {
            Uow.WishlistItems.Setup(r => r.GetByIdAsync("item-1"))
                .ReturnsAsync((WishlistItem?)null);
        }

        // Act
        var act = () => Mediator.Send(new UploadWishlistItemImageCommand("item-1", "image/png"));

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.InvalidRequest);
        ex.Which.StatusCode.Should().Be(404);
    }

    [Fact]
    public async Task ShouldThrowForbidden_WhenItemBelongsToAnotherUser()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        GcsService.Setup(s => s.IsAllowedContentType("image/png")).Returns(true);
        Uow.WishlistItems.Setup(r => r.GetByIdAsync("item-1"))
            .ReturnsAsync(BuildItem("item-1", "other-user"));

        // Act
        var act = () => Mediator.Send(new UploadWishlistItemImageCommand("item-1", "image/png"));

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.Forbidden);
    }

    private static WishlistItem BuildItem(string id, string userId) =>
        new()
        {
            Id = id,
            UserId = userId,
            Name = "Bike",
            SilverPrice = 500,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };
}
