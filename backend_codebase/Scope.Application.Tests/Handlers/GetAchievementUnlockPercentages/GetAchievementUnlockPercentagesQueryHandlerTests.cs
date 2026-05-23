using Scope.Application.Handlers.GetAchievementUnlockPercentages;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain.Entities.Users;

namespace Scope.Application.Tests.Handlers.GetAchievementUnlockPercentages;

public class GetAchievementUnlockPercentagesQueryHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldReturnCorrectPercentages_WhenAchievementsExist()
    {
        // Arrange
        var users = new List<User>
        {
            new UserBuilder().WithId("user-1").Build(),
            new UserBuilder().WithId("user-2").Build(),
            new UserBuilder().WithId("user-3").Build(),
            new UserBuilder().WithId("user-4").Build(),
        };
        Uow.Users.Setup(r => r.GetAllAsync()).ReturnsAsync(users);

        var unlockCounts = new Dictionary<string, int>
        {
            { "max_all_stats", 1 }, // 1 out of 4 = 25%
            { "zero_all_stats", 2 }, // 2 out of 4 = 50%
        };
        Uow.UserAchievements.Setup(r => r.GetUnlockCountsAsync()).ReturnsAsync(unlockCounts);

        // Act
        var result = await Mediator.Send(new GetAchievementUnlockPercentagesQuery());

        // Assert
        result.Percentages.Should().HaveCount(2);
        result
            .Percentages.Should()
            .Contain(p =>
                p.AchievementDefinitionId == "max_all_stats"
                && Math.Abs(p.UnlockPercentage - 25) < 0.01
            );
        result
            .Percentages.Should()
            .Contain(p =>
                p.AchievementDefinitionId == "zero_all_stats"
                && Math.Abs(p.UnlockPercentage - 50) < 0.01
            );
    }

    [Fact]
    public async Task ShouldReturnEmptyList_WhenNoAchievementsExist()
    {
        // Arrange
        var users = new List<User> { new UserBuilder().WithId("user-1").Build() };
        Uow.Users.Setup(r => r.GetAllAsync()).ReturnsAsync(users);
        Uow.UserAchievements.Setup(r => r.GetUnlockCountsAsync())
            .ReturnsAsync(new Dictionary<string, int>());

        // Act
        var result = await Mediator.Send(new GetAchievementUnlockPercentagesQuery());

        // Assert
        result.Percentages.Should().BeEmpty();
    }

    [Fact]
    public async Task ShouldReturnEmptyList_WhenNoUsersExist()
    {
        // Arrange
        Uow.Users.Setup(r => r.GetAllAsync()).ReturnsAsync(new List<User>());
        Uow.UserAchievements.Setup(r => r.GetUnlockCountsAsync())
            .ReturnsAsync(new Dictionary<string, int> { { "max_all_stats", 1 } });

        // Act
        var result = await Mediator.Send(new GetAchievementUnlockPercentagesQuery());

        // Assert
        result.Percentages.Should().BeEmpty();
    }

    [Fact]
    public async Task ShouldExcludeDeletedUsers_FromPercentageCalculation()
    {
        // Arrange - 3 users total, 1 deleted = 2 active
        var users = new List<User>
        {
            new UserBuilder().WithId("user-1").Build(),
            new UserBuilder().WithId("user-2").Build(),
            new UserBuilder().WithId("user-3").WithIsDeleted(true).Build(),
        };
        Uow.Users.Setup(r => r.GetAllAsync()).ReturnsAsync(users);

        var unlockCounts = new Dictionary<string, int>
        {
            { "max_all_stats", 1 }, // 1 out of 2 active = 50%
        };
        Uow.UserAchievements.Setup(r => r.GetUnlockCountsAsync()).ReturnsAsync(unlockCounts);

        // Act
        var result = await Mediator.Send(new GetAchievementUnlockPercentagesQuery());

        // Assert
        result.Percentages.Should().HaveCount(1);
        result
            .Percentages.Should()
            .Contain(p =>
                p.AchievementDefinitionId == "max_all_stats"
                && Math.Abs(p.UnlockPercentage - 50) < 0.01
            );
    }
}
