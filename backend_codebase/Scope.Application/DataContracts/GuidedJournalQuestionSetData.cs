using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities.Journal;

namespace Scope.Application.DataContracts;

public record GuidedJournalQuestionSetData : IBaseSyncData
{
    public required string Id { get; init; }
    public required string Name { get; init; }
    public string? Description { get; init; }
    public required List<string> Questions { get; init; }
    public string? ImagePath { get; init; }
    public List<string>? TargetedTimePeriodTypes { get; init; }
    public bool IsForPlanning { get; init; }
    public bool IsForReflection { get; init; }
    public RetrospectionCategory? RetrospectionCategory { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
