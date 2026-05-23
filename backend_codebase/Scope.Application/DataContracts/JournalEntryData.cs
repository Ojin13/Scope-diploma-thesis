using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities.Journal;

namespace Scope.Application.DataContracts;

public record JournalEntryData : IBaseSyncData
{
    public required string Id { get; init; }
    public string? UserId { get; init; }
    public required string Headline { get; init; }
    public required string Content { get; init; }
    public required string TimePeriodId { get; init; }
    public JournalEntryPurpose Purpose { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
    public string? GuidedJournalQuestionSetId { get; init; }
    public int? GainedStrength { get; init; }
    public int? GainedIntelligence { get; init; }
    public int? GainedSocial { get; init; }
    public int? GainedVitality { get; init; }
    public int? GainedClarity { get; init; }
    public int? GainedCharisma { get; init; }
    public int? GainedWillpower { get; init; }
    public DateTime? AiAnalyzedAtUtc { get; init; }
    public string? GoalId { get; init; }
}
