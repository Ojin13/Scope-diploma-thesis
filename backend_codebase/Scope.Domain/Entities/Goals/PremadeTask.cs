namespace Scope.Domain.Entities.Goals;

public class PremadeTask : BaseModel
{
    public required string Name { get; set; }
    public required string Description { get; set; }
    public required string PremadeGoalId { get; set; }
    public string? ParentPremadeTaskId { get; set; }
    public int SortOrder { get; set; }
}
