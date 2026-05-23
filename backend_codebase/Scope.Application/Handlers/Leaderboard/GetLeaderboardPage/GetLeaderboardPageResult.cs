using Scope.Domain.Entities.Users;

namespace Scope.Application.Handlers.Leaderboard.GetLeaderboardPage;

public record LeaderboardEntryItem
{
    public required string Id { get; init; }
    public required string UserName { get; init; }
    public required int Rank { get; init; }
    public required int ExpAmount { get; init; }
    public required int Level { get; init; }
    public AvatarClass? AvatarClass { get; init; }
    public string? ProfilePictureFilename { get; init; }
    public int Armor { get; init; }
    public int Strength { get; init; }
    public int Intelligence { get; init; }
    public int Speed { get; init; }
    public int Luck { get; init; }
    public int Vitality { get; init; }
    public required DateTime CreatedAt { get; init; }
}

public record GetLeaderboardPageResult
{
    public required List<LeaderboardEntryItem> Entries { get; init; }
    public required int TotalCount { get; init; }
}
