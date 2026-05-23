using Scope.Infrastructure.Entities.Journal;

namespace Scope.Infrastructure.Entities.Goals;

public class PremadeGoalGuidedJournalEntity : BaseEntity
{
    public required string PremadeGoalId { get; set; }
    public required string GuidedJournalQuestionSetId { get; set; }
    public bool IsRequired { get; set; }

    // Navigation properties
    public virtual PremadeGoalEntity? PremadeGoal { get; set; }
    public virtual GuidedJournalQuestionSetEntity? GuidedJournalQuestionSet { get; set; }
}
