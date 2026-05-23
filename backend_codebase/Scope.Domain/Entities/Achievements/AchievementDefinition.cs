namespace Scope.Domain.Entities.Achievements;

// Static catalog of achievements. These are not synced, the client ships
// a matching catalog in the app binary and only UserAchievement rows get
// synced. Keep the Ids stable, changing one wipes user progress.
public class AchievementDefinition : BaseModel
{
    public required string Name { get; set; }
    public required string Description { get; set; }
    public required string ImagePath { get; set; }
    public required int ExpReward { get; set; }
    public required int GoldReward { get; set; }
    public required bool IsSecret { get; set; }
    public required AchievementCategory Category { get; set; }
    public string? GroupId { get; set; }
    public int GroupOrder { get; set; }
}
