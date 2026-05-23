using Scope.Application.Handlers.Users.GetCurrentUser;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain;
using Scope.Domain.Entities.Users;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.UserHandlers.GetCurrentUser;

public class GetCurrentUserQueryHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldReturnFullUser_WhenFound()
    {
        // Arrange
        var user = new UserBuilder()
            .WithId("user-1")
            .WithUserName("testuser")
            .WithEmail("test@example.com")
            .WithGoldAmount(1500)
            .WithExpAmount(420)
            .WithSilverAmount(7)
            .Build();
        user.AvatarClass = AvatarClass.Knight;
        user.Armor = 10;
        user.Strength = 12;
        user.Intelligence = 5;
        user.Speed = 6;
        user.Luck = 8;
        user.Vitality = 11;
        user.RealLifeStrength = 65;
        user.RealLifeIntelligence = 70;
        user.HasCompletedChecklist = true;
        user.Gender = OnboardingGender.Female;
        user.BirthYear = 1993;

        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        // Act
        var result = await Mediator.Send(new GetCurrentUserQuery());

        // Assert
        result.Id.Should().Be("user-1");
        result.UserName.Should().Be("testuser");
        result.Email.Should().Be("test@example.com");
        result.GoldAmount.Should().Be(1500);
        result.ExpAmount.Should().Be(420);
        result.SilverAmount.Should().Be(7);
        result.AvatarClass.Should().Be(AvatarClass.Knight);
        result.Armor.Should().Be(10);
        result.Strength.Should().Be(12);
        result.Intelligence.Should().Be(5);
        result.Speed.Should().Be(6);
        result.Luck.Should().Be(8);
        result.Vitality.Should().Be(11);
        result.RealLifeStrength.Should().Be(65);
        result.RealLifeIntelligence.Should().Be(70);
        result.HasCompletedChecklist.Should().BeTrue();
        result.Gender.Should().Be(OnboardingGender.Female);
        result.BirthYear.Should().Be(1993);
    }

    [Fact]
    public async Task ShouldThrowUnauthorized_WhenNoAuthenticatedUser()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns((string?)null);

        // Act
        var act = async () => await Mediator.Send(new GetCurrentUserQuery());

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(401);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.AuthenticationRequired);
    }

    [Fact]
    public async Task ShouldThrowNotFound_WhenUserDoesNotExist()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync((User?)null);

        // Act
        var act = async () => await Mediator.Send(new GetCurrentUserQuery());

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(404);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.UserNotFound);
    }
}
