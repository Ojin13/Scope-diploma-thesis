using System.ComponentModel.DataAnnotations;
using Scope.Domain.Entities.Achievements;

namespace Scope.Infrastructure.Entities.Achievements;

// Seeded on the backend but not synced to clients. Every definition needs
// matching trigger logic in the app, so the client bundles its own copy
// with each release. Keep Ids stable to avoid wiping user progress.
public class AchievementDefinitionEntity : BaseEntity
{
    [MaxLength(256)]
    public required string Name { get; set; }

    [MaxLength(1024)]
    public required string Description { get; set; }

    [MaxLength(512)]
    public required string ImagePath { get; set; }

    public required int ExpReward { get; set; }
    public required int GoldReward { get; set; }
    public required bool IsSecret { get; set; }

    public required AchievementCategory Category { get; set; }

    [MaxLength(128)]
    public string? GroupId { get; set; }
    public int GroupOrder { get; set; }
}
