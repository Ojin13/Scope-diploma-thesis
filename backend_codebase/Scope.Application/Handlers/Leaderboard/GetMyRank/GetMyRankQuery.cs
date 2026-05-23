using MediatR;

namespace Scope.Application.Handlers.Leaderboard.GetMyRank;

public record GetMyRankQuery : IRequest<GetMyRankResult>
{
    public required string UserId { get; init; }
}
