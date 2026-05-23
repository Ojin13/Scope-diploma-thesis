using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities.TimePeriods;

namespace Scope.Application.DataContracts;

// Global entity, not owned by a user.
public record TimePeriodData : IBaseSyncData
{
    public required string Id { get; init; }
    public required DateTime TimeValue { get; init; }
    public required TimePeriodType TimePeriodType { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
