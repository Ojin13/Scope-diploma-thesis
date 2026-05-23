namespace Scope.Application.Handlers.Leaderboard.GetMyRank;

public record GetMyRankResult
{
    public required int Rank { get; init; }
    public required int TotalPlayers { get; init; }
}
