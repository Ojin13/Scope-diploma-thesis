using Scope.Application.DataContracts.Interfaces;

namespace Scope.Application.DataContracts;

public record PremadeGoalGuidedJournalData : IBaseSyncData
{
    public required string Id { get; init; }
    public required string PremadeGoalId { get; init; }
    public required string GuidedJournalQuestionSetId { get; init; }
    public bool IsRequired { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
