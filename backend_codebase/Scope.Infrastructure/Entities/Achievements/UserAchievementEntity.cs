using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Achievements;

public class UserAchievementEntity : BaseEntity
{
    public required string UserId { get; set; }
    public required string AchievementDefinitionId { get; set; }
    public required DateTime AchievedAt { get; set; }

    // Navigation properties
    public virtual UserEntity? User { get; set; }
    public virtual AchievementDefinitionEntity? AchievementDefinition { get; set; }
}
