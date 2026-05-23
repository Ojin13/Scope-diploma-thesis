namespace Scope.Domain.Entities.Goals;

public class PremadeGoalGuidedJournal : BaseModel
{
    public required string PremadeGoalId { get; set; }
    public required string GuidedJournalQuestionSetId { get; set; }
    public bool IsRequired { get; set; }
}
