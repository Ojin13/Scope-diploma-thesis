using Scope.Application.Handlers.Arena.GetArenaMatchmake;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain;
using Scope.Domain.Entities.Inventory;
using Scope.Domain.Entities.Users;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.ArenaHandlers.GetArenaMatchmake;

public class GetArenaMatchmakeQueryHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldReturnOpponent_WhenMatchFound()
    {
        // Arrange
        var currentUser = new UserBuilder().WithId("user-1").WithExpAmount(500).Build();
        var opponent = new UserBuilder()
            .WithId("opponent-1")
            .WithUserName("opponent")
            .WithExpAmount(480)
            .Build();
        opponent.AvatarClass = AvatarClass.Knight;
        opponent.Armor = 10;
        opponent.Strength = 15;

        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(currentUser);
        Uow.ArenaFights.Setup(r =>
                r.GetRecentOpponentIdsAsync("user-1", 3, It.IsAny<CancellationToken>())
            )
            .ReturnsAsync(new List<string>());
        Uow.Users.Setup(r =>
                r.GetRandomMatchmakeOpponentAsync(
                    "user-1",
                    500,
                    It.IsAny<IReadOnlyCollection<string>?>()
                )
            )
            .ReturnsAsync(opponent);
        Uow.EquippedItems.Setup(r => r.GetByUserIdAsync("opponent-1"))
            .ReturnsAsync(new List<EquippedItem>());

        // Act
        var result = await Mediator.Send(new GetArenaMatchmakeQuery());

        // Assert
        result.Id.Should().Be("opponent-1");
        result.UserName.Should().Be("opponent");
        result.ExpAmount.Should().Be(480);
        result.AvatarClass.Should().Be(AvatarClass.Knight);
        result.Armor.Should().Be(10);
        result.Strength.Should().Be(15);
        result.EquippedItems.Should().BeEmpty();
    }

    [Fact]
    public async Task ShouldThrowUnauthorized_WhenUserNotAuthenticated()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns((string?)null);

        // Act
        var act = async () => await Mediator.Send(new GetArenaMatchmakeQuery());

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(401);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.Unauthorized);
    }

    [Fact]
    public async Task ShouldThrowNotFound_WhenCurrentUserDoesNotExist()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync((User?)null);

        // Act
        var act = async () => await Mediator.Send(new GetArenaMatchmakeQuery());

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(404);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.UserNotFound);
    }

    [Fact]
    public async Task ShouldThrowNotFound_WhenNoOpponentAvailable()
    {
        // Arrange
        var currentUser = new UserBuilder().WithId("user-1").WithExpAmount(500).Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(currentUser);
        Uow.ArenaFights.Setup(r =>
                r.GetRecentOpponentIdsAsync("user-1", 3, It.IsAny<CancellationToken>())
            )
            .ReturnsAsync(new List<string>());
        Uow.Users.Setup(r =>
                r.GetRandomMatchmakeOpponentAsync(
                    "user-1",
                    500,
                    It.IsAny<IReadOnlyCollection<string>?>()
                )
            )
            .ReturnsAsync((User?)null);

        // Act
        var act = async () => await Mediator.Send(new GetArenaMatchmakeQuery());

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(404);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.NoOpponentFound);
    }

    [Fact]
    public async Task ShouldExcludeRecentOpponents_WhenMatchmaking()
    {
        // Arrange
        var currentUser = new UserBuilder().WithId("user-1").WithExpAmount(500).Build();
        var opponent = new UserBuilder().WithId("opponent-9").WithExpAmount(490).Build();
        var recentIds = new List<string> { "opponent-1", "opponent-2", "opponent-3" };

        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(currentUser);
        Uow.ArenaFights.Setup(r =>
                r.GetRecentOpponentIdsAsync("user-1", 3, It.IsAny<CancellationToken>())
            )
            .ReturnsAsync(recentIds);
        Uow.Users.Setup(r =>
                r.GetRandomMatchmakeOpponentAsync(
                    "user-1",
                    500,
                    It.Is<IReadOnlyCollection<string>?>(ids =>
                        ids != null && ids.SequenceEqual(recentIds)
                    )
                )
            )
            .ReturnsAsync(opponent);
        Uow.EquippedItems.Setup(r => r.GetByUserIdAsync("opponent-9"))
            .ReturnsAsync(new List<EquippedItem>());

        // Act
        var result = await Mediator.Send(new GetArenaMatchmakeQuery());

        // Assert
        result.Id.Should().Be("opponent-9");
        Uow.Users.Verify(
            r =>
                r.GetRandomMatchmakeOpponentAsync(
                    "user-1",
                    500,
                    It.Is<IReadOnlyCollection<string>?>(ids =>
                        ids != null && ids.SequenceEqual(recentIds)
                    )
                ),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldReturnEquippedItems_WhenOpponentHasEquipment()
    {
        // Arrange
        var currentUser = new UserBuilder().WithId("user-1").WithExpAmount(100).Build();
        var opponent = new UserBuilder().WithId("opponent-1").WithExpAmount(120).Build();

        var equippedItem = new EquippedItem
        {
            Id = "eq-1",
            UserId = "opponent-1",
            Slot = EquipmentSlot.Weapon,
            ItemInstanceId = "item-1",
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };

        var itemInstance = new ItemInstance
        {
            Id = "item-1",
            UserId = "opponent-1",
            Name = "Dragon Sword",
            Description = "A fiery blade",
            ImagePath = "assets/items/dragon_sword.png",
            ItemType = ItemType.Weapon,
            BaseStats = """{"strength":10}""",
            BonusStats = """{"luck":2}""",
            BuyPrice = 500,
            ItemLevel = 5,
            Rarity = ItemRarity.Epic,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };

        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(currentUser);
        Uow.ArenaFights.Setup(r =>
                r.GetRecentOpponentIdsAsync("user-1", 3, It.IsAny<CancellationToken>())
            )
            .ReturnsAsync(new List<string>());
        Uow.Users.Setup(r =>
                r.GetRandomMatchmakeOpponentAsync(
                    "user-1",
                    100,
                    It.IsAny<IReadOnlyCollection<string>?>()
                )
            )
            .ReturnsAsync(opponent);
        Uow.EquippedItems.Setup(r => r.GetByUserIdAsync("opponent-1"))
            .ReturnsAsync(new List<EquippedItem> { equippedItem });
        Uow.ItemInstances.Setup(r => r.GetByIdsAsync(It.IsAny<List<string>>()))
            .ReturnsAsync(new List<ItemInstance> { itemInstance });

        // Act
        var result = await Mediator.Send(new GetArenaMatchmakeQuery());

        // Assert
        result.EquippedItems.Should().HaveCount(1);
        result.EquippedItems[0].ItemName.Should().Be("Dragon Sword");
        result.EquippedItems[0].Slot.Should().Be(EquipmentSlot.Weapon);
        result.EquippedItems[0].Rarity.Should().Be(ItemRarity.Epic);
        result.EquippedItems[0].ItemLevel.Should().Be(5);
    }

    [Fact]
    public async Task ShouldExcludeDeletedEquippedItems()
    {
        // Arrange
        var currentUser = new UserBuilder().WithId("user-1").WithExpAmount(100).Build();
        var opponent = new UserBuilder().WithId("opponent-1").WithExpAmount(120).Build();

        var deletedEquippedItem = new EquippedItem
        {
            Id = "eq-1",
            UserId = "opponent-1",
            Slot = EquipmentSlot.Helmet,
            ItemInstanceId = "item-1",
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = true,
        };

        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(currentUser);
        Uow.ArenaFights.Setup(r =>
                r.GetRecentOpponentIdsAsync("user-1", 3, It.IsAny<CancellationToken>())
            )
            .ReturnsAsync(new List<string>());
        Uow.Users.Setup(r =>
                r.GetRandomMatchmakeOpponentAsync(
                    "user-1",
                    100,
                    It.IsAny<IReadOnlyCollection<string>?>()
                )
            )
            .ReturnsAsync(opponent);
        Uow.EquippedItems.Setup(r => r.GetByUserIdAsync("opponent-1"))
            .ReturnsAsync(new List<EquippedItem> { deletedEquippedItem });

        // Act
        var result = await Mediator.Send(new GetArenaMatchmakeQuery());

        // Assert
        result.EquippedItems.Should().BeEmpty();
    }
}
