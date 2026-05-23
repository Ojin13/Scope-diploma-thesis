namespace Scope.Domain.Entities.Achievements;

public class UserAchievement : BaseModel
{
    public required string UserId { get; set; }
    public required string AchievementDefinitionId { get; set; }
    public required DateTime AchievedAt { get; set; }
}
