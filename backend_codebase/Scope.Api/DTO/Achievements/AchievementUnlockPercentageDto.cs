namespace Scope.Api.DTO.Achievements;

public record AchievementUnlockPercentageDto
{
    public required string AchievementDefinitionId { get; init; }
    public required double UnlockPercentage { get; init; }
}
