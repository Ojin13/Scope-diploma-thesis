using Scope.Application.Handlers.Leaderboard.GetMyRank;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain;
using Scope.Domain.Entities.Users;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.LeaderboardHandlers.GetMyRank;

public class GetMyRankQueryHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldReturnRankAndTotal_WhenUserExists()
    {
        // Arrange
        var user = new UserBuilder().WithId("user-1").Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);
        Uow.Users.Setup(r => r.GetUserRankAsync("user-1")).ReturnsAsync(17);
        Uow.Users.Setup(r => r.GetNonAnonymousUserCountAsync()).ReturnsAsync(120);

        // Act
        var result = await Mediator.Send(new GetMyRankQuery { UserId = "user-1" });

        // Assert
        result.Rank.Should().Be(17);
        result.TotalPlayers.Should().Be(120);
    }

    [Fact]
    public async Task ShouldThrowUserNotFound_WhenUserMissing()
    {
        // Arrange
        Uow.Users.Setup(r => r.GetByIdAsync("ghost")).ReturnsAsync((User?)null);

        // Act
        var act = () => Mediator.Send(new GetMyRankQuery { UserId = "ghost" });

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.UserNotFound);
        ex.Which.StatusCode.Should().Be(404);
    }

    [Fact]
    public async Task ShouldNotQueryRank_WhenUserMissing()
    {
        // Arrange
        Uow.Users.Setup(r => r.GetByIdAsync("ghost")).ReturnsAsync((User?)null);

        // Act
        var act = () => Mediator.Send(new GetMyRankQuery { UserId = "ghost" });
        await act.Should().ThrowAsync<DomainException>();

        // Assert
        Uow.Users.Verify(r => r.GetUserRankAsync(It.IsAny<string>()), Times.Never);
        Uow.Users.Verify(r => r.GetNonAnonymousUserCountAsync(), Times.Never);
    }
}
