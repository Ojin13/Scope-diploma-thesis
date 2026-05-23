using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities.Habits;

namespace Scope.Application.DataContracts;

public record HabitCompletionProjectionData : IBaseSyncData
{
    public required string Id { get; init; }
    public required string PremadeHabitId { get; init; }
    public required int ProjectionValue { get; init; }
    public required string ProjectionDescription { get; init; }
    public required ProjectionTimePeriod TimePeriod { get; init; }
    public required ProjectionVariant Variant { get; init; }
    public required string UnitId { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
