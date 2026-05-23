using Scope.Application.Handlers.SelectAvatarClass;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain;
using Scope.Domain.Entities.Users;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.UserHandlers.SelectAvatarClass;

public class SelectAvatarClassCommandHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldSetAvatarClass_WhenValid()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        // Act
        await Mediator.Send(
            new SelectAvatarClassCommand
            {
                UserId = "user-1",
                AvatarClass = AvatarClass.Knight,
                Armor = 3,
                Strength = 4,
                Intelligence = 1,
                Speed = 2,
                Luck = 2,
                Vitality = 5,
            }
        );

        // Assert
        user.AvatarClass.Should().Be(AvatarClass.Knight);
        user.Armor.Should().Be(3);
        user.Strength.Should().Be(4);
        user.Intelligence.Should().Be(1);
        user.Speed.Should().Be(2);
        user.Luck.Should().Be(2);
        user.Vitality.Should().Be(5);
        Uow.Users.Verify(
            r => r.UpdateRangeAsync(It.Is<IEnumerable<User>>(u => u.Any())),
            Times.Once
        );
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task ShouldThrowForbidden_WhenSettingForAnotherUser()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("different-user");

        // Act
        var act = async () =>
            await Mediator.Send(
                new SelectAvatarClassCommand
                {
                    UserId = "user-1",
                    AvatarClass = AvatarClass.Wizard,
                    Armor = 1,
                    Strength = 2,
                    Intelligence = 5,
                    Speed = 3,
                    Luck = 3,
                    Vitality = 3,
                }
            );

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(403);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.Forbidden);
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
                new SelectAvatarClassCommand
                {
                    UserId = "user-1",
                    AvatarClass = AvatarClass.Archer,
                    Armor = 1,
                    Strength = 2,
                    Intelligence = 2,
                    Speed = 5,
                    Luck = 3,
                    Vitality = 4,
                }
            );

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(404);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.UserNotFound);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldChangeClassButPreserveAttributes_WhenAlreadySelected()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").Build();
        user.AvatarClass = AvatarClass.Rogue;
        user.Armor = 10;
        user.Strength = 15;
        user.Intelligence = 8;
        user.Speed = 20;
        user.Luck = 12;
        user.Vitality = 14;
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        // Act
        await Mediator.Send(
            new SelectAvatarClassCommand
            {
                UserId = "user-1",
                AvatarClass = AvatarClass.Knight,
                Armor = 3,
                Strength = 4,
                Intelligence = 1,
                Speed = 2,
                Luck = 2,
                Vitality = 5,
            }
        );

        // Assert
        user.AvatarClass.Should().Be(AvatarClass.Knight);
        user.Armor.Should().Be(10);
        user.Strength.Should().Be(15);
        user.Intelligence.Should().Be(8);
        user.Speed.Should().Be(20);
        user.Luck.Should().Be(12);
        user.Vitality.Should().Be(14);
        Uow.Users.Verify(
            r => r.UpdateRangeAsync(It.Is<IEnumerable<User>>(u => u.Any())),
            Times.Once
        );
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Once);
    }
}
