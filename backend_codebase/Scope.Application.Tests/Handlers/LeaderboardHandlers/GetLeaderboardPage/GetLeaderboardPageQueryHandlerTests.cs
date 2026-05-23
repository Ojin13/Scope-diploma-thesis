using Scope.Application.Handlers.Leaderboard.GetLeaderboardPage;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain.Entities.Users;
using Scope.Domain.Services;

namespace Scope.Application.Tests.Handlers.LeaderboardHandlers.GetLeaderboardPage;

public class GetLeaderboardPageQueryHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldComputeRank_AsOffsetPlusIndexPlusOne()
    {
        // Arrange
        var users = new List<User>
        {
            new UserBuilder().WithId("u1").WithUserName("alpha").Build(),
            new UserBuilder().WithId("u2").WithUserName("beta").Build(),
            new UserBuilder().WithId("u3").WithUserName("gamma").Build(),
        };
        Uow.Users.Setup(r => r.GetLeaderboardPageAsync(10, 3)).ReturnsAsync(users);
        Uow.Users.Setup(r => r.GetNonAnonymousUserCountAsync()).ReturnsAsync(42);

        // Act
        var result = await Mediator.Send(new GetLeaderboardPageQuery { Offset = 10, Limit = 3 });

        // Assert
        result.Entries.Should().HaveCount(3);
        result.Entries[0].Rank.Should().Be(11);
        result.Entries[1].Rank.Should().Be(12);
        result.Entries[2].Rank.Should().Be(13);
        result.TotalCount.Should().Be(42);
    }

    [Fact]
    public async Task ShouldComputeLevel_ViaExperienceService()
    {
        // Arrange
        const int exp = 1234;
        var expectedLevel = ExperienceService.CalculateLevelFromExperience(exp);
        var users = new List<User> { new UserBuilder().WithId("u1").WithExpAmount(exp).Build() };
        Uow.Users.Setup(r => r.GetLeaderboardPageAsync(0, 1)).ReturnsAsync(users);
        Uow.Users.Setup(r => r.GetNonAnonymousUserCountAsync()).ReturnsAsync(1);

        // Act
        var result = await Mediator.Send(new GetLeaderboardPageQuery { Offset = 0, Limit = 1 });

        // Assert
        result.Entries[0].ExpAmount.Should().Be(exp);
        result.Entries[0].Level.Should().Be(expectedLevel);
    }

    [Fact]
    public async Task ShouldMapAllFields_FromUserToEntry()
    {
        // Arrange
        var createdAt = new DateTime(2025, 3, 1, 0, 0, 0, DateTimeKind.Utc);
        var user = new User
        {
            Id = "u1",
            UserName = "hero",
            Email = "h@example.com",
            IsAnonymous = false,
            ProfilePictureFilename = "profile_u1_a.png",
            EncryptedEncryptionKey = "k",
            HmacKey = "hk",
            ExpAmount = 500,
            AvatarClass = AvatarClass.Knight,
            Armor = 10,
            Strength = 7,
            Intelligence = 3,
            Speed = 5,
            Luck = 2,
            Vitality = 6,
            CreatedAt = createdAt,
            UpdatedAt = createdAt,
            IsDeleted = false,
        };
        Uow.Users.Setup(r => r.GetLeaderboardPageAsync(0, 10)).ReturnsAsync([user]);
        Uow.Users.Setup(r => r.GetNonAnonymousUserCountAsync()).ReturnsAsync(1);

        // Act
        var result = await Mediator.Send(new GetLeaderboardPageQuery { Offset = 0, Limit = 10 });

        // Assert
        var entry = result.Entries.Single();
        entry.Id.Should().Be("u1");
        entry.UserName.Should().Be("hero");
        entry.ProfilePictureFilename.Should().Be("profile_u1_a.png");
        entry.AvatarClass.Should().Be(AvatarClass.Knight);
        entry.Armor.Should().Be(10);
        entry.Strength.Should().Be(7);
        entry.Intelligence.Should().Be(3);
        entry.Speed.Should().Be(5);
        entry.Luck.Should().Be(2);
        entry.Vitality.Should().Be(6);
        entry.CreatedAt.Should().Be(createdAt);
    }

    [Fact]
    public async Task ShouldReturnEmptyEntries_WhenRepoReturnsNoUsers()
    {
        // Arrange
        Uow.Users.Setup(r => r.GetLeaderboardPageAsync(100, 10)).ReturnsAsync([]);
        Uow.Users.Setup(r => r.GetNonAnonymousUserCountAsync()).ReturnsAsync(7);

        // Act
        var result = await Mediator.Send(new GetLeaderboardPageQuery { Offset = 100, Limit = 10 });

        // Assert
        result.Entries.Should().BeEmpty();
        result.TotalCount.Should().Be(7);
    }
}
