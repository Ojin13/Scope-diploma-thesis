namespace Scope.Domain.Entities.Journal;

public class GuidedJournalQuestionSet : BaseModel
{
    public required string Name { get; set; }
    public string? Description { get; set; }
    public required string Questions { get; set; }
    public string? ImagePath { get; set; }
    public string? TargetedTimePeriodTypes { get; set; }
    public bool IsForPlanning { get; set; }
    public bool IsForReflection { get; set; }
    public RetrospectionCategory? RetrospectionCategory { get; set; }
}
