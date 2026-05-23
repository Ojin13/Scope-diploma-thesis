namespace Scope.Application.Handlers.GetAchievementUnlockPercentages;

public record AchievementUnlockPercentageItem
{
    public required string AchievementDefinitionId { get; init; }
    public required double UnlockPercentage { get; init; }
}

public record GetAchievementUnlockPercentagesResult
{
    public required List<AchievementUnlockPercentageItem> Percentages { get; init; }
}
