using MediatR;

namespace Scope.Application.Handlers.Leaderboard.GetLeaderboardPage;

public record GetLeaderboardPageQuery : IRequest<GetLeaderboardPageResult>
{
    public required int Offset { get; init; }
    public required int Limit { get; init; }
}
