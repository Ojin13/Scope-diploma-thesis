namespace Scope.Api.DTO.Leaderboard;

public record LeaderboardResponseDto
{
    public required List<LeaderboardEntryResponseDto> Entries { get; init; }
    public required int TotalCount { get; init; }
}
