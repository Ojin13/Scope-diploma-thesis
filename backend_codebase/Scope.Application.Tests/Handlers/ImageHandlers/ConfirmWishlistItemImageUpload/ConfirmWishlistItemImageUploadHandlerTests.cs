using Scope.Application.Handlers.Images.ConfirmWishlistItemImageUpload;
using Scope.Application.Tests.TestUtilities;
using Scope.Domain;
using Scope.Domain.Entities.Inventory;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.ImageHandlers.ConfirmWishlistItemImageUpload;

public class ConfirmWishlistItemImageUploadHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldUpdateItemAndReturnSuccess_WhenFilenameValid()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var item = BuildItem("item-1", "user-1");
        Uow.WishlistItems.Setup(r => r.GetByIdAsync("item-1")).ReturnsAsync(item);

        // Act
        var result = await Mediator.Send(
            new ConfirmWishlistItemImageUploadCommand("item-1", "wishlistItem_item-1_abc.png")
        );

        // Assert
        result.Success.Should().BeTrue();
        result.Filename.Should().Be("wishlistItem_item-1_abc.png");
        Uow.WishlistItems.Verify(
            r =>
                r.UpdateRangeAsync(
                    It.Is<IEnumerable<WishlistItem>>(items =>
                        items.Single().ImageFilename == "wishlistItem_item-1_abc.png"
                    )
                ),
            Times.Once
        );
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task ShouldDeleteOldImage_WhenOldFilenameExists()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var item = BuildItem("item-1", "user-1");
        item.ImageFilename = "wishlistItem_item-1_old.png";
        Uow.WishlistItems.Setup(r => r.GetByIdAsync("item-1")).ReturnsAsync(item);

        // Act
        await Mediator.Send(
            new ConfirmWishlistItemImageUploadCommand("item-1", "wishlistItem_item-1_new.png")
        );

        // Assert
        GcsService.Verify(
            s => s.DeleteObjectAsync("users/user-1/wishlistItems/wishlistItem_item-1_old.png"),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldSkipDeleteOldImage_WhenNoPreviousFilename()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var item = BuildItem("item-1", "user-1");
        item.ImageFilename = null;
        Uow.WishlistItems.Setup(r => r.GetByIdAsync("item-1")).ReturnsAsync(item);

        // Act
        await Mediator.Send(
            new ConfirmWishlistItemImageUploadCommand("item-1", "wishlistItem_item-1_new.png")
        );

        // Assert
        GcsService.Verify(s => s.DeleteObjectAsync(It.IsAny<string>()), Times.Never);
    }

    [Fact]
    public async Task ShouldSucceed_EvenWhenOldImageDeleteThrows()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var item = BuildItem("item-1", "user-1");
        item.ImageFilename = "wishlistItem_item-1_old.png";
        Uow.WishlistItems.Setup(r => r.GetByIdAsync("item-1")).ReturnsAsync(item);
        GcsService
            .Setup(s => s.DeleteObjectAsync(It.IsAny<string>()))
            .ThrowsAsync(new Exception("gcs down"));

        // Act
        var result = await Mediator.Send(
            new ConfirmWishlistItemImageUploadCommand("item-1", "wishlistItem_item-1_new.png")
        );

        // Assert
        result.Success.Should().BeTrue();
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task ShouldThrowInvalidRequest_WhenFilenamePatternMismatch()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");

        // Act - filename for a different item id
        var act = () =>
            Mediator.Send(
                new ConfirmWishlistItemImageUploadCommand("item-1", "wishlistItem_item-2_abc.png")
            );

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.InvalidRequest);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never);
    }

    [Fact]
    public async Task ShouldThrowForbidden_WhenItemBelongsToAnotherUser()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.WishlistItems.Setup(r => r.GetByIdAsync("item-1"))
            .ReturnsAsync(BuildItem("item-1", "other-user"));

        // Act
        var act = () =>
            Mediator.Send(
                new ConfirmWishlistItemImageUploadCommand("item-1", "wishlistItem_item-1_abc.png")
            );

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.Forbidden);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never);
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
