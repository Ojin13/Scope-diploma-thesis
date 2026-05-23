namespace Scope.Domain.Entities.Goals;

public class Infocard : BaseModel
{
    public required string UserId { get; set; }
    public required string Name { get; set; }
    public required string Content { get; set; }
    public bool IsRead { get; set; }
    public required string TimePeriodId { get; set; }
    public required string GoalId { get; set; }
    public string? ImagePath { get; set; }
    public int SortOrder { get; set; }
}
