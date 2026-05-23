using Scope.Application.Handlers.Admin.GrantItem;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain;
using Scope.Domain.Entities.Inventory;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.Admin.GrantItem;

public class AdminGrantItemCommandHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldInsertItemAndInventoryEntry_WhenValid()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").WithIsAnonymous(false).Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        List<ItemInstance>? capturedItems = null;
        List<InventoryEntry>? capturedEntries = null;
        Uow.ItemInstances.Setup(r => r.AddRangeAsync(It.IsAny<IEnumerable<ItemInstance>>()))
            .Callback<IEnumerable<ItemInstance>>(list => capturedItems = list.ToList())
            .Returns(Task.CompletedTask);
        Uow.InventoryEntries.Setup(r => r.AddRangeAsync(It.IsAny<IEnumerable<InventoryEntry>>()))
            .Callback<IEnumerable<InventoryEntry>>(list => capturedEntries = list.ToList())
            .Returns(Task.CompletedTask);

        // Act
        var result = await Mediator.Send(BuildValidCommand("user-1"));

        // Assert
        result.ItemInstanceId.Should().NotBeNullOrEmpty();
        result.InventoryEntryId.Should().NotBeNullOrEmpty();

        capturedItems.Should().NotBeNull().And.HaveCount(1);
        capturedEntries.Should().NotBeNull().And.HaveCount(1);

        var item = capturedItems![0];
        var entry = capturedEntries![0];

        item.Id.Should().Be(result.ItemInstanceId);
        item.UserId.Should().Be("user-1");
        item.Name.Should().Be("Tester Sword");
        item.ImageUrl.Should().Be("https://cdn.example.com/sword.png");
        item.IsDeleted.Should().BeFalse();
        item.BaseStats.Should().Contain("attackPower");

        entry.Id.Should().Be(result.InventoryEntryId);
        entry.ItemId.Should().Be(item.Id);
        entry.UserId.Should().Be("user-1");

        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task ShouldThrow404_WhenUserDoesNotExist()
    {
        // Arrange
        Uow.Users.Setup(r => r.GetByIdAsync("missing"))
            .ReturnsAsync((Domain.Entities.Users.User?)null);

        // Act
        var act = async () => await Mediator.Send(BuildValidCommand("missing"));

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(404);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.UserNotFound);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never);
    }

    [Fact]
    public async Task ShouldThrow400_WhenUserIsAnonymous()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").WithIsAnonymous(true).Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        // Act
        var act = async () => await Mediator.Send(BuildValidCommand("user-1"));

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(400);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.InvalidRequest);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never);
    }

    [Fact]
    public async Task ShouldThrow409_WhenUserHasFutureResetAt()
    {
        // Arrange
        var user = new UserBuilder()
            .WithId("user-1")
            .WithIsAnonymous(false)
            .WithResetAt(DateTime.UtcNow.AddMinutes(5))
            .Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        // Act
        var act = async () => await Mediator.Send(BuildValidCommand("user-1"));

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(409);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never);
    }

    [Fact]
    public async Task ShouldGrant_WhenUserHasPastResetAt()
    {
        // Arrange
        var user = new UserBuilder()
            .WithId("user-1")
            .WithIsAnonymous(false)
            .WithResetAt(DateTime.UtcNow.AddDays(-1))
            .Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        // Act
        var result = await Mediator.Send(BuildValidCommand("user-1"));

        // Assert
        result.ItemInstanceId.Should().NotBeNullOrEmpty();
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task ShouldThrow400_WhenUnknownStatKey()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").WithIsAnonymous(false).Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        var command = BuildValidCommand("user-1") with
        {
            BaseStats = new Dictionary<string, int> { ["attackPower"] = 5, ["bogusKey"] = 1 },
        };

        // Act
        var act = async () => await Mediator.Send(command);

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(400);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never);
    }

    [Fact]
    public async Task ShouldThrow400_WhenItemLevelBelowOne()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").WithIsAnonymous(false).Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        var command = BuildValidCommand("user-1") with { ItemLevel = 0 };

        // Act
        var act = async () => await Mediator.Send(command);

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(400);
    }

    [Fact]
    public async Task ShouldThrow400_WhenNameIsEmpty()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").WithIsAnonymous(false).Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        var command = BuildValidCommand("user-1") with { Name = "" };

        // Act
        var act = async () => await Mediator.Send(command);

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(400);
    }

    private static AdminGrantItemCommand BuildValidCommand(string userId)
    {
        return new AdminGrantItemCommand
        {
            UserId = userId,
            Name = "Tester Sword",
            Description = "A gift for early testers.",
            ImagePath = "",
            ImageUrl = "https://cdn.example.com/sword.png",
            ItemType = ItemType.Weapon,
            Rarity = ItemRarity.Legendary,
            ItemLevel = 10,
            BuyPrice = 0,
            BaseStats = new Dictionary<string, int> { ["attackPower"] = 50 },
            BonusStats = new Dictionary<string, int>(),
        };
    }
}
