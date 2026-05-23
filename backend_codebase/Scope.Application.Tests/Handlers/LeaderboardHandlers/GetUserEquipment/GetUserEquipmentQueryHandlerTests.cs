using Scope.Application.Handlers.Leaderboard.GetUserEquipment;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain;
using Scope.Domain.Entities.Inventory;
using Scope.Domain.Entities.Users;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.LeaderboardHandlers.GetUserEquipment;

public class GetUserEquipmentQueryHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldReturnUserProfileAndEquipment_HappyPath()
    {
        // Arrange
        var user = new UserBuilder()
            .WithId("user-1")
            .WithUserName("hero")
            .WithExpAmount(500)
            .Build();
        user.AvatarClass = AvatarClass.Wizard;
        user.Strength = 5;
        user.RealLifeCharisma = 70;
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        var equipped = BuildEquipped("eq-1", "user-1", EquipmentSlot.Weapon, "item-1");
        Uow.EquippedItems.Setup(r => r.GetByUserIdAsync("user-1")).ReturnsAsync([equipped]);

        var instance = BuildItem("item-1");
        Uow.ItemInstances.Setup(r =>
                r.GetByIdsAsync(It.Is<List<string>>(l => l.Contains("item-1")))
            )
            .ReturnsAsync([instance]);

        // Act
        var result = await Mediator.Send(new GetUserEquipmentQuery { UserId = "user-1" });

        // Assert
        result.Id.Should().Be("user-1");
        result.UserName.Should().Be("hero");
        result.ExpAmount.Should().Be(500);
        result.AvatarClass.Should().Be(AvatarClass.Wizard);
        result.Strength.Should().Be(5);
        result.RealLifeCharisma.Should().Be(70);
        result.EquippedItems.Should().HaveCount(1);
        result.EquippedItems[0].Id.Should().Be("eq-1");
        result.EquippedItems[0].Slot.Should().Be(EquipmentSlot.Weapon);
        result.EquippedItems[0].ItemInstanceId.Should().Be("item-1");
        result.EquippedItems[0].ItemName.Should().Be("Sword");
    }

    [Fact]
    public async Task ShouldThrowUserNotFound_WhenUserMissing()
    {
        // Arrange
        Uow.Users.Setup(r => r.GetByIdAsync("ghost")).ReturnsAsync((User?)null);

        // Act
        var act = () => Mediator.Send(new GetUserEquipmentQuery { UserId = "ghost" });

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.UserNotFound);
        ex.Which.StatusCode.Should().Be(404);
    }

    [Fact]
    public async Task ShouldFilterOutSoftDeletedEquippedItems()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        var live = BuildEquipped("eq-live", "user-1", EquipmentSlot.Weapon, "item-1");
        var dead = BuildEquipped("eq-dead", "user-1", EquipmentSlot.Helmet, "item-2");
        dead.IsDeleted = true;
        Uow.EquippedItems.Setup(r => r.GetByUserIdAsync("user-1")).ReturnsAsync([live, dead]);

        Uow.ItemInstances.Setup(r => r.GetByIdsAsync(It.IsAny<List<string>>()))
            .ReturnsAsync([BuildItem("item-1")]);

        // Act
        var result = await Mediator.Send(new GetUserEquipmentQuery { UserId = "user-1" });

        // Assert
        result.EquippedItems.Should().ContainSingle().Which.Id.Should().Be("eq-live");
        // Soft deleted slot id was never looked up.
        Uow.ItemInstances.Verify(
            r => r.GetByIdsAsync(It.Is<List<string>>(l => !l.Contains("item-2"))),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldFilterOutSoftDeletedItemInstances()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        var equipped = BuildEquipped("eq-1", "user-1", EquipmentSlot.Weapon, "item-1");
        Uow.EquippedItems.Setup(r => r.GetByUserIdAsync("user-1")).ReturnsAsync([equipped]);

        var deletedInstance = BuildItem("item-1");
        deletedInstance.IsDeleted = true;
        Uow.ItemInstances.Setup(r => r.GetByIdsAsync(It.IsAny<List<string>>()))
            .ReturnsAsync([deletedInstance]);

        // Act
        var result = await Mediator.Send(new GetUserEquipmentQuery { UserId = "user-1" });

        // Assert
        result.EquippedItems.Should().BeEmpty();
    }

    [Fact]
    public async Task ShouldSkipEquippedItems_WhenMatchingItemInstanceMissing()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        var orphan = BuildEquipped("eq-orphan", "user-1", EquipmentSlot.Ring, "missing");
        Uow.EquippedItems.Setup(r => r.GetByUserIdAsync("user-1")).ReturnsAsync([orphan]);
        Uow.ItemInstances.Setup(r => r.GetByIdsAsync(It.IsAny<List<string>>())).ReturnsAsync([]);

        // Act
        var result = await Mediator.Send(new GetUserEquipmentQuery { UserId = "user-1" });

        // Assert
        result.EquippedItems.Should().BeEmpty();
    }

    [Fact]
    public async Task ShouldSkipItemInstanceLookup_WhenNoEquippedItems()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);
        Uow.EquippedItems.Setup(r => r.GetByUserIdAsync("user-1")).ReturnsAsync([]);

        // Act
        var result = await Mediator.Send(new GetUserEquipmentQuery { UserId = "user-1" });

        // Assert
        result.EquippedItems.Should().BeEmpty();
        Uow.ItemInstances.Verify(r => r.GetByIdsAsync(It.IsAny<List<string>>()), Times.Never);
    }

    private static EquippedItem BuildEquipped(
        string id,
        string userId,
        EquipmentSlot slot,
        string itemInstanceId
    ) =>
        new()
        {
            Id = id,
            UserId = userId,
            Slot = slot,
            ItemInstanceId = itemInstanceId,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };

    private static ItemInstance BuildItem(string id) =>
        new()
        {
            Id = id,
            UserId = "user-1",
            Name = "Sword",
            Description = "Sharp",
            ImagePath = "images/sword.png",
            ItemType = ItemType.Weapon,
            BaseStats = "{}",
            BonusStats = "{}",
            BuyPrice = 100,
            ItemLevel = 1,
            Rarity = ItemRarity.Common,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };
}
