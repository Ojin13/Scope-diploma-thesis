namespace Scope.Api.DTO.Leaderboard;

public record LeaderboardMyRankResponseDto
{
    public required int Rank { get; init; }
    public required int TotalPlayers { get; init; }
}
