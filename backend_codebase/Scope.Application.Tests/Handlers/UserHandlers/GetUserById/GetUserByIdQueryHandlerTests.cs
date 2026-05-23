using Scope.Application.Handlers.GetUserById;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain.Entities.Users;

namespace Scope.Application.Tests.Handlers.UserHandlers.GetUserById;

public class GetUserByIdQueryHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldReturnPublicSummary_WhenFound()
    {
        // Arrange
        var user = new UserBuilder()
            .WithId("user-1")
            .WithUserName("testuser")
            .WithEmail("test@test.com")
            .WithExpAmount(420)
            .WithProfilePictureFilename("pic.jpg")
            .Build();
        user.AvatarClass = AvatarClass.Wizard;

        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        // Act
        var result = await Mediator.Send(new GetUserByIdQuery { UserId = "user-1" });

        // Assert
        result.Should().NotBeNull();
        result.Id.Should().Be("user-1");
        result.UserName.Should().Be("testuser");
        result.Email.Should().Be("test@test.com");
        result.IsAnonymous.Should().BeFalse();
        result.ProfilePictureFilename.Should().Be("pic.jpg");
        result.AvatarClass.Should().Be(AvatarClass.Wizard);
        result.ExpAmount.Should().Be(420);
    }

    [Fact]
    public async Task ShouldReturnNullAvatarClass_WhenUserHasNotSelectedClass()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").Build();
        user.AvatarClass = null;

        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        // Act
        var result = await Mediator.Send(new GetUserByIdQuery { UserId = "user-1" });

        // Assert
        result.AvatarClass.Should().BeNull();
    }

    [Fact]
    public async Task ShouldReturnTombstone_WhenUserDoesNotExist()
    {
        // Arrange
        Uow.Users.Setup(r => r.GetByIdAsync("nonexistent")).ReturnsAsync((User?)null);

        // Act
        var result = await Mediator.Send(new GetUserByIdQuery { UserId = "nonexistent" });

        // Assert
        result.Should().NotBeNull();
        result.Id.Should().Be("nonexistent");
        result.IsDeleted.Should().BeTrue();
        result.UserName.Should().Be("Deleted user");
        result.Email.Should().BeEmpty();
        result.ProfilePictureFilename.Should().BeNull();
        result.AvatarClass.Should().BeNull();
        result.ExpAmount.Should().Be(0);
    }
}
