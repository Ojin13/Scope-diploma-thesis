namespace Scope.Domain.Entities.Goals;

public class PremadeInfocard : BaseModel
{
    public required string Name { get; set; }
    public required string Content { get; set; }
    public required string PremadeGoalId { get; set; }
    public string? ImagePath { get; set; }
    public int SortOrder { get; set; }
}
